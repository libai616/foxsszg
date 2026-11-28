// 
// ApiForCocos2dx.mm
// 
// 

#import "ApiForCocos2dx.h"
#include <sys/param.h>
#include <sys/mount.h>

// 沙盒Documents目录路径
#define DOC_PATH ([NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0])

@implementation ApiForCocos2dx

// 共享实例(单例模式)
+(id) sharedInstance{
   static dispatch_once_t pred = 0;
   __strong static id _sharedObject = nil;
   dispatch_once(&pred, ^{
       _sharedObject = [[self alloc] init];
   });
   return _sharedObject;
}

+(NSString *)getPacketIDByTxt
{
    NSString *path = [[NSBundle mainBundle] pathForResource:@"packetID" ofType:@"txt"];
    return [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:NULL];
}

// 获取手机剩余空间
-(int)freeSpace{
    @try {
        struct statfs buf;
        if(statfs("/var", &buf) >= 0){
            return (int)(buf.f_bsize * buf.f_bavail / 1024);
        }
    }
    @catch (NSException *exception) {
        NSLog(@"获取手机剩余空间失败");
    }
    return 0;
}

// 获取手机总空间
-(int)totalSpace{
    @try {
        struct statfs buf;
        if(statfs("/var", &buf) >= 0){
            return (int)(buf.f_bsize * buf.f_blocks / 1024);
        }
    }
    @catch (NSException *exception) {
        NSLog(@"获取手机总空间失败");
    }
    return 0;
}

@end
