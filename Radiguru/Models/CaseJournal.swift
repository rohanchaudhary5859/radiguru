import Foundation

public struct CaseJournal: Codable, Identifiable {
    public let id: String
    public var title: String
    public var ownerId: String
    public var isPrivate: Bool
    public var tag: String?
    public var createdAt: Date
    public var updatedAt: Date?
    public var caseIds: [String]

    public init(id: String = UUID().uuidString, title: String, ownerId: String, isPrivate: Bool = true, tag: String? = nil, caseIds: [String] = []) {
        self.id = id
        self.title = title
        self.ownerId = ownerId
        self.isPrivate = isPrivate
        self.tag = tag
        self.createdAt = Date()
        self.updatedAt = nil
        self.caseIds = caseIds
    }
}
