/************************************************
 *
 ************************************************/

#if CC_TARGET_PLATFORM == CC_PLATFORM_WIN32

#include "platform/CCGameDevice.h"

// Accelerometer
#import<CoreMotion/CoreMotion.h>
#import<CoreFoundation/CoreFoundation.h>
#import<AdSupport/ASIdentifierManager.h>
#import <UIKit/UIKit.h>
#import "platform/ios/Reachability.h"
#import "baseapi/ApiForCocos2dx.h"
#import "baseapi/Speech.h"
#import "baseapi/AudioRecoder.h"
#import "baseapi/Webcam.h"
#import "ccapi/CCGameEnv.h"
#import <CoreTelephony/CTTelephonyNetworkInfo.h>
#import <CoreTelephony/CTCarrier.h>
#import "baseapi/UtilIDFA.h"
#import "sy_func_all_t.h"

NS_CC_BEGIN

int GameDevice::sdkCallFunc(std::string funname, std::string arg1, int arg2, float arg3, std::string arg4)
{
    if(funname == "testAllFunc"){//测试方法
        [SyFuncAllT test_all];
    }else if(funname == "sdkInit"){
        [[[ApiForCocos2dx sharedInstance] sdk] sdkInit];
    }else if(funname == "login"){
        [[[ApiForCocos2dx sharedInstance] sdk] login];
    }else if(funname == "logout"){
        [[[ApiForCocos2dx sharedInstance] sdk] logout];
    }else if(funname == "isSwitchAccount"){
        return [[[ApiForCocos2dx sharedInstance] sdk] isSwitchAccount];
    }else if(funname == "switchAccount"){
        [[[ApiForCocos2dx sharedInstance] sdk] switchAccount];
    }else if(funname == "isShowAccountCenter"){
        return [[[ApiForCocos2dx sharedInstance] sdk] isShowAccountCenter];
    }else if(funname == "showAccountCenter"){
        [[[ApiForCocos2dx sharedInstance] sdk] showAccountCenter];
    }else if(funname == "pay"){
        [[[ApiForCocos2dx sharedInstance] sdk] pay:[NSString stringWithUTF8String:arg1.c_str()]];
    }else if(funname == "submitExtraData"){
        [[[ApiForCocos2dx sharedInstance] sdk] submitExtraData:[NSString stringWithUTF8String:arg1.c_str()]];
    }else if(funname == "freeSpace"){
        return [[ApiForCocos2dx sharedInstance] freeSpace];
    }else if(funname == "totalSpace"){
        return [[ApiForCocos2dx sharedInstance] totalSpace];
    }else if(funname == "wifiState"){
        if ([[Reachability reachabilityForLocalWiFi] currentReachabilityStatus] != NotReachable)
        {
            return 3;
        }
        return 0;
    }else if(funname == "signalStrength"){
        return 100;
    }else if(funname == "batteryLevel"){
        UIDevice *device = [UIDevice currentDevice];
        device.batteryMonitoringEnabled = YES; 
        float batteryLevel = device.batteryLevel;
        device.batteryMonitoringEnabled = NO; 
        return batteryLevel*100;
    }else if(funname == "speechInit"){
        [Speech sharedInstance];
    }else if(funname == "audioInit"){
        int type = (int)arg3;
        return [[AudioRecorder sharedInstance] init:arg2 type:type wavFilePath:[NSString stringWithUTF8String:arg1.c_str()]] ? 1 : 0;
    }else if(funname == "audioStart"){
        return [[AudioRecorder sharedInstance] startRecord] ? 1 : 0;
    }else if(funname == "audioStop"){
        [[AudioRecorder sharedInstance] stop];
    }else if(funname == "audioIsRecording"){
        [[AudioRecorder sharedInstance] isRecording];
    }else if(funname == "audioSetVolume"){
        [[AudioRecorder sharedInstance] setVol:arg2];
    }else if(funname == "audioGetVolume"){
        return [[AudioRecorder sharedInstance] getVol];
    }else if(arg2 == 1 && funname == "webcam"){
        Webcam *webcam = [Webcam sharedInstance];
        webcam.filepath = [[NSString alloc] initWithUTF8String:arg1.c_str()];
        webcam.filename = [[NSString alloc] initWithUTF8String:arg4.c_str()];
        webcam.filetype = 1;
        [webcam TakePhoto];
    }else if(arg2 == 2 && funname == "webcam"){
        Webcam *webcam = [Webcam sharedInstance];
        webcam.filepath = [[NSString alloc] initWithUTF8String:arg1.c_str()];
        webcam.filename = [[NSString alloc] initWithUTF8String:arg4.c_str()];
        webcam.filetype = 1;
        [webcam OpenPhotoGallery];
    }else if(arg2 == 3 && funname == "webcam"){
        Webcam *webcam = [Webcam sharedInstance];
        webcam.filepath = [[NSString alloc] initWithUTF8String:arg1.c_str()];
        webcam.filename = [[NSString alloc] initWithUTF8String:arg4.c_str()];
        webcam.filetype = 2;
        [webcam TakePhoto];
    }else if(arg2 == 4 && funname == "webcam"){
        Webcam *webcam = [Webcam sharedInstance];
        webcam.filepath = [[NSString alloc] initWithUTF8String:arg1.c_str()];
        webcam.filename = [[NSString alloc] initWithUTF8String:arg4.c_str()];
        webcam.filetype = 2;
        [webcam OpenPhotoGallery];
    }else if(funname == "openUrl"){
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString: [[NSString alloc] initWithUTF8String:arg1.c_str()]]];
    }
    return -1;
}

