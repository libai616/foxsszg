/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"

#import "AppSdkGame.h"
#import "SdkGame.h"
#import "CCGameEnv.h"

@implementation AppSdkGame

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    NSLog(@"=======init==start");
    [super application:application didFinishLaunchingWithOptions:launchOptions];
    //SDK方法，按顺序调用：
    [[SdkGame alloc] init];
    NSLog(@"=======init==end");
    return YES;
}


- (BOOL)application:(UIApplication *)application handleOpenURL:(NSURL *)url {
    return [[ShiYueSDK sharedInstance] handleOpenWithURL:url];
}

- (BOOL)application:(UIApplication *)app openURL:(nonnull NSURL *)url sourceApplication:(nullable NSString *)sourceApplication annotation:(nonnull id)annotation {
    return [[ShiYueSDK sharedInstance] handleOpenWithURL:url];;
}

@end
