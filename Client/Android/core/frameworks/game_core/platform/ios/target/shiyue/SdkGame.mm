/**----------------------------------
* ios 启动入口 SDK接口可以从这里处理 
*------------------------------------*/
#import "cocos2d.h"
#import "SdkGame.h"
#import "CCGameEnv.h"
#include "LuaHelper.h"
#import "baseapi/ApiForCocos2dx.h"

@implementation SdkGame

// 构造函数
-(id) init{
    if(self = [super init]){
        NSLog(@"SDK初始化处理开始");
        /**
         SDK初始化参数
         
         @param appId: 应用编号
         @param channelId: 渠道编号
         @param secret: 应用安全码
         @param publicKey: 通讯加密密钥
         @param openDebug: 是否开启调试模式，在正式上线时需要关闭
         @param openTest: 是否开启测试模式，开发调试时需要开启
         
         // 测试服参数
         [[ShiYueSDK sharedInstance] startWithAppID:@"101"
         channelId:@"101"
         appSecret:@"idhw19c71bc05m1"
         publicKey:@"MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQC7/ClLjRf324ClJROHfH0FX6yCmNvvG3XdpiENXVqHZ2JHnZKiARgxwWjsLgnzb99z9tJky1wUcs8KA0USeyiTRzr3TFGXduPZYJs8hbLe2baJ9V5igIpwQBqVz73JueHQ08/i1mMCMfuZkqiMlSAWyXo9BaC0G0pc7oSaZ0k/lwIDAQAB"
         openDebug:YES
         openTest:YES];
         */
        [[ShiYueSDK sharedInstance] startWithAppID:@"111"
                                         channelId:@"1000"
                                         appSecret:@"htvJOowhSugUZQwZVfnPhYXc"
                                         publicKey:@"MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAxGJgZlYoU7mtcKb8W33tJTFyr/Yd8CyZ8MRM2dCVJ6vpfwa0FvRJwPvRp3jPLjbiSRtC0i2NTro+o37tBlxSK7A7p9mp4JAylxJKSGsOAApumkeUiKuTfVWIbLRU1UTyQd+5Z2sOXervLc7e/lPL4yUsodzLYMqScGCZJiSlO+noxe+NywBM822xTOVzU5RSRtQFSQbKn3S5ptx/eIciJaBuPZYw4kMV/mq2L2oRSHEA0j8AT+Zk5VtZNbrrQv1vpwSJejHdZ5KsFsVRuOkDtibskv0a7ey6X/tqM8CceZmjxXIa2oVtutrcoE0lbiUg5eA4YS7SPENk3ybkJM2ikwIDAQAB"
                                          openDebug:true
                                          openTest:false];
        
        /**
         *  微信登录初始化配置
         *
         *  @param appKey       微信开放平台上注册的AppKey
         *  @param appSecret    微信开放平台上注册的AppSecret
         */
        // 诗悦游戏
        [[ShiYueSDK sharedInstance] setWeChatAppKey:@"wxb6ae6347c1001ef3" appSecret:@"369dd6df8146f74342f08b7c83a74d9e"];
        
        /**
         *  QQ登录初始化配置
         *
         *  @param appId    QQ互联平台上注册的AppId
         *  @param appKey   QQ互联平台上注册的AppKey
         */
        // 诗悦游戏（网页应用）
        [[ShiYueSDK sharedInstance] setQQAppID:@"101419662" appKey:@"a0033dedb7070a4aacd10343301d783f"];
        
        [[ShiYueSDK sharedInstance] setSYCallbackDealWithType:SYCallbackTypeSDKInit deal:^(NSDictionary * _Nullable result) {
            NSNumber *success = result[@"success"];
            if( [success boolValue] == false ) {
                NSLog(@"==> ShiYueSDK初始化失败，原因: %@", result[@"message"]);
                [[ShiYueSDK sharedInstance] alertWithMessage: result[@"message"]];
                // cocos2d::LuaHelper::getInstance()->addLuaFunc("sdkBackInfo", 1, "SDK初始化失败");
                return;
            }
        }];
        
        //MARK: 设置登录结果处理函数
        // 登录结果通知
        // 附加数据:
        // "success" : Bool 登录是否成功
        // "message" : String 附加消息
        // "account" : String 登录成功的帐号ID，登录失败时为空
        // "ts" : String 产生tick时使用的时间戳
        // "tick" : String 用于连接游戏服务器，登录失败时为空
        //
        // 客户端收到tick后，连接游戏服务器时将 account，ts，tick发送给游戏服务器
        // 游戏服务器按照下面的规则进行tick比较，SecretCode(注意:这个安全码由诗悦官方分配并只能保存在游戏服务器中))
        // 校验示例:
        // if (tick == md5(account + ts + SecretCode) && (now() - ts > [失效时间，一般为30秒，可自行定义])) {
        //     // 有效tick
        // } else {
        //     // 无效tick
        // }
        [[ShiYueSDK sharedInstance] setSYCallbackDealWithType:SYCallbackTypeLogin deal:^(NSDictionary * _Nullable result) {
            NSNumber *success = result[@"success"];
            //        NSLog(@"=> 账号登录回调:%@", result);
            if( [success boolValue] == false ){
                [[ShiYueSDK sharedInstance] alertWithMessage: result[@"message"]];
                return;
            }
            
            NSString* account = result[@"account"];
            NSString* ts = result[@"ts"];
            NSString* token = result[@"tick"];
            NSString* channelID = [[ShiYueSDK sharedInstance] getChannelId];
            NSString *str = [NSString stringWithFormat:@"%@#%@#%@#%@#%@", account, account, token, channelID, ts];
            cocos2d::LuaHelper::getInstance()->addLuaFunc("sdkBackLogin", 1, [str UTF8String]);
        }];
        
        //MARK: 设置支付结果处理函数
        // 支付结果通知
        // 附加数据:
        // "success" : Bool 登录是否成功
        // "message" : String 附加消息
        // "exdata" : String 附加数据
        [[ShiYueSDK sharedInstance] setSYCallbackDealWithType:SYCallbackTypePay deal:^(NSDictionary * _Nullable result) {
            NSLog(@"=> 收到ShiYueSDK的支付回调通知: %@", result);
            NSNumber *success = result[@"success"];
            if( [success boolValue] == false ) {
                [[ShiYueSDK sharedInstance] alertWithMessage: result[@"message"]];
                return;
            }
            [[ShiYueSDK sharedInstance] alertWithMessage: @"充值成功" delay: 1];
        }];

        //MARK: 设置登出结果处理函数
        // 登出结果通知
        // 附加数据: 无
        [[ShiYueSDK sharedInstance] setSYCallbackDealWithType:SYCallbackTypeLogout deal:^(NSDictionary * _Nullable result) {
            NSLog(@"=> 收到ShiYueSDK的帐号登出回调通知");
            // 重新打开登录界面
            // [[ShiYueSDK sharedInstance] displayLoginWindow];
            cocos2d::LuaHelper::getInstance()->addLuaFunc("sdkBackSwitchAccount", 1, "退出帐号成功");
        }];
        
        // 设置悬浮球大小
        [[ShiYueSDK sharedInstance] setFloatingBallSize:40];
        
        NSLog(@"SDK初始化处理完成");
    }
    return self;
}

