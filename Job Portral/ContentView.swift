import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            
            // Home
            NavigationView {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            
            // Jobs
            NavigationView {
                JobListingsView()
            }
            .tabItem {
                Image(systemName: "briefcase.fill")
                Text("Jobs")
            }
            
            // Profile
            NavigationView {
                ProfileView()
            }
            .tabItem {
                Image(systemName: "person.crop.circle")
                Text("Profile")
            }
            
            // Sign In
            NavigationView {
                SignInView()
            }
            .tabItem {
                Image(systemName: "lock.fill")
                Text("Sign In")
            }
        }
        .accentColor(.blue) // highlight color
    }
}

#Preview {
    ContentView()
}
