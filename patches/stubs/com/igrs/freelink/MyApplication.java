package com.igrs.freelink;
import com.igrs.freelink.entity.Device;
public class MyApplication extends android.app.Application {
    public android.bluetooth.BluetoothDevice a2dpDevices;
    public static MyApplication getInstance() { return null; }
    public synchronized Device getCurrent_device() { return null; }
    public synchronized void setCurrent_device(Device d) {}
    public synchronized void setOperate_device(Device d) {}
}
