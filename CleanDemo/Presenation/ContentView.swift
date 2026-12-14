import SwiftUI
import Playgrounds

struct ContentView: View {
    @StateObject var viewModel = UserViewModel(usecase: GetUserDataUsecase(repository: UserRepository(apimanager: APIManager())))
    
    var body: some View {
        List(){
            ForEach(viewModel.user,id: \.id){ user in
                Text(user.name)
            }
        }
        .task {
            await viewModel.dispalyData()
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
