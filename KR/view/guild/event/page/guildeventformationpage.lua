local slot0_0
slot0_0 = class("GuildEventFormationPage", import(".GuildEventBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildEventFormationUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.tpl = slot0._tf:Find("ShipCardTpl")
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.sendBtn = slot0._tf:Find("frame/btn")
	slot1 = slot0._tf
	slot0.sendBtnGray = slot1:Find("frame/btn/gray")
	slot0.slots = {
		slot0._tf:Find("frame/ship1"),
		slot0._tf:Find("frame/ship2")
	}
	slot0.items = {}
	slot0.cdTimer = {}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()

		slot0_1.contextData.editFleet = nil
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()

		slot0_1.contextData.editFleet = nil
	end, SFX_PANEL)
end

slot0_0.OnFleetUpdated = function(slot0, slot1)
	slot0.extraData.fleet = slot1

	slot0:UpdateSlots()
end

slot0_0.OnFleetFormationDone = function(slot0)
	for slot4, slot5 in ipairs(slot0.slots) do
		slot0:RefreshCdTimer(slot4)
	end

	slot0:UpdateSendBtn()
end

slot0_0.OnShow = function(slot0)
	if not getProxy(GuildProxy).isFetchAssaultFleet then
		slot0:emit(GuildEventMediator.ON_GET_FORMATION)
	else
		slot0:UpdateSlots()
	end

	slot0:UpdateSendBtn()
end

slot0_0.UpdateSendBtn = function(slot0_1)
	local slot1
	slot1 = not slot0_1.contextData.editFleet or slot0_1.contextData.editFleet and not slot0_1.extraData.fleet:AnyShipChanged(slot0_1.contextData.editFleet)

	setActive(slot0_1.sendBtnGray, slot1)

	if slot1 then
		removeOnButton(slot0_1.sendBtn)

		return
	end

	onButton(slot0_1, slot0_1.sendBtn, function ()
		if slot0_1.existBossBattle then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_formation_erro_in_boss_battle"))

			return
		end

		slot0_1:emit(GuildEventMediator.UPDATE_FORMATION)
	end, SFX_PANEL)
end

slot0_0.UpdateSlots = function(slot0)
	local slot3, slot4, slot5
	slot0.fleet = slot0.contextData.editFleet or slot0.extraData.fleet
	slot1 = slot0.fleet
	slot2 = slot0.guild
	slot4 = slot2
	slot3 = slot2.GetActiveEvent(slot4)

	if slot3 then
		slot5 = slot3
		slot4 = slot3.GetBossMission(slot5)
	end

	slot0.existBossBattle = slot4 and slot4:IsActive()

	for slot8, slot9 in ipairs(slot0.slots) do
		slot0:UpdateSlot(slot8, slot9, slot0.fleet:GetShipByPos(slot8))
		slot0:RefreshCdTimer(slot8)
	end
end

slot0_0.ShipIsBattle = function(slot0, slot1)
	return slot0.existBossBattle
end

slot0_0.UpdateSlot = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7
	slot4 = slot0_1.guild
	slot5 = slot2:Find("ship")
	slot6 = slot2:Find("tag/tag")

	if slot3_1 then
		if not slot5 then
			slot5 = cloneTplTo(slot0_1.tpl, slot2)

			setActive(slot5, true)
			slot5:SetAsFirstSibling()
		end

		slot7 = slot0_1.items[slot1_1]
		slot7 = slot7 or DockyardShipItem.New(slot5)

		slot7:update(GuildAssaultShip.ConverteFromShip(slot3_1))

		slot7.go.name = "ship"

		setActive(slot6, slot0_1:ShipIsBattle(slot3_1))
	elseif slot5 then
		setActive(slot5, false)
		setActive(slot6, false)
	else
		setActive(slot6, false)
	end

	onButton(slot0_1, slot3_1 and slot5 or slot2, function ()
		if not getProxy(GuildProxy):CanFormationPos(slot1_1) then
			return
		end

		if slot0_1.existBossBattle then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_formation_erro_in_boss_battle"))

			return
		end

		slot0_1:emit(GuildEventMediator.ON_SELECT_SHIP, slot1_1, slot3_1, slot0_1.fleet)
	end, SFX_PANEL)
end

slot0_0.RefreshCdTimer = function(slot0, slot1_1)
	local slot6, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot0.slots[slot1_1]
	slot3_1 = slot2_1:Find("tag/timer")
	slot4_1 = slot3_1:Find("Text"):GetComponent(typeof(Text))
	slot5_1 = slot2_1:Find("tag/tag")
	slot6 = not getProxy(GuildProxy):CanFormationPos(slot1_1)

	setActive(slot3_1, false)
	slot0:RemoveTimer(slot1_1)

	if slot6 then
		slot0.cdTimer[slot1_1] = Timer.New(function ()
			local slot1
			slot1 = getProxy(GuildProxy):GetNextCanFormationTime(slot1_1) - pg.TimeMgr.GetInstance():GetServerTime()

			if slot1 > 0 then
				slot4_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
			else
				setActive(slot3_1, false)
				setActive(slot2_1:Find("tag"), isActive(slot5_1))
			end
		end, 1, -1)

		slot0.cdTimer[slot1_1]:Start()
		slot0.cdTimer[slot1_1].func()
		setActive(slot3_1, true)
	end

	setActive(slot2_1:Find("tag"), isActive(slot5_1) or slot6)
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.cdTimer[slot1] then
		slot0.cdTimer[slot1]:Stop()

		slot0.cdTimer[slot1] = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	for slot4, slot5 in pairs(slot0.cdTimer) do
		slot0:RemoveTimer(slot4)
	end
end

return slot0_0
