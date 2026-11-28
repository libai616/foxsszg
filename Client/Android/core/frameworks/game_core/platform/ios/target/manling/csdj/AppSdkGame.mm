/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"

#import "AppSdkGame.h"
#import "SdkGame.h"
#import "CCGameEnv.h"
#import "TE18DK.h"

@implementation AppSdkGame

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    NSLog(@"=======init==start");
    [super application:application didFinishLaunchingWithOptions:launchOptions];
    //USDK三个方法，按顺序调用：
    [[TE18DK sharedInstance] application:application didFinishLaunchingWithOptions:launchOptions];
    [[TE18DK sharedInstance] setAppId:@"120" withAppKey:@"c8002c44bfb273a09f83b4fd964a943a" withChannelId:@"1201940"];
    [[TE18DK sharedInstance] TE18DKInit];
    [[SdkGame alloc] init];
    NSLog(@"=======init==end");
    return YES;
}

/**handler Url开始（只接入IOS正版的可以忽略，如果需要同时接入第三方渠道如爱思，XY的，务必接入）*/
-(BOOL)application:(UIApplication *)application handleOpenURL:(NSURL *)url{
    return [[TE18DK sharedInstance] application:application handleOpenURL:url];
}

#ifdef __IPHONE_9_0
-(BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<NSString *,id> *)options{
    return [[TE18DK sharedInstance] application:app openURL:url options:options];
}
#else
-(BOOL)application:(UIApplication *)application openURL:(NSURL *)url sourceApplication:(NSString *)sourceApplication annotation:(id)annotation{
    return [[TE18DK sharedInstance]application:application openURL:url sourceApplication:sourceApplication annotation:annotation];
}
#endif
/**handler Url 结果*/

@end
