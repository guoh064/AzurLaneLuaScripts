local slot0_0, slot1_0, slot2_0
slot0_0 = class("MarseillaiseSpRePage", import(".TemplatePage.SpTemplatePage"))
slot1_0 = Vector2(225, -270)
slot2_0 = Vector2(515, -270)

slot0_0.OnFirstFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnFirstFlush(slot0)

	slot1 = slot0.activity:getConfig("config_client").linkPoolActID

	if not slot1 then
		pg.TipsMgr.GetInstance():ShowTips("未配置linkPoolActID！！！")
	else
		slot2 = getProxy(ActivityProxy):getActivityById(slot1)
		slot3 = slot1_0
		slot3 = slot2 and not slot2:isEnd() and slot1_0 or slot2_0

		setLocalPosition(slot0.getBtn, slot3)
		setLocalPosition(slot0.gotBtn, slot3)
		setLocalPosition(slot0.battleBtn, slot3)
	end
end

return slot0_0
