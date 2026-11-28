#include "AudioRecoder.h"

@implementation AudioRecorder

// 共享实例(单例模式)
+(id) sharedInstance{
    static dispatch_once_t pred = 0;
    __strong static id _sharedObject = nil;
    dispatch_once(&pred, ^{
        _sharedObject = [[self alloc] init];
    });
    return _sharedObject;
}

// 构造函数
-(id) init{
    if(self = [super init]){
    }
    // 隐藏音量显示
    MPVolumeView *volumeView = [[MPVolumeView alloc] initWithFrame:CGRectMake(-200, -200, 1, 1)];
    volumeView.showsRouteButton = NO;
    volumeView.showsVolumeSlider = YES;
    volumeView.autoresizingMask = UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleLeftMargin;
    auto glview = cocos2d::Director::getInstance()->getOpenGLView();
    CCEAGLView *eaglview = (CCEAGLView*) glview->getEAGLView();
    [eaglview addSubview:volumeView];
    [volumeView release];
    return self;
}

// 获取当前音量
-(int)getVol{
    MPMusicPlayerController* player = [MPMusicPlayerController applicationMusicPlayer];
    return (int)(player.volume * 100);
}

// 获取当前音量
-(void)setVol:(int)percent{
    if(percent < 0 || percent > 100) return;
    
    MPMusicPlayerController* player = [MPMusicPlayerController applicationMusicPlayer];
    player.volume = (float)percent / 100;
}

// 初始化
-(bool)init:(int)sampleRate type:(int)type wavFilePath:(NSString*)path{
    self.wavFilePath = path;
    self.type = type;
    
    [self setAudioSession]; // 先设置audio session
    
    NSMutableDictionary* setting = [NSMutableDictionary dictionary];
    // 音频格式
    [setting setObject:@(kAudioFormatLinearPCM) forKey:AVFormatIDKey];
    // 采样率
    [setting setObject:@(sampleRate) forKey:AVSampleRateKey];
    // 通道数
    [setting setObject:@1 forKey:AVNumberOfChannelsKey];
    // 每个采样点位数，分为8、16、24、32
    [setting setObject:@16 forKey:AVLinearPCMBitDepthKey];
    // 是否使用大端记录数据
    [setting setObject:@(NO) forKey:AVLinearPCMIsBigEndianKey];
    // 是否使用浮点数采样
    [setting setObject:@(NO) forKey:AVLinearPCMIsFloatKey];
    
    NSURL *url = [NSURL fileURLWithPath:path];
    NSError* error = nil;
    self.recorder = [[AVAudioRecorder alloc] initWithURL:url settings:setting error:&error];
    if(!self.recorder){
        NSLog(@"=> 录音设备初始化失败: %@", error);
        return false;
    }
    
    [self.recorder setDelegate:self];
    
    if(![self.recorder prepareToRecord]) {
        NSLog(@"录音设备未准备");
        return false;
    }
    return true;
}

// 设置AudioSession
-(void)setAudioSession{
    AVAudioSession *audioSession = [AVAudioSession sharedInstance];
    NSError *err = nil;
    [audioSession setCategory :AVAudioSessionCategoryPlayAndRecord error:&err];
    if(err){
        NSLog(@"=> 设置AudioSession时发生异常: %@ %ld %@", [err domain], [err code], [[err userInfo] description]);
        return;
    }
    err = nil;
    [audioSession setActive:YES error:&err];
    if(err){
        NSLog(@"=> 设置AudioSession时发生异常: %@ %ld %@", [err domain], [err code], [[err userInfo] description]);
        return;
    }
    
    // 调整音量
    UInt32 doChangeDefault = 1;
    AudioSessionSetProperty(kAudioSessionProperty_OverrideCategoryDefaultToSpeaker, sizeof(doChangeDefault), &doChangeDefault);
}

// 播放设置
-(void)setPlayAudioSession{
    AVAudioSession *audioSession = [AVAudioSession sharedInstance];
    NSError *err = nil;
    if(self.type == 2){
        [audioSession setCategory :AVAudioSessionCategorySoloAmbient error:&err];
    }else{
        [audioSession setCategory :AVAudioSessionCategoryPlayback error:&err];
    }
}

// 开始录音
-(bool)startRecord{
    if(self.type >= 1){
        [self setAudioSession]; // 先设置audio session
    }
    if(self.recorder.recording){
        NSLog(@"=> 录音设备被占用");
        return false;
    }
    if(![self.recorder record]){
        NSLog(@"=> 录音失败");
        return false;
    }
    return true;
}

// 停止录音
-(void)stop{
    if(!self.recorder.recording){
        return;
    }
    
    [self.recorder stop];
    if(self.type >= 1){
        [self setPlayAudioSession]; // 先设置audio session
    }
    return;
}

// 是否在录音中
-(bool)isRecording{
    return self.recorder.recording;
}

// 录音完成回调
-(void)audioRecorderDidFinishRecording:(AVAudioRecorder *)recorder successfully:(BOOL)flag{
    // NSLog(@"=> 录音完成");
}

// 录音编码错误回调
- (void)audioRecorderEncodeErrorDidOccur:(AVAudioRecorder *)recorder error:(NSError *)error{
    NSLog(@"=> 录音编码错误: %@", error);
}

@end
