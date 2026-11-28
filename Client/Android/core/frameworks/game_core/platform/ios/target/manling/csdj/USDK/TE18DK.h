//
//  TE18DK.h
//  TE18DK
//
//  Created by 陈平峰 on 2017/8/9.
//  Copyright © 2017年 陈平峰. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

//接入系统需实现协议
@protocol TE18DKDelegate<NSObject>
//登录结果
-(void)loginResult:(NSNotification*)result;
//支付结果
-(void)payResult:(NSNotification*)result;
//退出结果
-(void)logoutResult:(NSNotification*)result;
//初始化结果
-(void)initFinishResult:(NSNotification*)result;
//自定义事件
-(void)cusEventResult:(NSNotification*)result;
@end

@interface TE18DK : NSObject

//配置
@property NSMutableDictionary* sdkConfig;
@property int userId;
@property int channelId;
@property NSString* ptUserId;
@property NSString* ptUserName;

//单例
+(TE18DK*) sharedInstance;
//版本
+(NSString*)sdkVersion;
-(void)setAppId:(NSString*)appId withAppKey:(NSString*) appKey withChannelId:(NSString*)channelId;
-(void) setDelegate:(id<TE18DKDelegate>)obj;

@end

//供接入系统使用
@interface TE18DK(Account)
-(void) TE18DKInit;
//登录
-(void)login;
//注销
-(void)logout;
//切换帐户
-(void)switchAccount;
//打开用户中心
-(void)showAccountCenter;
@end


@interface TE18DK(Pay)
//支付
-(void)pay:(NSDictionary*) productInfo;
@end

@interface TE18DK(Custom)
-(void)cusFunc:(NSDictionary*)params;
@end


//供渠道SDK使用
@interface TE18DK(Proxy)
+(NSString*) encodeHttpParams:(NSDictionary*)params encode:(NSStringEncoding)encoding;
-(void)loginSuc:(NSDictionary*)userInfo;
-(void)getOrderInfo:(NSDictionary*)productInfo payHandler:(void (^)(NSDictionary* orderInfo)) handler;
-(void)logoutSuc;
-(void)initFinish;
-(void)cusEvent:(NSDictionary*)params;
@end


//接入系统需实现协议
@interface TE18DK(AppDelegate)
- (void)application:(UIApplication*)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions;
//Deprecated in iOS 9.0.
- (BOOL)application:(UIApplication*)application openURL:(NSURL*)url sourceApplication:(NSString*)sourceApplication annotation:(id)annotation;
- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<NSString *,id> *)options;
- (BOOL)application:(UIApplication*)application handleOpenURL:(NSURL *)url;
- (void)applicationWillEnterForeground:(UIApplication *)application;
- (void)applicationDidBecomeActive:(UIApplication *)application;
- (BOOL) application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void (^_Nullable)(NSArray *_Nullable))restorationHandler;
@end
