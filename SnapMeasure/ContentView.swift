import SwiftUI
struct ContentView: View {
    @State private var measurements: [String] = []
    @State private var currentLength = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 30) {
                Text("📏 Snap Measure").font(.system(size: 38, weight: .bold)).foregroundColor(.white).padding(.top, 50)
                Image(systemName: "ruler").font(.system(size: 100)).foregroundColor(.white)
                Text("AR Measurement").font(.title2).foregroundColor(.white.opacity(0.8))
                VStack(spacing: 15) {
                    TextField("Enter measurement", text: $currentLength).padding().background(Color.white.opacity(0.9)).cornerRadius(10)
                    Button(action: addMeasurement) {
                        Text("Add Measurement").font(.headline).foregroundColor(.white).frame(maxWidth: .infinity).padding().background(Color.green).cornerRadius(15)
                    }
                }.padding(.horizontal)
                if !measurements.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Measurements").font(.headline).foregroundColor(.white)
                        ForEach(measurements, id: \.self) { m in
                            Text("• \(m)").foregroundColor(.white)
                        }
                    }.padding().background(Color.white.opacity(0.2)).cornerRadius(15).padding(.horizontal)
                }
                Spacer()
            }
        }
    }
    func addMeasurement() {
        if !currentLength.isEmpty {
            measurements.append(currentLength)
            currentLength = ""
        }
    }
}
#Preview { ContentView() }
