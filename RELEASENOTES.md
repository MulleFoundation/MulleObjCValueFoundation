## 0.28.0







* return an empty string when a leading BOM or zero leaves nothing
  behind, instead of calling the tagged pointer constructors with
  length zero, which assert
* guard Char7/Char5 tagged pointer construction with the runtime mask,
  so 32-bit builds don't create unsupported Char7 pointers
* fix the Char5 branches testing MulleObjCChar7TPSIndex instead of
  MulleObjCChar5TPSIndex, which left Char5 tagged pointers unused on
  32-bit
* use info.utf16len instead of info.utf8len when importing UTF16
  characters
* pass info.start and info.utf16len to the ASCII constructor in
  newStringWithUTF16Characters, so a stripped BOM is not encoded into
  the result (asserted in utf16to8cpy for longer ASCII input)






* Point the mulle-sde references to https://mulle-sde.github.io/ instead of the dead //github.com/mulle-sde links


feature: add NSCoder data sharing and improve mutable string nil handling

* NSData now implements -initWithCoder: and can decode bytes without copying when the decoder shares its archive data
* NSMutableString now drops nil and empty components at construction instead of storing NULL slots
* -substringToIndex:, -copy and -mulleCompactedString return valid empty strings for all-empty mutable strings
* appending nil or an empty string is now a no-op, and -stringByAppendingString: tolerates nil


## 0.27.0








* Document the `MulleObjCStringPrimitive` protocol family (base, ASCII, UTF16, UTF32) that concrete `NSString` class-cluster classes must implement
* Document new global constructors `MulleNewNumberWithUTF8Data` and `MulleNewBoolWithUTF8Data`
* Note `NSMutableString` conformance to `MulleObjCStringPrimitive` and bump referenced version macro to 0.27.0



* Document the `MulleObjCStringPrimitive` protocol family (base, ASCII, UTF16, UTF32) that concrete `NSString` class-cluster classes must implement
* Document new global constructors `MulleNewNumberWithUTF8Data` and `MulleNewBoolWithUTF8Data`
* Note `NSMutableString` conformance to `MulleObjCStringPrimitive` and bump referenced version macro to 0.27.0





* NSMutableData -mutableBytes no longer promotes a recorded capacity into -length or exposes uninitialized bytes as data
* -dataWithLength: and -initWithLength: now return zero-filled contents instead of undefined bytes
* tagged pointer float and double NSNumber values now convert to ASCII, fixing -stringValue/plist/JSON number output for those types
* MulleNewNumberWithUTF8Data and MulleNewBoolWithUTF8Data are now exported for use across library boundaries


### 0.26.1



* `-UTF8String` on UTF-32 backed strings now returns a properly autoreleased character buffer, preventing memory leaks and dangling pointers
