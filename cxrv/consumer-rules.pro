# ViewTypeDelegate.viewType的默认实现是javaClass.hashCode()，依赖Class对象的身份，
# 若R8的水平类合并（horizontal class merging）让多个ViewTypeDelegate子类共享同一个Class，
# 则viewType冲突，后注册的ViewTypeDelegate会被静默丢弃，运行时无法获取正确的ViewType。
# -keepnames保留类名，将ViewTypeDelegate子类排除出合并候选，仍允许未使用的类被移除。
-keepnames class * extends com.xiaocydx.cxrv.multitype.ViewTypeDelegate
