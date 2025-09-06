import SwiftUI

struct WorkoutCompletionView: View {
    let exerciseType: String
    let weight: Double
    let reps: Int
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Image(systemName: "checkmark.circle.fill")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            Text("記録完了!")
                .font(.title3)
                .fontWeight(.bold)
            
            VStack(spacing: 8) {
                Text(exerciseType)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                HStack(spacing: 16) {
                    VStack {
                        Text("\(weight, specifier: "%.1f")")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("kg")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Text("×")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    VStack {
                        Text("\(reps)")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("回")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color(.systemGray6).opacity(0.8))
                .cornerRadius(12)
            }
            
            Spacer()
            
            VStack(spacing: 12) {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("続ける")
                        .font(.body)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                
                Button(action: dismissToHome) {
                    Text("終了")
                        .font(.body)
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color(.systemGray5).opacity(0.8))
                        .foregroundColor(.primary)
                        .cornerRadius(20)
                }
            }
        }
        .padding()
        .navigationBarHidden(true)
    }
    
    private func dismissToHome() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController?.dismiss(animated: true, completion: nil)
        }
    }
}

struct WorkoutCompletionView_Previews: PreviewProvider {
    static var previews: some View {
        WorkoutCompletionView(exerciseType: "ベンチプレス", weight: 60.0, reps: 10)
    }
}