import CoreGraphics
import Testing
@testable import ScotchCore

struct AnnotationTests {
    @Test func arrowBoundsIgnoresDirection() {
        let arrow = Annotation(kind: .arrow(from: CGPoint(x: 100, y: 80), to: CGPoint(x: 20, y: 10)))
        #expect(arrow.bounds == CGRect(x: 20, y: 10, width: 80, height: 70))
    }

    @Test func removeDeletesOnlyMatchingAnnotation() {
        var document = AnnotatedDocument(imageSize: CGSize(width: 200, height: 200))
        let keep = Annotation(kind: .rectangle(CGRect(x: 0, y: 0, width: 10, height: 10)))
        let drop = Annotation(kind: .text("memo", at: .zero))
        document.add(keep)
        document.add(drop)

        document.remove(id: drop.id)

        #expect(document.annotations == [keep])
    }
}
