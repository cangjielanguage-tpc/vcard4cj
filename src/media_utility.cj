package com.wqy.vcard

from encoding import base64.*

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
            ""
        }
    }
}
