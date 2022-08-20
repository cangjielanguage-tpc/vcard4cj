package com.wqy.vcard

from encoding import base64.*
from std import io.*

class MediaUtility {
    public static func encodeImageToBase64(path: String) {
        let stream = FileStream(path)
        let bytes: Array<UInt8>
        if (stream.openFile()) {
            bytes = stream.readAllBytes()
            stream.flush()
            stream.close()
            toBase64String(bytes)
        } else {
            throw Exception("Failed to Read the image")
        }
    }
    public static func decodeBase64ToImage(base64: String) {
        fromBase64String(base64)
    }
}
