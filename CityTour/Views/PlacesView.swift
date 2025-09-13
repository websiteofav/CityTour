//
//  ContentView.swift
//  CityTour
//
//

import SwiftUI
struct PlacesView: View {
    
    @StateObject private var placesViewModel = PlacesViewModel()
    
    
    private var HorizontalList: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing:12) {
                ForEach(Keyword.allCases) { keyword in
                    Button {
                        Task {
                          await  placesViewModel.changeKeyword(to: keyword)

                        }
                    } label: {
                        Text(keyword.title).font(.system(size: 16, weight: .bold)).foregroundStyle(
                            placesViewModel.selectedKeyword == keyword ? .red:
                            .black).padding(.horizontal, 12)
                    }.scaleEffect(placesViewModel.selectedKeyword == keyword ? 0.85 : 1)

                }
            }.frame(height: 50)
        }
    }
    
    var body: some View {
        ZStack {
            VStack {
                HorizontalList
                List{
                    ForEach(placesViewModel.places){ place in
                        HStack{
                            AsyncImage(url: URL(string: place.photos?.first?.authorAttributions?.first?.photoUri ?? "")) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView().frame(width: 50, height: 50)
                                case .success(let image):
                                    image.resizable().aspectRatio(contentMode: .fill).frame(width: 50, height: 50).clipShape(RoundedRectangle(cornerRadius: 8))
                                case .failure(_):
                                    EmptyView()
                                @unknown default:
                                    EmptyView()
                                }
                                
                            }
                            VStack(alignment: .leading){
                                Text(place.displayName?.text ?? "").font(.system(size: 16, weight: .semibold))
                                Text(place.formattedAddress ?? "").font(.system(size: 14))
                                
                            }
                            Spacer()
                            HStack{
                                Image(systemName: "star.fill").foregroundStyle(.yellow)
                                Text(String(format: "%.2f", place.rating ?? 0.0)).font(.system(size: 14))
                            }
                        }
                    }
                }
                Spacer()
            }.alert(placesViewModel.alertTitle, isPresented: $placesViewModel.showAlert) {
                Button("OK") {
                }
            } message: {
                Text(placesViewModel.alertMessage)
            }

            if(placesViewModel.isLoading){
                Color.black.opacity(0.5).ignoresSafeArea()
                ProgressView().tint(.white)
            }
        }
    }
}

#Preview {
    PlacesView()
}
