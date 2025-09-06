import SwiftUI
import CoreData

struct WorkoutHistoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Exercise.date, ascending: false)],
        animation: .default)
    private var exercises: FetchedResults<Exercise>
    
    var body: some View {
        NavigationView {
            VStack {
                Text("履歴")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.top, 8)
                
                if exercises.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "dumbbell")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                        Text("記録がありません")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(exercises) { exercise in
                            ExerciseRowView(exercise: exercise)
                        }
                        .onDelete(perform: deleteExercises)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    private func deleteExercises(offsets: IndexSet) {
        withAnimation {
            offsets.map { exercises[$0] }.forEach(viewContext.delete)
            
            do {
                try viewContext.save()
            } catch {
                print("Error deleting exercise: \(error)")
            }
        }
    }
}

struct ExerciseRowView: View {
    let exercise: Exercise
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(exercise.exerciseType)
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
                Text(formattedDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            HStack {
                Text("\(exercise.weight, specifier: "%.1f") kg")
                    .font(.body)
                    .fontWeight(.medium)
                Text("×")
                    .font(.body)
                    .foregroundColor(.secondary)
                Text("\(exercise.reps) 回")
                    .font(.body)
                    .fontWeight(.medium)
                Spacer()
            }
        }
        .padding(.vertical, 4)
    }
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "M/d HH:mm"
        return formatter.string(from: exercise.date)
    }
}

struct WorkoutHistoryView_Previews: PreviewProvider {
    static var previews: some View {
        WorkoutHistoryView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}