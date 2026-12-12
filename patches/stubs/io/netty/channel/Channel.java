package io.netty.channel;
public interface Channel { boolean isWritable(); boolean isActive(); ChannelFuture close(); }
