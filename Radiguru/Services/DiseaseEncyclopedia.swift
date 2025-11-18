import Foundation

public struct DiseaseEntry: Codable {
    public let id: String
    public let name: String
    public let definition: String
    public let symptoms: [String]
    public let treatments: [String]
    public let relatedCaseIds: [String]
}

public final class DiseaseEncyclopedia {
    public static let shared = DiseaseEncyclopedia()
    private init() {}

    private lazy var known: [String: DiseaseEntry] = {
        let pcos = DiseaseEntry(id: "d_pcos", name: "PCOS", definition: "Polycystic ovary syndrome (PCOS) is...", symptoms: ["irregular periods", "hirsutism"], treatments: ["lifestyle", "metformin"], relatedCaseIds: ["case-001"]) 
        let fibrosis = DiseaseEntry(id: "d_fibrosis", name: "Fibrosis", definition: "Organ fibrosis is...", symptoms: ["scarring", "reduced function"], treatments: ["supportive", "antifibrotics"], relatedCaseIds: ["case-002"]) 
        return [pcos.name.lowercased(): pcos, fibrosis.name.lowercased(): fibrosis]
    }()

    public func lookup(term: String) -> DiseaseEntry? {
        return known[term.lowercased()]
    }

    public func autoLink(text: String) -> [DiseaseEntry] {
        var found: [DiseaseEntry] = []
        for key in known.keys {
            if text.lowercased().contains(key) { found.append(known[key]!) }
        }
        return found
    }
}
