/**----------------------------------------------------+
 *  * 
 *  * @author whjing2011@gmail.com
 *  +-----------------------------------------------------*/

#ifndef UtilIDFA_h
#define UtilIDFA_h

@interface UtilIDFA : NSObject 

+(NSString *) getIDFA;
+(NSString *) getSystemIDFA;
+(NSString *) getRandomIDFA;
+(void)save:(NSString *)service data:(id)data;
+(id)load:(NSString *)service;
+(void)delete:(NSString *)service;

@end

#endif