//------------- 客户端请求SDK接口处理-------------

// sdk初始化
-(void)sdkInit{
}

// 角色登录
-(void)login{
    NSLog(@"用户登录");
    [[ShiYueSDK sharedInstance] displayLoginWindow];
}

// 是否能打开用户中心
-(NSInteger)isShowAccountCenter{
    return 1;
}

// 打开用户中心
-(void)showAccountCenter{
    [[ShiYueSDK sharedInstance] displayAccountCenter];
}

// 是否支持切换账号
-(NSInteger)isSwitchAccount{
    return 1;
}

// 切换账号
-(void)switchAccount{
    NSLog(@"切换用户");
    [[ShiYueSDK sharedInstance] logout];
}

// 获取渠道号
-(NSString*)getChannel{
    return [[ShiYueSDK sharedInstance] getChannelId];
}

// 角色数据上报
// 选择服务器 dataType为1；创建角色的时候，dataType为2；进入游戏时，dataType为3；等级提升时，dataType为4；退出游戏时，dataType为5
// {dataType, serverId, serverName, roleId, roleName, roleCTime, roleLev, gold}
-(void)submitExtraData:(NSString *)data{
    NSArray *infos = [data componentsSeparatedByString:@"#"];
    NSInteger dataType = [[infos objectAtIndex:0] intValue];
    NSString* roleId = [infos objectAtIndex:3];
    NSString* roleName = [infos objectAtIndex: 4];
    NSString* serverId = [infos objectAtIndex: 1];
    NSString* serverName = [infos objectAtIndex:2];
    NSInteger roleLev = [[infos objectAtIndex:6] intValue];
    if(dataType == 2){// 建号
        [[ShiYueSDK sharedInstance] eventRoleCreateWithRoleID:roleId roleName :roleName serverID:serverId serverName:serverName];
    }else if(dataType == 3){ // 登录
        [[ShiYueSDK sharedInstance] eventRoleLoginWithRoleID:roleId roleName:roleName roleLevel:roleLev serverID:serverId serverName:serverName];
    }else if(dataType == 4){ // 升级
        [[ShiYueSDK sharedInstance] eventLevupWithRoleID:roleId serverID:serverId level:roleLev-1 toLevel:roleLev];
    }
}

