local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.MVC = slot0_0.MVC or {}
slot0_0.MVC.Command = class("MVC.Command")
slot0_0.MVC.Command.__name = "MVC.Command"

slot0_0.MVC.Command.Ctor = function(slot0)
end

slot0_0.MVC.Command.Initialize = function(slot0)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)
end

slot0_0.MVC.Command.Update = function(slot0)
end

slot0_0.MVC.Command.Dispose = function(slot0)
	slot0_0.EventListener.DetachEventListener(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end

slot0_0.MVC.Command.GetState = function(slot0)
	return slot0._state
end
