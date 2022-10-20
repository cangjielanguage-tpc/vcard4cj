/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * The file declars the MediaUtility class.
 */
 
package vcard

from encoding import base64.*
from std import io.*
from std import fs.*

public class MediaUtility {
    /**
     * The Function is encodeImageToBase64
     *
     * @param path of String
     * 
     * @since 0.33.3
     */

    public static func encodeImageToBase64(path: String):String {
        let stream = File(path,OpenOption.Open(true,true))
        let bytes: Array<Byte>
            if (stream.canRead()) {
                bytes = File.readFrom(path)
                stream.flush()
                stream.close()
                return toBase64String(bytes)
            } else {
                throw Exception("Failed to Read the image")
            }
        
    }
    
    /**
     * The Function is decodeBase64ToImage
     *
     * @param path of String
     *
     * @since 0.33.3
     */
    public static func decodeBase64ToImage(base64: String, path!: String = "image.jpg") {
        let bytes = fromBase64String(base64).getOrThrow()
        let pathLower = path.toAsciiLower()
        if(path.endsWith(".jpg") || path.endsWith(".png") ||path.endsWith(".jpeg")  ){

        let stream = File(path,OpenOption.CreateOrTruncate(true))
            if (stream.canWrite()) {
                stream.write(bytes)
                stream.flush()
                stream.close()
            } else {
                throw Exception("Failed to save the image")
            }
        }else{
            throw Exception("The image format is incorrect")
        }

    }
}
