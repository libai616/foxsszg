#ifndef SDKBASE_H
#define SDKBASE_H

@interface SdkBase : NSObject

-(void)sdkInit; // sdkInit
-(void)login; // 角色登录
-(void)logout; // 角色退出
-(NSInteger)isSwitchAccount; // 是否支持切换账号
-(void)switchAccount; // 切换账号
-(NSInteger)isShowAccountCenter;
-(void)showAccountCenter; // 打开用户中心
-(void)pay:(NSString *)info; // 充值
-(void)submitExtraData:(NSString *)data; // 角色数据上报
-(NSString*)getChannel; // 获取渠道
-(NSString*)getBindPhone; // 获取绑定手机号
-(void)bindPhone:(NSString *) number code:(NSString *)code; // 绑定手机号
-(NSString*)callFunc:(NSString *) funname arg1:(NSString *) arg1 arg2:(int) arg2 arg3:(float) arg3 arg4:(NSString *) arg4; // 其它接口

@end
#endif
