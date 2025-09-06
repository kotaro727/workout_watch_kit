import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("ワークアウト")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)
                
                List {
                    NavigationLink("新しいワークアウト", destination: ExerciseSelectionView())
                    NavigationLink("記録履歴", destination: WorkoutHistoryView())
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}