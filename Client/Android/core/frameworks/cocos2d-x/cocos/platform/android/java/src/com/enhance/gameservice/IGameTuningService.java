/*
 * IGameTuningService.java  —  SSZG arm64 适配用的 stub
 *
 * 原工程依赖 com.enhance.gameservice（联发科/厂商 GPU 调优服务）的 AIDL 生成的
 * Java 接口。该 SDK 只在部分渠道包中随渠道 jar 提供，本工程未随源码分发，
 * 而 cocos2d-x 的 Cocos2dxHelper.java 又硬引用它。
 *
 * 这里提供一个同名同签名的空实现：
 *   - 编译期满足 Cocos2dxHelper 的引用
 *   - 运行期 bindService 失败后不会走到这些方法，即使走到也返回 -1（=不支持）
 *
 * 该功能仅影响"降低分辨率/锁帧/加速加载"等厂商调优，对游戏玩法无任何影响。
 */
package com.enhance.gameservice;

import android.os.IBinder;
import android.os.RemoteException;

public interface IGameTuningService {

    int setPreferredResolution(int resolution) throws RemoteException;

    int setFramePerSecond(int fps) throws RemoteException;

    int boostUp(int seconds) throws RemoteException;

    int getAbstractTemperature() throws RemoteException;

    int setGamePowerSaving(boolean enable) throws RemoteException;

    /** AIDL 生成的 Stub，这里退化为一个永不连上的占位实现。 */
    abstract class Stub implements IGameTuningService {

        public static IGameTuningService asInterface(IBinder service) {
            // 厂商服务不存在 -> 返回 null；调用方已有 null 检查
            if (service == null) {
                return null;
            }
            return new Stub() {
                @Override public int setPreferredResolution(int r) { return -1; }
                @Override public int setFramePerSecond(int f) { return -1; }
                @Override public int boostUp(int s) { return -1; }
                @Override public int getAbstractTemperature() { return -1; }
                @Override public int setGamePowerSaving(boolean e) { return -1; }
            };
        }

        public IBinder asBinder() {
            return null;
        }
    }
}
