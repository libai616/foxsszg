/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"
#import "SdkBase.h"
#import "ccapi/CCGameEnv.h"
#include "ccapi/LuaHelper.h"
#import "baseapi/ApiForCocos2dx.h"

@implementation SdkBase

// 构造函数
-(id) init{
    if(self = [super init]){
        [[ApiForCocos2dx sharedInstance] setSdk:self];
    }
    return self;
}

//------------- 客户端请求SDK接口处理-------------

// sdk初始化
-(void)sdkInit{
}

// 角色登录
-(void)login{
}

// 角色退出
-(void)logout{
}

// 是否支持切换账号
-(NSInteger)isSwitchAccount{
    return 0;
}

// 切换账号
-(void)switchAccount{
}

// 是否能打开用户中心
-(NSInteger)isShowAccountCenter{
    return 0;
}

// 打开用户中心
-(void)showAccountCenter{
}

// 充值
-(void)pay:(NSString *)info{
}

// 角色信息上报
-(void)submitExtraData:(NSString *)data{
}

// 获取渠道
-(NSString*)getChannel{
    return @"";
}

// 获取手机绑定
-(NSString*)getBindPhone{
    return @"";
}

// 绑定手机
-(void)bindPhone:(NSString *)number code:(NSString *)code{
}

// 其它接口调用
-(NSString*)callFunc:(NSString *) funname arg1:(NSString *) arg1 arg2:(int) arg2 arg3:(float) arg3 arg4:(NSString *) arg4{ 
    return @"";
}
@end
