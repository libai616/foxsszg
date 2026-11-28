#ifndef AudioRecoder_h
#define AudioRecoder_h

#import "cocos2d.h"
#include "ccapi/LuaHelper.h"
#import "platform/CCGLView.h"
#import "CCEAGLView-ios.h"
#include "base/CCDirector.h"
//#import "platform/ios/RootViewController.h"
#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
#import <MediaPlayer/MediaPlayer.h>

@interface AudioRecorder:NSObject<AVAudioRecorderDelegate>

@property (nonatomic, strong) AVAudioRecorder *recorder;
@property (nonatomic, strong) NSString *wavFilePath;
@property int type;

// 获取共享实例(单例模式)
+(id)sharedInstance;
-(bool)init:(int)sampleRate type:(int)type wavFilePath:(NSString*)path;
-(int)getVol;
-(void)setVol:(int)percent;
-(bool)startRecord;
-(void)stop;
-(bool)isRecording;

@end

#endif
