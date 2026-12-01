import Foundation
import CoreGraphics

/// 画像に重ねる注釈 1 つ分。座標は元画像のピクセル座標系
public struct Annotation: Identifiable, Equatable, Sendable {
    public enum Kind: Equatable, Sendable {
        case arrow(from: CGPoint, to: CGPoint)
        case rectangle(CGRect)
        case text(String, at: CGPoint)
    }

    public let id: UUID
    public var kind: Kind

    public init(id: UUID = UUID(), kind: Kind) {
        self.id = id
        self.kind = kind
    }

    /// 注釈が占める範囲。再描画範囲やヒットテストに使う
    public var bounds: CGRect {
        switch kind {
        case let .arrow(from, to):
            CGRect(
                x: min(from.x, to.x), y: min(from.y, to.y),
                width: abs(to.x - from.x), height: abs(to.y - from.y)
            )
        case let .rectangle(rect):
            rect.standardized
        case let .text(_, at):
            CGRect(origin: at, size: .zero)
        }
    }
}
