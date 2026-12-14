#ifndef __MULLE_OBJC__
# import <Foundation/Foundation.h>
#else
# import <MulleObjCValueFoundation/MulleObjCValueFoundation.h>
#endif

#include <stdint.h>


int   main( void)
{
   @autoreleasepool
   {
      NSString      *s;

      // A leading BOM is not part of the string. It is stripped by
      // mulle_utf16_information, which leaves a zero-length string behind.
      {
         mulle_utf16_t  bom[] = { 0xFEFF, 0 };

         s = [[[NSString alloc] mulleInitWithUTF16String:bom] autorelease];
         mulle_printf( "bom only: %s\n", s ? [s UTF8String] : "(nil)");
         mulle_printf( "bom only length: %lu\n", (unsigned long) [s length]);
      }

      // Same with text behind the BOM. The BOM must not show up in the
      // result, nor may the string be truncated or mangled.
      {
         mulle_utf16_t  bomabc[] = { 0xFEFF, 'A', 'B', 'C', 0 };

         s = [[[NSString alloc] mulleInitWithUTF16String:bomabc] autorelease];
         mulle_printf( "bom+text: %s\n", s ? [s UTF8String] : "(nil)");
         mulle_printf( "bom+text length: %lu\n", (unsigned long) [s length]);
      }

      // Longer than the tagged pointer capacity, so the ASCII
      // class-cluster constructor is used. It must skip the BOM too.
      {
         mulle_utf16_t  bomlong[] = { 0xFEFF, 'H', 'e', 'l', 'l', 'o', ',',
                                      ' ', 'W', 'o', 'r', 'l', 'd', '!', 0 };

         s = [[[NSString alloc] mulleInitWithUTF16String:bomlong] autorelease];
         mulle_printf( "bom+long: %s\n", s ? [s UTF8String] : "(nil)");
         mulle_printf( "bom+long length: %lu\n", (unsigned long) [s length]);
      }
   }
   return( 0);
}
