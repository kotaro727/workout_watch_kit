import SwiftUI

struct WorkoutInputView: View {
    let exerciseType: String
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    @State private var weight: Double = 20.0
    @State private var reps: Int = 10
    @State private var isShowingCompletion = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(exerciseType)
                    .font(.title3)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.top)
                
                VStack(spacing: 16) {
                    VStack {
                        Text("重量")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("\(weight, specifier: "%.1f") kg")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .focusable()
                            .digitalCrownRotation($weight, from: 5.0, through: 300.0, by: 2.5, sensitivity: .medium)
                    }
                    .padding()
                    .background(Color(.systemGray6).opacity(0.8))
                    .cornerRadius(10)
                    
                    VStack {
                        Text("回数")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("\(reps) 回")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .focusable()
                            .digitalCrownRotation($reps, from: 1, through: 50, by: 1, sensitivity: .medium)
                    }
                    .padding()
                    .background(Color(.systemGray6).opacity(0.8))
                    .cornerRadius(10)
                }
                
                Button(action: saveExercise) {
                    Text("記録する")
                        .font(.body)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .padding(.top, 8)
            }
            .padding()
        }
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $isShowingCompletion) {
            WorkoutCompletionView(exerciseType: exerciseType, weight: weight, reps: reps)
        }
    }
    
    private func saveExercise() {
        let newExercise = Exercise(context: viewContext)
        newExercise.id = UUID()
        newExercise.exerciseType = exerciseType
        newExercise.weight = weight
        newExercise.reps = Int16(reps)
        newExercise.date = Date()
        
        do {
            try viewContext.save()
            isShowingCompletion = true
        } catch {
            print("Error saving exercise: \(error)")
        }
    }
}

struct WorkoutInputView_Previews: PreviewProvider {
    static var previews: some View {
        WorkoutInputView(exerciseType: "ベンチプレス")
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}