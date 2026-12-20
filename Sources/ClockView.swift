import SwiftUI

struct ClockView: View {
    @ObservedObject var store: ConfigStore

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1.0)) { context in
            Text(context.date.formatted(
                date: .omitted,
                time: store.config.showSeconds ? .standard : .shortened))
                .font(.system(size: store.config.fontSize,
                              weight: store.config.fontWeight,
                              design: store.config.fontDesign))
                .monospacedDigit()
                .fixedSize()
        }
    }
}
