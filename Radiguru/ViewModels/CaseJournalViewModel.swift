import Foundation
import Combine

public final class CaseJournalViewModel: ObservableObject {
    @Published public private(set) var journals: [CaseJournal] = []

    public init() {
        // load mocked journals for preview
        let sample = CaseJournal(title: "My Private Cases", ownerId: "doc_001", isPrivate: true, tag: "Learning", caseIds: [])
        self.journals = [sample]
    }

    public func createJournal(title: String, ownerId: String, isPrivate: Bool = true, tag: String? = nil) -> CaseJournal {
        let j = CaseJournal(title: title, ownerId: ownerId, isPrivate: isPrivate, tag: tag)
        journals.insert(j, at: 0)
        return j
    }

    public func deleteJournal(id: String) {
        journals.removeAll { $0.id == id }
    }

    public func addCase(_ caseId: String, toJournalId: String) {
        guard let idx = journals.firstIndex(where: { $0.id == toJournalId }) else { return }
        if !journals[idx].caseIds.contains(caseId) {
            journals[idx].caseIds.insert(caseId, at: 0)
            journals[idx].updatedAt = Date()
            objectWillChange.send()
        }
    }

    public func removeCase(_ caseId: String, fromJournalId: String) {
        guard let idx = journals.firstIndex(where: { $0.id == fromJournalId }) else { return }
        journals[idx].caseIds.removeAll { $0 == caseId }
        journals[idx].updatedAt = Date()
        objectWillChange.send()
    }
}
