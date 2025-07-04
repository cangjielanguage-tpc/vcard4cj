/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * The file declars the MediaUtility class.
 */

package vcard4cj

import stdx.encoding.base64.*
import std.io.*
import std.fs.*

public class MediaUtility {
    /**
     * The Function is encodeImageToBase64
     *
     * @param path of String
     *
     * @since 0.35.6
     */
    public static func encodeImageToBase64(path: String): String {
        if (exists(path)) {
            let stream = File(path, OpenMode.ReadWrite)
            let bytes: Array<Byte>
            bytes = File.readFrom(path)
            stream.flush()
            stream.close()
            return toBase64String(bytes)
        } else {
            throw FSException("path is not existed")
        }
    }

    /**
     * The Function is decodeBase64ToImage
     *
     * @param path of String
     *
     * @since 0.35.6
     */
    public static func decodeBase64ToImage(base64: String, path!: String = "image.jpg") {
        let bytes = fromBase64String(base64).getOrThrow()
        if (path.endsWith(".jpg") || path.endsWith(".png") || path.endsWith(".jpeg")) {
            let stream = File(path, OpenMode.Write)
            if (stream.canWrite()) {
                stream.write(bytes)
                stream.flush()
                stream.close()
            } else {
                throw Exception("Failed to save the image")
            }
        } else {
            throw Exception("The image format is incorrect")
        }
    }
}
