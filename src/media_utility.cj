package vcard

from encoding import base64.*
from std import io.*

class MediaUtility {
    public static func encodeImageToBase64(path: String) {
        let stream = FileStream(path, OpenMode.Open)
        let bytes: Array<UInt8>
        if (stream.openFile()) {
            if (stream.canRead()) {
                bytes = stream.readAllBytes()
                stream.flush()
                stream.close()
                toBase64String(bytes)
            } else {
                throw Exception("Failed to Read the image")
            }
        } else {
            throw Exception("Failed to Read the image")
        }
    }
    public static func decodeBase64ToImage(base64: String, path!: String = "image.jpg") {
        let bytes = fromBase64String(base64).getOrThrow()
        let stream = FileStream(path, OpenMode.Create)
        if (stream.openFile()) {
            if (stream.canWrite()) {
                stream.write(bytes)
                stream.flush()
                stream.close()
            } else {
                throw Exception("Failed to save the image")
            }
        } else {
            throw Exception("Failed to save the image")
        }
    }
}
