local slot0_0
slot0_0 = class("TianYuTianYuanURExchangeRePage", import("view.activity.CorePage.TianYuTianYuan.TianYuTianYuanURExchangePage"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	ActivityRemasterUtil.AdapterCoreScene(slot0, slot1, slot2, slot3)
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:UpdateTime()
end

slot0_0.UpdateTime = function(slot0)
	ActivityRemasterUtil.UpdateTime(slot0)
end

return slot0_0