// 充值
-(void)pay:(NSString *)info{
    NSArray *infos = [info componentsSeparatedByString:@"#"];
    CGFloat amount = [[infos objectAtIndex:3] floatValue];
    NSString* subject = [infos objectAtIndex:1];
    NSString* roleId = [infos objectAtIndex:8];
    NSInteger roleLevel = [[infos objectAtIndex:10] intValue];
    NSString* serverId = [infos objectAtIndex:6];
    NSString* notifyURL = [NSString stringWithFormat:@"http://%@/api.php/pf/sygame/pay/", [infos objectAtIndex:13]];
    //NSString* exdata = [infos objectAtIndex:12];
    NSString* exdata = [NSString stringWithFormat:@"%@$$zszh_1000", [infos objectAtIndex:12]];
    NSString* productId = [infos objectAtIndex:0];
    NSLog(@"payInfo =%@" , infos);
    NSLog(@"notifyURL =%@" , notifyURL);
    [[ShiYueSDK sharedInstance] payWithAmount:amount subject:subject roleId:roleId roleLevel:roleLevel serverId:serverId notifyURL:notifyURL exdata:exdata productId:productId];
}


// 获取手机绑定
-(NSString*)getBindPhone{
    return [[ShiYueSDK sharedInstance] getBindPhone];
}

// 绑定手机
-(void)bindPhone:(NSString *)number code:(NSString *)code{
    if([code length] == 0){
        [[ShiYueSDK sharedInstance] getCodeWithPhoneNumber:number callback:^(NSDictionary * _Nullable result) {
            NSNumber *success = result[@"success"];
            if( [success boolValue] == false ) {
                cocos2d::LuaHelper::getInstance()->addLuaFunc("bindPhoneBack", 1, [result[@"message"] UTF8String]);
            }else{
                cocos2d::LuaHelper::getInstance()->addLuaFunc("bindPhoneBack", 0, [result[@"message"] UTF8String]);
            }
        }];
    }else{
        [[ShiYueSDK sharedInstance] bindPhoneNumberWithPhoneNumber:number code:code callback:^(NSDictionary * _Nullable result) {
            NSNumber *success = result[@"success"];
            if( [success boolValue] == false ) {
                cocos2d::LuaHelper::getInstance()->addLuaFunc("bindPhoneBack", 1, [result[@"message"] UTF8String]);
            }else{
                cocos2d::LuaHelper::getInstance()->addLuaFunc("bindPhoneBack", 0, [result[@"message"] UTF8String]);
            }
        }];
    }
}

@end
