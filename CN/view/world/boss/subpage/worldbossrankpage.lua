slot0 = class("WorldBossRankPage", import("....base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldBossRankUI"
end

slot0.OnLoaded = function(slot0)
	slot0.numberTF1 = slot0._tf:Find("frame/list/number1")

	setActive(slot0.numberTF1, false)

	slot0.numberTF2 = slot0._tf:Find("frame/list/number2")

	setActive(slot0.numberTF2, false)

	slot0.numberTF3 = slot0._tf:Find("frame/list/number3")

	setActive(slot0.numberTF3, false)

	slot0.numberTF4 = slot0._tf:Find("frame/list/number4")

	setActive(slot0.numberTF4, false)
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1, slot2)
	slot0.bossProxy = slot1
	slot0.bossId = slot2

	slot0:Show()
	slot0:UpdateRankList()
end

slot0.UpdateRankList = function(slot0)
	local slot1, slot3
	slot1 = slot0.bossId
	slot3 = slot0.bossProxy:GetRank(slot1)

	if slot3 == nil then
		slot0:emit(WorldBossMediator.ON_RANK_LIST, slot1)
	else
		slot0:UpdateRanks(slot3)
	end
end

slot0.UpdateRanks = function(slot0, slot1)
	local slot3, slot6, slot7
	for slot5 = 1, 3 do
		slot6 = slot1[slot5]
		slot7 = slot0["numberTF" .. slot5]

		setActive(slot7, slot6)

		if slot6 then
			slot0:UpdateRank(slot7, slot6)
		end
	end

	slot2 = getProxy(PlayerProxy):getRawData().id
	slot3 = nil

	for slot7, slot8 in ipairs(slot1) do
		if slot8.id == slot2 then
			slot3 = slot8
			slot3.number = slot7

			break
		end
	end

	if slot3 then
		slot0:UpdateMyRank(slot0.numberTF4, slot3)
	else
		setActive(slot0.numberTF4, false)
	end
end

slot0.UpdateRank = function(slot0_1, slot1, slot2_1)
	setText(slot1:Find("Text"), slot2_1.name)
	setText(slot1:Find("damage/Text"), slot2_1.damage)
	setActive(slot1:Find("view"), slot2_1.id ~= getProxy(PlayerProxy):getRawData().id)
	onButton(slot0_1, slot1:Find("view"), function ()
		slot0_1:emit(WorldBossMediator.FETCH_RANK_FORMATION, slot2_1.id, slot0_1.bossId)
	end, SFX_PANEL)
end

slot0.UpdateMyRank = function(slot0, slot1, slot2)
	slot0:UpdateRank(slot1, slot2)
	setText(slot1:Find("number"), slot2.number)
end

slot0.isActive = function(slot0)
	return isActive(slot0._tf)
end

slot0.OnDestroy = function(slot0)
end

return slot0
