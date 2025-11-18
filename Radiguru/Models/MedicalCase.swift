import Foundation

public struct DoctorRef: Codable, Identifiable, Hashable {
    public let id: String
    public let fullName: String
    public let speciality: String?
}

public enum CasePrivacy: String, Codable {
    case `private`
    case hospital
    case `public`
}

public enum MediaType: String, Codable {
    case image
    case video
    case document
}

public struct MediaItem: Codable, Identifiable, Hashable {
    public let id: String
    public let url: String
    public let thumbnailURL: String?
    public let type: MediaType
}

public enum CaseTemplateType: String, Codable {
    case opd
    case surgical
    case emergency
    case pediatrics
    case radiology
    case dermatology
}

public struct MedicalCase: Codable, Identifiable {
    public let id: String
    public var title: String
    public var summary: String
    public var template: CaseTemplateType
    public var authorId: String
    public var authorRef: DoctorRef?
    public var collaborators: [DoctorRef]
    public var media: [MediaItem]
    public var symptoms: [String]
    public var diagnosis: [String]
    public var procedure: String?
    public var outcome: String?
    public var ageGroup: String?
    public var bodyPart: String?
    public var medications: [String]
    public var tags: [String]
    public var isSensitive: Bool
    public var privacy: CasePrivacy
    public var createdAt: Date
    public var updatedAt: Date?

    public init(
        id: String = UUID().uuidString,
        title: String,
        summary: String = "",
        template: CaseTemplateType = .opd,
        authorId: String,
        authorRef: DoctorRef? = nil,
        collaborators: [DoctorRef] = [],
        media: [MediaItem] = [],
        symptoms: [String] = [],
        diagnosis: [String] = [],
        procedure: String? = nil,
        outcome: String? = nil,
        ageGroup: String? = nil,
        bodyPart: String? = nil,
        medications: [String] = [],
        tags: [String] = [],
        isSensitive: Bool = false,
        privacy: CasePrivacy = .public,
        createdAt: Date = Date(),
        updatedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.summary = summary
        self.template = template
        self.authorId = authorId
        self.authorRef = authorRef
        self.collaborators = collaborators
        self.media = media
        self.symptoms = symptoms
        self.diagnosis = diagnosis
        self.procedure = procedure
        self.outcome = outcome
        self.ageGroup = ageGroup
        self.bodyPart = bodyPart
        self.medications = medications
        self.tags = tags
        self.isSensitive = isSensitive
        self.privacy = privacy
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
