import CoreGraphics

/// 編集中の画像と、その上の注釈の並び
public struct AnnotatedDocument: Sendable {
    public var imageSize: CGSize
    public private(set) var annotations: [Annotation] = []

    public init(imageSize: CGSize) {
        self.imageSize = imageSize
    }

    public mutating func add(_ annotation: Annotation) {
        annotations.append(annotation)
    }

    public mutating func remove(id: Annotation.ID) {
        annotations.removeAll { $0.id == id }
    }
}
