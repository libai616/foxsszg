/**----------------------------------
* ios 启动入口基类 公共处理实现 
*------------------------------------*/
#import "cocos2d.h"

#import "AppGame.h"
#import <Bugly/Bugly.h>
#if __IPHONE_OS_VERSION_MAX_ALLOWED >= __IPHONE_10_0 
#import <UserNotifications/UserNotifications.h> 
#endif
#import "ccapi/CCGameEnv.h"

@implementation AppGame

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    //------------bugly----init--------
    BuglyConfig * config = [[BuglyConfig alloc] init];
    config.debugMode = YES;
    config.unexpectedTerminatingDetectionEnable=YES;
    [Bugly startWithAppId:@"ca583bdc5f" config:config ];
    //-----------bugly----init--end------
    [super application:application didFinishLaunchingWithOptions:launchOptions];
    return YES;
}

// --- 部分功能使用到竖屏需要处理这个 --
- (NSUInteger)application:(UIApplication *)application supportedInterfaceOrientationsForWindow:(UIWindow *)window
{
    return UIInterfaceOrientationMaskAllButUpsideDown;
}

@end
