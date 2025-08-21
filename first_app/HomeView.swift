
import SwiftUI


struct HomeView: View {
    var body: some View {
        NavigationView(){
            VStack(){
             
                HomeHeaderView()
                HomeImageHeaderView()
                ViewMoreRow()
                .padding(.bottom,1)
                .padding(.top,15)
                ListItemsView()
                .padding(.bottom,10)
                .padding(.top,10)
         
            }
            .padding()
        }
    }
}

struct ViewMoreRow: View {
    var body: some View {
        HStack {
            Text("Top Rated")
            .font(.title)
            .fontWeight(.bold)
            
            Spacer()
            
            Button {}
            label: {
            HStack {
            Text("See All")
            Image(systemName: "chevron.right")
            }
            .foregroundStyle(.red)
            }
        }
    }
}

struct HomeHeaderView: View {
var body: some View {
HStack(){
    
    VStack(alignment: .leading){
        
        Text("Resturants").font(.largeTitle).fontWeight(.bold)
        
        Text("New York, USD")
            .font(.headline).fontWeight(.medium).foregroundStyle(.gray)
    }
    Spacer()
    Image("profile")
        .resizable()
        .frame(width: 60,height: 60)
        .aspectRatio(16/1,contentMode: ContentMode.fill)
        .clipShape(Circle())
   }
   }
  }



#Preview {
    HomeView()
}
