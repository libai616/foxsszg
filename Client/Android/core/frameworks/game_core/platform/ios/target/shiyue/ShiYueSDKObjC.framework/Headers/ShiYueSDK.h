//
//  ShiYueSDK.h
//  ShiYueSDKObjC
//
//  Created by 黄杨杨 on 2017/4/10.
//  Copyright © 2017年 com.shiyuegame. All rights reserved.
//

#import <UIKit/UIKit.h>

@class AppInfo, RoleInfo, AccountInfo, PayInfo;

/**
 回调类型
 */
typedef enum : NSUInteger {
    SYCallbackTypeSDKInit,
    SYCallbackTypeLogin,
    SYCallbackTypeLogout,
    SYCallbackTypePay
} SYCallbackType;

@interface ShiYueSDK : NSObject

/**
 *  初始化设置
 */
@property(nonatomic) AppInfo *setting;

/**
 *  sdk是否初始化
 */
@property(nonatomic) BOOL sdkReady;

/**
 *  已经登录帐号的ID，为空表示未登录帐号
 */
@property(nonatomic, copy) NSString *accountID;

/**
 *  已经登录的角色信息
 */
@property(nonatomic) RoleInfo *roleInfo;

/**
 *  已经登录的账户信息，为空表示未登录帐号
 */
@property(nonatomic) AccountInfo *accountInfo;

/**
 *  实名制信息，为空则表示未实名认证
 */
@property(nonatomic) NSDictionary *extraInfo;

/**
 *  唯一共享示例
 */
+ (instancetype)sharedInstance;

/**
 *  SDK启动入口
 *
 *  @param appInfo app参数，由客户端传入
 */
- (void)startWithAppInfo:(AppInfo *)info;
- (void)startWithAppID:(NSString *)appId channelId:(NSString *)channelId appSecret:(NSString *)appSecret publicKey:(NSString *)publicKey openDebug:(BOOL)openDebug openTest:(BOOL)openTest;


//***----->数据设置获取<-----***//
/**
 *  获取KeyChain中唯一IDFA
 *
 */
- (NSString *)getSingleIDFA;

/**
 *  获取系统的IDFA
 *
 */
- (NSString *)getSystemIDFA;

/**
 *  获取IDFV（这个值当用户重装应用后可能被重置)
 *
 */
- (NSString *)getIDFV;

/**
 *  获取渠道ID
 *
 */
- (NSString *)getChannelId;

/**
 *  获取应用ID
 *
 */
- (NSString *)getAppID;

/**
 *  获取内网IP及网络信息
 *
 */
- (NSDictionary *)getNetworkIP;

/**
 *  获取外网IP
 *
 */
- (NSString *)getOutsideNetworkIP;

/**
 *  设置悬浮球大小（默认为50）
 *
 */
- (void)setFloatingBallSize:(NSUInteger)size;


//***----->界面和弹窗管理<-----***//
/**
 *  显示登录界面
 */
- (void)displayLoginWindow;

/**
 *  显示帐号中心界面
 */
- (void)displayAccountCenter;

/**
 *  关闭弹出的窗口
 */
//FIXME: 关闭单个还是所有窗口？现在是关闭所有
- (void)popupClose;

/**
 *  弹出消息提示框，显示一定时间后自动消失
 *
 */
- (void)alertWithMessage:(NSString *)message;
- (void)alertWithMessage:(NSString *)message delay:(CGFloat)delay;


//***----->统计信息上报<-----***//
/**
 *  角色创建
 *
 *  @param roleID     角色ID
 *  @param roleName   角色名
 *  @param serverID   服务器ID
 *  @param serverName 服务器名字
 */
- (void)eventRoleCreateWithRoleID:(NSString *)roleID roleName:(NSString *)roleName serverID:(NSString *)serverID serverName:(NSString *)serverName;

/**
 *  角色登录
 *
 *  @param roleLevel  角色等级
 */
