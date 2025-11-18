import Foundation

public struct CaseTemplateField: Codable {
    public let key: String
    public let title: String
    public let placeholder: String?
    public let isRequired: Bool
}

public struct CaseTemplateDefinition: Codable {
    public let type: CaseTemplateType
    public let displayName: String
    public let description: String
    public let fields: [CaseTemplateField]
}

public struct CaseTemplates {
    public static let all: [CaseTemplateDefinition] = [
        CaseTemplateDefinition(
            type: .opd,
            displayName: "OPD Case",
            description: "Outpatient case template",
            fields: [
                CaseTemplateField(key: "chiefComplaint", title: "Chief complaint", placeholder: "e.g. chest pain", isRequired: true),
                CaseTemplateField(key: "history", title: "History of present illness", placeholder: "Detailed history", isRequired: false),
                CaseTemplateField(key: "examination", title: "Examination", placeholder: "Findings", isRequired: false)
            ]
        ),
        CaseTemplateDefinition(
            type: .surgical,
            displayName: "Surgical Case",
            description: "Detailed surgical case template",
            fields: [
                CaseTemplateField(key: "indication", title: "Indication for surgery", placeholder: nil, isRequired: true),
                CaseTemplateField(key: "procedureSteps", title: "Procedure steps", placeholder: nil, isRequired: true),
                CaseTemplateField(key: "intraOpFindings", title: "Intra-op findings", placeholder: nil, isRequired: false)
            ]
        ),
        CaseTemplateDefinition(
            type: .radiology,
            displayName: "Radiology Scan",
            description: "Radiology case template (X-ray/MRI/CT)",
            fields: [
                CaseTemplateField(key: "scanType", title: "Scan type", placeholder: "X-ray / MRI / CT", isRequired: true),
                CaseTemplateField(key: "findings", title: "Findings", placeholder: nil, isRequired: true),
                CaseTemplateField(key: "impression", title: "Impression", placeholder: nil, isRequired: true)
            ]
        ),
        CaseTemplateDefinition(
            type: .dermatology,
            displayName: "Dermatology Condition",
            description: "Dermatology case template",
            fields: [
                CaseTemplateField(key: "lesionDescription", title: "Lesion description", placeholder: nil, isRequired: true),
                CaseTemplateField(key: "distribution", title: "Distribution", placeholder: nil, isRequired: false),
                CaseTemplateField(key: "previousTreatment", title: "Previous treatment", placeholder: nil, isRequired: false)
            ]
        ),
        CaseTemplateDefinition(
            type: .emergency,
            displayName: "Emergency Case",
            description: "Emergency room case template",
            fields: [
                CaseTemplateField(key: "triageCategory", title: "Triage category", placeholder: "Red / Orange / Yellow", isRequired: true),
                CaseTemplateField(key: "initialManagement", title: "Initial management", placeholder: nil, isRequired: true),
                CaseTemplateField(key: "vitals", title: "Vitals", placeholder: nil, isRequired: false)
            ]
        ),
        CaseTemplateDefinition(
            type: .pediatrics,
            displayName: "Pediatrics Case",
            description: "Pediatrics case template",
            fields: [
                CaseTemplateField(key: "growthPercentile", title: "Growth percentile", placeholder: nil, isRequired: false),
                CaseTemplateField(key: "vaccinationStatus", title: "Vaccination status", placeholder: nil, isRequired: false),
                CaseTemplateField(key: "feedingHistory", title: "Feeding history", placeholder: nil, isRequired: false)
            ]
        )
    ]
}