std::string GameDevice::callFunc(std::string funname, std::string arg, int arg2, float arg3, std::string arg4)
{
    if(funname == "idfa"){
        NSString *idfa = [UtilIDFA getIDFA];
        return [idfa UTF8String];
    }else if(funname == "getuiId"){
        return GameEnv::getInstance()->getui_client_id;
    }else if(funname == "ip"){
    }else if(funname == "channel"){
    }else if(funname == "getBindPhone"){
        return [[[[ApiForCocos2dx sharedInstance] sdk] getBindPhone] UTF8String];
    }else if(funname == "bindPhone"){
        NSString* number = [[NSString alloc] initWithUTF8String:arg.c_str()];
        NSString* code = [[NSString alloc] initWithUTF8String:arg4.c_str()];
        [[[ApiForCocos2dx sharedInstance] sdk] bindPhone:number code:code];
    }else if(funname == "getDeviceName"){
        return "ios";
    }else if(funname == "app_name"){
        NSDictionary *infoDictionary =[[NSBundle mainBundle] infoDictionary];
        return [[infoDictionary objectForKey:@"CFBundleDisplayName"] UTF8String];
    }else if(funname == "package_name"){
        return [[[NSBundle mainBundle] bundleIdentifier] UTF8String];
    }else if(funname == "package_version"){
        NSDictionary *infoDictionary =[[NSBundle mainBundle]infoDictionary];
        return [[infoDictionary objectForKey:@"CFBundleShortVersionString"] UTF8String];
    }else if(funname == "system_version"){
        NSString* ver = [[UIDevice currentDevice] systemVersion];
        return [[NSString stringWithFormat:@"ios%@", ver] UTF8String];
    }else if(funname == "carrier_name"){
        CTTelephonyNetworkInfo *info = [[CTTelephonyNetworkInfo alloc] init];
        CTCarrier *carrier = [info subscriberCellularProvider];
        if (!carrier.isoCountryCode) {
            return "无卡";
        }else{
            return [[carrier carrierName] UTF8String];
        }
    }else{
        return [[[[ApiForCocos2dx sharedInstance] sdk] callFunc:[[NSString alloc] initWithUTF8String:funname.c_str()]
                                                           arg1:[[NSString alloc] initWithUTF8String:arg.c_str()]
                                                           arg2:arg2
                                                           arg3:arg3
                                                           arg4:[[NSString alloc] initWithUTF8String:arg4.c_str()]
        ] UTF8String];
    }
    return "";
}

void GameDevice::speechRecognize(std::string key, const char *data, int len)
{
    NSData *nsdata = [NSData dataWithBytes:data length: len];
    [[Speech sharedInstance] recognize:nsdata key:[NSString stringWithUTF8String:key.c_str()]];
}
NS_CC_END
#endif
