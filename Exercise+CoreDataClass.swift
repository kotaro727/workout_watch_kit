import Foundation
import CoreData

@objc(Exercise)
public class Exercise: NSManagedObject {
    
}

extension Exercise {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Exercise> {
        return NSFetchRequest<Exercise>(entityName: "Exercise")
    }

    @NSManaged public var exerciseType: String
    @NSManaged public var weight: Double
    @NSManaged public var reps: Int16
    @NSManaged public var date: Date
    @NSManaged public var id: UUID
}

extension Exercise : Identifiable {
    
}

extension Exercise {
    static let exerciseTypes = [
        "ベンチプレス",
        "スクワット", 
        "デッドリフト",
        "ショルダープレス",
        "バーベルロウ",
        "インクラインプレス",
        "ラットプルダウン"
    ]
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    var formattedWeight: String {
        return String(format: "%.1f kg", weight)
    }
}