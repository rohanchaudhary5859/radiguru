import Foundation

public enum APIError: Error {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case decodingError(Error)
    case serverError(Int, Data?)
}

public final class APIClient {
    public static let shared = APIClient()
    private init() {}

    private var token: String?

    private func request<T: Decodable>(_ path: String, method: String = "GET", body: Data? = nil, queryItems: [URLQueryItem]? = nil) async throws -> T {
        guard var comps = URLComponents(url: MockServerConfig.baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false) else {
            throw APIError.invalidURL
        }
        comps.queryItems = queryItems
        guard let url = comps.url else { throw APIError.invalidURL }

        var req = URLRequest(url: url)
        req.httpMethod = method
        req.httpBody = body
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let t = token { req.setValue("Bearer \(t)", forHTTPHeaderField: "Authorization") }

        do {
            let (data, resp) = try await URLSession.shared.data(for: req)
            guard let http = resp as? HTTPURLResponse else { throw APIError.invalidResponse }
            if http.statusCode >= 400 { throw APIError.serverError(http.statusCode, data) }
            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                return decoded
            } catch let decErr {
                throw APIError.decodingError(decErr)
            }
        } catch {
            throw APIError.requestFailed(error)
        }
    }

    // Auth
    public struct AuthResponse: Decodable {
        public let user: [String:AnyCodable]?
        public let token: String?
    }

    public func login(email: String, password: String) async throws {
        let payload = ["email": email, "password": password]
        let data = try JSONSerialization.data(withJSONObject: payload)
        // server returns { user, token }
        let resp: [String: Any] = try await performRawRequest(path: "auth/login", method: "POST", body: data)
        if let t = resp["token"] as? String { self.token = t }
    }

    public func signup(fullName: String, email: String, password: String, speciality: String?) async throws {
        var payload: [String: Any] = ["fullName": fullName, "email": email, "password": password]
        if let s = speciality { payload["speciality"] = s }
        let data = try JSONSerialization.data(withJSONObject: payload)
        let resp: [String: Any] = try await performRawRequest(path: "auth/signup", method: "POST", body: data)
        if let t = resp["token"] as? String { self.token = t }
    }

    // Generic raw request returning JSON dictionary
    private func performRawRequest(path: String, method: String = "GET", body: Data? = nil) async throws -> [String: Any] {
        guard let url = URL(string: MockServerConfig.baseURL.absoluteString + "/" + path) else { throw APIError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.httpBody = body
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let t = token { req.setValue("Bearer \(t)", forHTTPHeaderField: "Authorization") }

        let (data, resp) = try await URLSession.shared.data(for: req)
        guard let http = resp as? HTTPURLResponse else { throw APIError.invalidResponse }
        if http.statusCode >= 400 { throw APIError.serverError(http.statusCode, data) }
        let json = try JSONSerialization.jsonObject(with: data)
        guard let dict = json as? [String: Any] else { return [:] }
        return dict
    }

    // Cases
    public struct CaseListResponse: Decodable {
        public let items: [AnyCodable]
        public let total: Int
    }

    public func fetchCases(page: Int = 0, limit: Int = 20) async throws -> CaseListResponse {
        return try await request("cases?page=\(page)&limit=\(limit)")
    }

    public func createCase(rawCase: [String: Any]) async throws -> [String: Any] {
        let data = try JSONSerialization.data(withJSONObject: rawCase)
        return try await performRawRequest(path: "cases", method: "POST", body: data)
    }

    public func analyzeCase(_ rawCase: [String: Any]) async throws -> [String: Any] {
        let data = try JSONSerialization.data(withJSONObject: rawCase)
        return try await performRawRequest(path: "ai/analyze", method: "POST", body: data)
    }

    // Profile Management
    public func getProfile(userId: String) async throws -> Profile {
        return try await request("profiles/\(userId)")
    }

    public func updateProfile(profileId: String, update: ProfileUpdate) async throws -> Profile {
        var payload: [String: Any] = [:]
        if let name = update.fullName { payload["fullName"] = name }
        if let username = update.username { payload["username"] = username }
        if let bio = update.bio { payload["bio"] = bio }
        if let speciality = update.speciality { payload["speciality"] = speciality }
        if let exp = update.experienceYears { payload["experienceYears"] = exp }
        if let qual = update.qualifications { payload["qualifications"] = qual }
        if let hosp = update.hospitalAffiliation { payload["hospitalAffiliation"] = hosp }
        if let avail = update.availabilityStatus { payload["availabilityStatus"] = avail }
        if let phone = update.contactNumber { payload["contactNumber"] = phone }
        if let email = update.email { payload["email"] = email }
        if let web = update.website { payload["website"] = web }
        if let isPrivate = update.isPrivate { payload["isPrivate"] = isPrivate }

        let data = try JSONSerialization.data(withJSONObject: payload)
        let resp: [String: Any] = try await performRawRequest(path: "profiles/\(profileId)", method: "PUT", body: data)
        // Parse response to Profile (simplified)
        return Profile(
            id: profileId, username: update.username ?? "",
            fullName: update.fullName ?? "", bio: update.bio ?? "",
            profileImage: nil, coverImage: nil, speciality: update.speciality ?? "",
            experienceYears: update.experienceYears ?? 0, qualifications: update.qualifications ?? [],
            hospitalAffiliation: update.hospitalAffiliation, availabilityStatus: update.availabilityStatus ?? "offline",
            contactNumber: update.contactNumber ?? "", email: update.email ?? "",
            website: update.website, socialLinks: [:], followers: 0, following: 0,
            postsCount: 0, reelsCount: 0, casesCount: 0, verificationLevel: nil,
            badges: [], createdAt: Date(), updatedAt: Date(), isPrivate: update.isPrivate ?? false,
            blockedUsers: []
        )
    }

    public func searchProfiles(query: String, filters: CaseSearchFilters? = nil) async throws -> [Profile] {
        var queryItems: [URLQueryItem] = [URLQueryItem(name: "q", value: query)]
        if let f = filters {
            if !f.speciality.isEmpty {
                queryItems.append(URLQueryItem(name: "speciality", value: f.speciality))
            }
        }
        let resp: [String: Any] = try await performRawRequest(path: "profiles/search", method: "GET")
        // Parse response to [Profile] (simplified mock)
        return []
    }

    public func getProfileRecommendations(userId: String, style: String = "specialty") async throws -> [[String: Any]] {
        return try await performRawRequest(path: "profiles/\(userId)/recommendations?style=\(style)", method: "GET") as? [[String: Any]] ?? []
    }

    // Upload media files as multipart/form-data to /cases/upload
    public func uploadFiles(_ files: [(fieldName: String, fileName: String, mimeType: String, data: Data)]) async throws -> [String: Any] {
        guard let url = URL(string: MockServerConfig.baseURL.absoluteString + "/cases/upload") else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let boundary = "----RadiGuruBoundary\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        if let t = token { request.setValue("Bearer \(t)", forHTTPHeaderField: "Authorization") }

        var body = Data()
        for file in files {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"")
            body.append(file.fieldName.data(using: .utf8)!)
            body.append("\"; filename=\"")
            body.append(file.fileName.data(using: .utf8)!)
            body.append("\"\r\n".data(using: .utf8)!)
            body.append("Content-Type: \(file.mimeType)\r\n\r\n".data(using: .utf8)!)
            body.append(file.data)
            body.append("\r\n".data(using: .utf8)!)
        }
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body

        let (data, resp) = try await URLSession.shared.data(for: request)
        guard let http = resp as? HTTPURLResponse else { throw APIError.invalidResponse }
        if http.statusCode >= 400 { throw APIError.serverError(http.statusCode, data) }
        let json = try JSONSerialization.jsonObject(with: data)
        guard let dict = json as? [String: Any] else { return [:] }
        return dict
    }
}

// Helper wrapper for dynamic JSON decoding into Swift structures when shape is unknown
public struct AnyCodable: Codable {
    public let value: Any
    public init(_ value: Any) { self.value = value }
    public init(from decoder: Decoder) throws { let container = try decoder.singleValueContainer(); if let v = try? container.decode(Bool.self) { value = v; return } ; if let v = try? container.decode(Int.self) { value = v; return } ; if let v = try? container.decode(Double.self) { value = v; return } ; if let v = try? container.decode(String.self) { value = v; return } ; if let v = try? container.decode([String: AnyCodable].self) { value = v.mapValues { $0.value }; return } ; if let v = try? container.decode([AnyCodable].self) { value = v.map { $0.value }; return } ; throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unsupported type") }
    public func encode(to encoder: Encoder) throws { var container = encoder.singleValueContainer(); switch value {
        case let v as Bool: try container.encode(v)
        case let v as Int: try container.encode(v)
        case let v as Double: try container.encode(v)
        case let v as String: try container.encode(v)
        case let v as [String: Any]: try container.encode(v.mapValues { AnyCodable($0) })
        case let v as [Any]: try container.encode(v.map { AnyCodable($0) })
        default: try container.encode(String(describing: value))
    }}
}
