local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.MVC = slot0_0.MVC or {}
slot0_0.MVC.Proxy = singletonClass("MVC.Proxy")
slot0_0.MVC.Proxy.__name = "MVC.Proxy"

slot0_0.MVC.Proxy.Ctor = function(slot0)
end

slot0_0.MVC.Proxy.ActiveProxy = function(slot0)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)
end

slot0_0.MVC.Proxy.DeactiveProxy = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end
