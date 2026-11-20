#ifndef __MULLE_OBJC__
# import <Foundation/Foundation.h>
#else
# import <MulleObjCValueFoundation/MulleObjCValueFoundation.h>
#endif


int   main( void)
{
   @autoreleasepool
   {
      NSString        *parts[ 4];
      NSString        *s;
      NSMutableString *ms;

      // nil and empty chunks are dropped at construction
      parts[ 0] = @"abc";
      parts[ 1] = nil;
      parts[ 2] = @"";
      parts[ 3] = @"xyz";

      ms = [[[NSMutableString alloc] initWithStrings:parts
                                               count:4] autorelease];
      mulle_printf( "nil/empty init: %s length: %lu\n",
                     [ms UTF8String], (unsigned long) [ms length]);

      // this used to hand a NULL slot to the autorelease pool
      s = [ms substringToIndex:1];
      mulle_printf( "nil/empty substringToIndex:1: %s\n", [s UTF8String]);

      // all-nil/empty construction
      parts[ 0] = nil;
      parts[ 1] = @"";
      ms = [[[NSMutableString alloc] initWithStrings:parts
                                               count:2] autorelease];
      mulle_printf( "all empty length: %lu\n", (unsigned long) [ms length]);
      mulle_printf( "all empty UTF8: '%s'\n", [ms UTF8String]);

      s = [ms substringWithRange:NSMakeRange( 0, 0)];
      mulle_printf( "all empty substring length: %lu\n",
                     (unsigned long) [s length]);

      s = [ms copy];
      mulle_printf( "all empty copy length: %lu\n",
                     (unsigned long) [s length]);

      s = [ms mulleCompactedString];
      mulle_printf( "all empty compacted length: %lu\n",
                     (unsigned long) [s length]);

      // appending nil or empty is a no-op
      ms = [[[NSMutableString alloc] init] autorelease];
      [ms appendString:nil];
      [ms appendString:@""];
      [ms appendString:@"a"];
      [ms appendString:nil];
      mulle_printf( "append nil/empty: %s length: %lu\n",
                     [ms UTF8String], (unsigned long) [ms length]);

      // stringByAppendingString: with nil
      s = [@"abc" stringByAppendingString:nil];
      mulle_printf( "stringByAppendingString:nil: %s\n", [s UTF8String]);
      s = [@"abc" stringByAppendingString:@""];
      mulle_printf( "stringByAppendingString:empty: %s\n", [s UTF8String]);

      // setString:@"" then compact and substring
      ms = [[[NSMutableString alloc] initWithString:@"abc"] autorelease];
      [ms setString:@""];
      mulle_printf( "setString empty length: %lu\n",
                     (unsigned long) [ms length]);
      s = [ms substringWithRange:NSMakeRange( 0, 0)];
      mulle_printf( "setString empty substring length: %lu\n",
                     (unsigned long) [s length]);
      s = [ms mulleCompactedString];
      mulle_printf( "setString empty compacted: '%s' length: %lu\n",
                     [s UTF8String], (unsigned long) [s length]);

      // deleting all characters leaves a usable empty string
      [ms setString:@"abc"];
      [ms deleteCharactersInRange:NSMakeRange( 0, 3)];
      s = [ms substringToIndex:0];
      mulle_printf( "deleted all substringToIndex:0 length: %lu\n",
                     (unsigned long) [s length]);
   }
   return( 0);
}
