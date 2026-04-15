import CoreData
import OSLog

struct PersistenceController {
    enum StoreLoadResult {
        case loaded
        case resetAndRetry(URL)
        case failed(String)
    }

    private nonisolated static func fatalFailureHandler(_ message: String) {
        #if DEBUG
            Logger(subsystem: "com.pcos.cycletracker", category: "storage")
                .error("Persistence store load fallback: \(message)")
        #else
            fatalError(message)
        #endif
    }

    private nonisolated static func defaultRemoveItem(at url: URL) {
        try? FileManager.default.removeItem(at: url)
    }

    static func storeLoadResult(
        description: NSPersistentStoreDescription,
        error: Error?
    ) -> StoreLoadResult {
        guard let nsError = error as NSError? else {
            return .loaded
        }
        if nsError.code == 134_110 || nsError.code == 134_140 {
            guard let url = description.url else { return .loaded }
            return .resetAndRetry(url)
        }
        return .failed("Unresolved error \(nsError), \(nsError.userInfo)")
    }

    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(
        inMemory: Bool = false,
        failureHandler: @escaping (String) -> Void = PersistenceController.fatalFailureHandler,
        removeItem: @escaping (URL) -> Void = PersistenceController.defaultRemoveItem
    ) {
        container = NSPersistentContainer(name: "PCOS_Cycle")
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        let container = self.container

        container.loadPersistentStores { description, error in
            switch Self.storeLoadResult(description: description, error: error) {
            case .loaded:
                break
            case let .resetAndRetry(url):
                removeItem(url)
                container.loadPersistentStores { _, retryError in
                    if let retryError = retryError as NSError? {
                        failureHandler("Failed to load store after reset: \(retryError)")
                    }
                }
            case let .failed(message):
                failureHandler(message)
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }

    func save(context overrideContext: NSManagedObjectContext? = nil) {
        let context = overrideContext ?? container.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nsError = error as NSError
                Logger.storage.error("Core Data save error: \(nsError), \(nsError.userInfo)")
            }
        }
    }

    func deleteAll() {
        let context = container.viewContext
        let entities = ["CycleEntry", "Symptom", "LHTestResult"]
        for entityName in entities {
            let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
            let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
            do {
                try context.execute(deleteRequest)
            } catch {
                Logger.storage.error("Failed to delete entity \(entityName): \(error.localizedDescription)")
            }
        }
        save()
    }
}

extension Logger {
    static let storage = Logger(subsystem: "com.pcos.cycletracker", category: "storage")
}