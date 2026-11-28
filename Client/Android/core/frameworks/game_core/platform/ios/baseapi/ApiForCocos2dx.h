//
// ApiForCocos2dx.h
//
// Created by whjing2012 on 16/7/1
//

#ifndef ApiForCocos2dx_h
#define ApiForCocos2dx_h

#import "cocos2d.h"
#import <Foundation/Foundation.h>
#include "SdkBase.h"

@interface ApiForCocos2dx : NSObject

@property SdkBase *sdk;

+(id)sharedInstance;
-(int)freeSpace;
-(int)totalSpace;
+(NSString *)getPacketIDByTxt;

@end

#endif
