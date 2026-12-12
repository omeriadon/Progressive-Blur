import Glur
import SwiftUI

struct ContentView: View {
	var body: some View {
		NavigationStack {
			VStack {
				ScrollView {
					LazyVStack {
						ForEach(1 ... 100, id: \.self) { num in
							RoundedRectangle(cornerRadius: 8)
								.fill(
									LinearGradient(colors: [.red, .blue], startPoint: .leading, endPoint: .trailing)
								)
								.frame(height: 50)
								.overlay(Text("monkey \(num)").foregroundColor(.white))
								.padding(.horizontal)
						}
					}
				}
				.overlay(alignment: .top) {
					GeometryReader { geom in
						VariableBlurView(maxBlurRadius: 10)
							.frame(height: geom.safeAreaInsets.top)
							.ignoresSafeArea()
					}
				}
				.overlay(alignment: .bottom) {
					GeometryReader { geom in
						VStack {
							Spacer()
							VariableBlurView(maxBlurRadius: 10, direction: .blurredBottomClearTop)
								.frame(height: geom.safeAreaInsets.bottom)
						}
						.ignoresSafeArea()
					}
				}
			}
			//            .navigationTitle("Test")
		}
	}
}

#Preview {
	ContentView()
}
