import Foundation

struct EmergencyGuideline: Identifiable, Codable {
    let id: String
    let title: String
    let category: String
    let steps: [String]
    let warnings: [String]
    let medications: [String]
    let estimatedTime: Int // in minutes
    let references: [String]
}

struct EmergencyGuidelineManager {
    static let guidelines: [EmergencyGuideline] = [
        EmergencyGuideline(
            id: "eg1",
            title: "CPR (Cardiopulmonary Resuscitation)",
            category: "Cardiac",
            steps: [
                "Check responsiveness",
                "Call emergency services",
                "Place on hard surface",
                "Open airway",
                "Begin chest compressions at 100-120/min",
                "Give rescue breaths (30:2 ratio)"
            ],
            warnings: ["Do not delay CPR", "Hands-only CPR if untrained"],
            medications: ["Epinephrine 1mg IV"],
            estimatedTime: 5,
            references: ["AHA Guidelines 2020"]
        ),
        EmergencyGuideline(
            id: "eg2",
            title: "Acute Stroke Response",
            category: "Neurological",
            steps: [
                "Recognize F.A.S.T (Face, Arms, Speech, Time)",
                "Note time of symptom onset",
                "Activate EMS immediately",
                "Perform initial assessment",
                "Transport to stroke center",
                "Prepare for thrombolytic therapy"
            ],
            warnings: ["Time is brain", "Window: 4.5 hours for thrombolytics"],
            medications: ["tPA (Tissue Plasminogen Activator)"],
            estimatedTime: 30,
            references: ["AHA Stroke Guidelines"]
        ),
        EmergencyGuideline(
            id: "eg3",
            title: "Severe Allergic Reaction",
            category: "Immunological",
            steps: [
                "Recognize anaphylaxis signs",
                "Administer epinephrine IM immediately",
                "Place in supine position",
                "Establish IV access",
                "Administer antihistamines",
                "Consider observation for biphasic reaction"
            ],
            warnings: ["Treat early", "Do not delay epinephrine"],
            medications: ["Epinephrine 0.3-0.5mg IM", "Diphenhydramine"],
            estimatedTime: 15,
            references: ["AHA Anaphylaxis Protocol"]
        ),
        EmergencyGuideline(
            id: "eg4",
            title: "Severe Trauma Assessment",
            category: "Trauma",
            steps: [
                "Scene safety check",
                "Primary ABCDE survey",
                "Control bleeding",
                "Immobilize spine",
                "Arrange rapid transport",
                "Secondary survey at hospital"
            ],
            warnings: ["Do not move unless necessary", "High mortality within golden hour"],
            medications: ["IV fluids", "Blood products PRN"],
            estimatedTime: 20,
            references: ["ATLS Protocol"]
        )
    ]

    static func guideline(for category: String) -> [EmergencyGuideline] {
        return guidelines.filter { $0.category == category }
    }

    static func searchGuidelines(query: String) -> [EmergencyGuideline] {
        return guidelines.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }
}
