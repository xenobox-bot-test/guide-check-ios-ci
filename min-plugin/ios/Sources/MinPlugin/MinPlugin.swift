import Capacitor

@objc(MinPlugin)
public class MinPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "MinPlugin"
    public let jsName = "Min"
    public let pluginMethods: [CAPPluginMethod] = []
}
