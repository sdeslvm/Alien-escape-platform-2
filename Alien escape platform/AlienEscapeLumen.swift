import Foundation
import SwiftUI

struct AlienEscapeEntryScreen: View {
    @StateObject private var loader: AlienEscapeWebLoader

    init(loader: AlienEscapeWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            AlienEscapeWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                AlienEscapeProgressIndicator(value: percent)
            case .failure(let err):
                AlienEscapeErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                AlienEscapeOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct AlienEscapeProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            AlienEscapeLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct AlienEscapeErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct AlienEscapeOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
