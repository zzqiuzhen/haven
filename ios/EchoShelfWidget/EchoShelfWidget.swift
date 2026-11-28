import SwiftUI
import WidgetKit

/// 点一下 → 打开 App 并继续播放
private let deepLink = URL(string: "echoshelf://play")!

struct EchoShelfEntry: TimelineEntry {
  let date: Date
}

struct EchoShelfProvider: TimelineProvider {
  func placeholder(in context: Context) -> EchoShelfEntry {
    EchoShelfEntry(date: Date())
  }

  func getSnapshot(in context: Context, completion: @escaping (EchoShelfEntry) -> Void) {
    completion(EchoShelfEntry(date: Date()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<EchoShelfEntry>) -> Void) {
    completion(Timeline(entries: [EchoShelfEntry(date: Date())], policy: .never))
  }
}

private extension View {
  /// iOS 17 起小组件必须设置 containerBackground
  @ViewBuilder
  func echoshelfWidgetBackground() -> some View {
    if #available(iOSApplicationExtension 17.0, *) {
      self.containerBackground(for: .widget) { Color.clear }
    } else {
      self
    }
  }
}

struct EchoShelfWidgetView: View {
  @Environment(\.widgetFamily) private var family
  var entry: EchoShelfEntry

  var body: some View {
    content
      .echoshelfWidgetBackground()
      .widgetURL(deepLink)
  }

  @ViewBuilder
  private var content: some View {
    switch family {
    case .accessoryCircular:
      ZStack {
        AccessoryWidgetBackground()
        Image(systemName: "play.fill")
          .font(.system(size: 17, weight: .bold))
      }
    case .accessoryInline:
      Label("继续收听", systemImage: "play.fill")
    case .accessoryRectangular:
      HStack(spacing: 8) {
        Image(systemName: "play.circle.fill")
          .font(.system(size: 26))
          .widgetAccentable()
        VStack(alignment: .leading, spacing: 1) {
          Text("EchoShelf")
            .font(.system(size: 13, weight: .semibold))
            .widgetAccentable()
          Text("继续收听")
            .font(.system(size: 12))
            .opacity(0.85)
        }
        Spacer(minLength: 0)
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    default:
      VStack(spacing: 6) {
        Image(systemName: "play.circle.fill")
          .font(.system(size: 30))
          .foregroundStyle(.tint)
        Text("继续收听")
          .font(.system(size: 13, weight: .semibold))
        Text("EchoShelf")
          .font(.system(size: 11))
          .opacity(0.6)
      }
      .padding(8)
    }
  }
}

@main
struct EchoShelfWidget: Widget {
  private let kind = "EchoShelfWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: EchoShelfProvider()) { entry in
      EchoShelfWidgetView(entry: entry)
    }
    .configurationDisplayName("继续收听")
    .description("点一下打开 EchoShelf，继续播放上次听的有声书")
    .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryInline, .systemSmall])
  }
}
