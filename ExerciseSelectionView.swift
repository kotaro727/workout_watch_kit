import SwiftUI

struct ExerciseSelectionView: View {
    @State private var selectedExercise: String = ""
    
    var body: some View {
        NavigationView {
            VStack {
                Text("種目選択")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.top, 8)
                
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(Exercise.exerciseTypes, id: \.self) { exerciseType in
                            NavigationLink(destination: WorkoutInputView(exerciseType: exerciseType)) {
                                HStack {
                                    Text(exerciseType)
                                        .font(.body)
                                        .foregroundColor(.primary)
                                    Spacer()
                                }
                                .padding(.vertical, 12)
                                .padding(.horizontal, 16)
                                .background(Color(.systemGray6).opacity(0.8))
                                .cornerRadius(8)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct ExerciseSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        ExerciseSelectionView()
    }
}