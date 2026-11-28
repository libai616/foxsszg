/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"

#import "AppSdkGame.h"
#import "CCGameEnv.h"
#import "SdkBase.h"

@implementation AppSdkGame

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    NSLog(@"=======init==start");
    [super application:application didFinishLaunchingWithOptions:launchOptions];
    [[SdkBase alloc] init];
    NSLog(@"=======init==end");
    return YES;
}

@end
