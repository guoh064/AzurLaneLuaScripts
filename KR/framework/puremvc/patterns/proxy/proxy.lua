local slot1_0
slot1_0 = class("Proxy", import("..observer.Notifier"))

slot1_0.Ctor = function(slot0, slot1, slot2)
	if slot1 ~= nil then
		slot0:setData(slot1)
	end

	slot0.proxyName = slot2 or slot0.__cname or slot1_0.NAME
end

slot1_0.NAME = "Proxy"

slot1_0.getProxyName = function(slot0)
	return slot0.proxyName
end

slot1_0.setData = function(slot0, slot1)
	slot0.data = slot1
end

slot1_0.getData = function(slot0)
	return slot0.data
end

slot1_0.onRegister = function(slot0)
end

slot1_0.onRemove = function(slot0)
end

return slot1_0