- (void)eventRoleLoginWithRoleID:(NSString *)roleID roleName:(NSString *)roleName roleLevel:(NSInteger)roleLevel serverID:(NSString *)serverID serverName:(NSString *)serverName;

/**
 *  角色升级
 *
 *  @param level    当前等级
 *  @param toLevel  即将到达的等级
 */
- (void)eventLevupWithRoleID:(NSString *)roleID serverID:(NSString *)serverID level:(NSInteger)level toLevel:(NSInteger)toLevel;

/**
 *  游戏更新开始
 *
 *  @param version   当前版本
 *  @param toVersion 即将更新的版本
 */
- (void)eventUpgradeBeginWithVersion:(NSString *)version toVersion:(NSString *)toVersion;

/**
 *  游戏更新完成
 *
 */
- (void)eventUpgradeFinishWithVersion:(NSString *)version toVersion:(NSString *)toVersion;

/**
 *  游戏加载开始
 */
- (void)eventLoadingBegin;

/**
 *  游戏加载完成
 */
- (void)eventLoadingFinish;

//***----->支付相关<-----***//
/**
 *  支付
 *
 *  @param info 支付参数
 */
- (void)payWithAmount:(CGFloat)amount subject:(NSString *)subject roleId:(NSString *)roleId roleLevel:(NSInteger)roleLevel serverId:(NSString *)serverId notifyURL:(NSString *)notifyURL exdata:(NSString *)exdata productId:(NSString *)productId;


//***----->回调<-----***//
typedef void (^SYCallbackDoBlock)(NSDictionary *result);

/**
 *  用于存储回调的字典
 */
@property(nonatomic) NSMutableDictionary<NSNumber *, SYCallbackDoBlock> *callbackDict;

/**
 *  设置回调处理
 *
 *  @param type 回调类型
 *  @param deal 回调操作
 */
- (void)setSYCallbackDealWithType:(SYCallbackType)type deal:(SYCallbackDoBlock)deal;

/**
 *  执行回调处理
 *
 *  @param type 回调类型
 *  @param info 回调处理信息
 */
- (void)doSYCallbackWithType:(SYCallbackType)type info:(NSDictionary *)info;

//***----->其它功能<-----***//
/**
 *  绑定手机号
 *
 *  @param phoneNumber 手机号码
 *  @param code        验证码
 *  @param callback    请求回调
 */
- (void)bindPhoneNumberWithPhoneNumber:(NSString *)phoneNumber code:(NSString *)code callback:(void(^)(NSDictionary *response))callback;

/**
 *  获取手机验证码（用于手机绑定）
 *
 *  @param phoneNumber 手机号码
 *  @param callback    请求回调
 */
- (void)getCodeWithPhoneNumber:(NSString *)phoneNumber  callback:(void(^)(NSDictionary *response))callback;

/**
 *  获取当前账号已绑定的手机号
 */
- (NSString *)getBindPhone;

/**
 *  账号登出
 */
- (void)logout;

/**
 *  显示遮罩
 */
- (void)showOverlay;

/**
 *  隐藏遮罩
 */
- (void)hideOverlay;

//***----->微信相关<-----***//
- (BOOL)handleOpenWithURL:(NSURL *)url;

/**
 *  微信初始化配置
 *
 *  @param appKey                微信开放平台上注册的AppKey
 *  @param appSecret 微信开放平台上注册的AppSecret
 */
- (void)setWeChatAppKey:(NSString *)appKey appSecret:(NSString *)appSecret;

/**
 *  微信登录授权请求
 */
- (void)sendWeChatAuthRequest;

//***----->QQ相关<-----***//
/**
 *  QQ登录授权请求
 */
- (void)sendQQAuthRequest;

/**
 *  QQ初始化配置
 *
 *  @param appId                微信开放平台上注册的AppKey
 *  @param appKey 微信开放平台上注册的AppSecret
 */
- (void)setQQAppID:(NSString *)appId appKey:(NSString *)appKey;

@end












