/**----------------------------------------------------+
 *  * 
 *  * @author whjing2011@gmail.com
 *  +-----------------------------------------------------*/

#import "UtilIDFA.h"
#import <AdSupport/AdSupport.h>

@implementation UtilIDFA
// 唯一IDFA在KeyChain中的key
static NSString *userSingleIDFAKey = @"_SYGAME_ABC_EquipmentSingleIDFA";
static NSString *userSingleIDFAServiceKey = @"_SYGAME_ABC_EquipmentSingleIDFAService";
// 无效IDFA
static NSString *invalidIDFA = @"00000000-0000-0000-0000-000000000000";

// 获取IDFA
+(NSString *)getIDFA{
    //定义存入keychain中的账号 也就是一个标识 表示是某个app存储的内容   bundle id就好
    //测试用 清除keychain中的内容
    //[self delete:userSingleIDFAKey];
    //读取账号中保存的内容
    NSMutableDictionary *readUserPwd = (NSMutableDictionary *)[self load:userSingleIDFAKey];
    //NSLog(@"keychain------><>%@",readUserPwd);
    if (!readUserPwd) {
        //如果为空 说明是第一次安装 做存储操作
        NSLog(@"获取KeyChain中的IDFA失败，正在尝试获取系统IDFA...");
        NSString *identifierStr = [self getSystemIDFA];
        if ([identifierStr isEqualToString:invalidIDFA]) {
            NSLog(@"获取系统IDFA失败，获取随机IDFA...");
            identifierStr = [self getRandomIDFA];
        }
        NSLog(@"已获取IDFA(%@)并保存。", identifierStr);
        NSMutableDictionary *usernamepasswordKVPairs = [NSMutableDictionary dictionaryWithObject:identifierStr forKey:userSingleIDFAServiceKey];
        [self save:userSingleIDFAKey data:usernamepasswordKVPairs];
        return identifierStr;
    }else{
        NSLog(@"从keyChain中获取到IDFA(%@)", [readUserPwd objectForKey:userSingleIDFAServiceKey]);
        return [readUserPwd objectForKey:userSingleIDFAServiceKey];
    }
}

+(NSString *)getSystemIDFA {
    return [[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString];
}

/**
 *  生成随机UUID格式字符串
 *
 */
+(NSString *)getRandomIDFA {
    return [[NSUUID new] UUIDString];
}

//储存
+ (void)save:(NSString *)service data:(id)data {
    //Get search dictionary
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:service];
    //Delete old item before add new item
    SecItemDelete((__bridge CFDictionaryRef)keychainQuery);
    //Add new object to search dictionary(Attention:the data format)
    [keychainQuery setObject:[NSKeyedArchiver archivedDataWithRootObject:data] forKey:(__bridge id)kSecValueData];
    //Add item to keychain with the search dictionary
    SecItemAdd((__bridge CFDictionaryRef)keychainQuery, NULL);
}

+ (NSMutableDictionary *)getKeychainQuery:(NSString *)service {
    return [NSMutableDictionary dictionaryWithObjectsAndKeys:
            (__bridge id)kSecClassGenericPassword,(__bridge id)kSecClass,
            service, (__bridge id)kSecAttrService,
            service, (__bridge id)kSecAttrAccount,
            (__bridge id)kSecAttrAccessibleAfterFirstUnlock,(__bridge id)kSecAttrAccessible,
            nil];
}

//取出
+ (id)load:(NSString *)service {
    id ret = nil;
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:service];
    //Configure the search setting
    //Since in our simple case we are expecting only a single attribute to be returned (the password) we can set the attribute kSecReturnData to kCFBooleanTrue
    [keychainQuery setObject:(__bridge id)kCFBooleanTrue forKey:(__bridge id)kSecReturnData];
    [keychainQuery setObject:(__bridge id)kSecMatchLimitOne forKey:(__bridge id)kSecMatchLimit];
    CFDataRef keyData = NULL;
    if (SecItemCopyMatching((__bridge CFDictionaryRef)keychainQuery, (CFTypeRef *)&keyData) == noErr) {
        @try {
            ret = [NSKeyedUnarchiver unarchiveObjectWithData:(__bridge NSData *)keyData];
        } @catch (NSException *e) {
            NSLog(@"Unarchive of %@ failed: %@", service, e);
        } @finally {
        }
    }
    if (keyData)
        CFRelease(keyData);
    return ret;
}

//删除
+ (void)delete:(NSString *)service {
    NSMutableDictionary *keychainQuery = [self getKeychainQuery:service];
    SecItemDelete((__bridge CFDictionaryRef)keychainQuery);
}

@end
