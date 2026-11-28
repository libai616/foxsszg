/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"
#import "SdkGame.h"
#import "CCGameEnv.h"
#include "LuaHelper.h"
#import "TE18DK.h"
#import "ApiForCocos2dx.h"

@implementation SdkGame

// 构造函数
-(id) init{
    if(self = [super init]){
        NSLog(@"SDK初始化处理开始");
        [[TE18DK sharedInstance] setDelegate:self];
        NSLog(@"SDK初始化处理完成");
    }
    return self;
}

#pragma USDKDelegate
//登录结果 SDK回调
-(void)loginResult:(NSNotification*)result{
    NSLog(@"loginResult,登录成功！");
    NSDictionary* userInfo=result.userInfo;
    NSString *userId = [userInfo valueForKey:@"userID"];
    NSString *username = [userInfo valueForKey:@"username"];
    NSString *token = [userInfo valueForKey:@"token"];
    NSString *channelID = [userInfo valueForKey:@"channelID"];
    NSString *str = [NSString stringWithFormat:@"%@#%@#%@#%@", userId,username,token,channelID];
    cocos2d::LuaHelper::getInstance()->addLuaFunc("sdkBackLogin", 1, [str UTF8String]);
    NSLog(@"SDK登录成功");
}

//支付结果 SDK回调
-(void)payResult:(NSNotification*)result{
    NSLog(@"payResult");
    
}

//退出结果 SDK回调
-(void)logoutResult:(NSNotification*)result{
    NSLog(@"logoutResult");
    cocos2d::LuaHelper::getInstance()->addLuaFunc("sdkBackSwitchAccount", 1, "个人中心退出帐号成功");
    NSLog(@"退出成功。");
}

// 初始化结果 SDK回调
-(void)initFinishResult:(NSNotification*)result{
    NSLog(@"initFinishResult");
}

// 自定义事件 SDK回调
-(void)cusEventResult:(NSNotification*)result{
    NSLog(@"自定义事件到来！");
}

//------------- 客户端请求SDK接口处理-------------

// 角色登录
-(void)login{
    NSLog(@"用户登录");
    [[TE18DK sharedInstance] login];
}

// 角色退出
-(void)logout{
    NSLog(@"退出");
    [[TE18DK sharedInstance] logout];
}

// 切换账号
-(void)switchAccount{
    NSLog(@"切换用户");
   // [[USDK sharedInstance] switchAccount];
    [[TE18DK sharedInstance] logout];
}

// 打开用户中心
-(void)showAccountCenter{
    [[TE18DK sharedInstance] showAccountCenter];
}

// 充值
-(void)pay:(NSString *)info{
    NSArray *infos = [info componentsSeparatedByString:@"#"];
    NSDictionary* payInfo = [NSDictionary dictionaryWithObjectsAndKeys:
                             [infos objectAtIndex:0], @"productId",
                             [infos objectAtIndex:1], @"productName",
                             [infos objectAtIndex:2], @"productDesc",
                             [infos objectAtIndex:3], @"money",
                             [infos objectAtIndex:6], @"serverId",
                             [infos objectAtIndex:7], @"serverName",
                             [infos objectAtIndex:8], @"roleId",
                             [infos objectAtIndex:9], @"roleName",
                             [infos objectAtIndex:12], @"extension",
                             nil];
    NSLog(@"payInfo dict =%@" , [payInfo description]);
    [[TE18DK sharedInstance] pay:payInfo];
}

@end
