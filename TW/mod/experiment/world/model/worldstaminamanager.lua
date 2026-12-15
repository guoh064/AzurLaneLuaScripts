local slot0_0
slot0_0 = class("WorldStaminaManager", import("...BaseEntity"))
slot0_0.Fields = {
	staminaExchangeTimes = "number",
	stamina = "number",
	staminaExtra = "number",
	transform = "userdata",
	staminaLastRecoverTime = "number",
	preSelectIndex = "number",
	updateTimer = "table",
	requestUI = "table",
	UIMain = "userdata"
}
slot0_0.EventUpdateStamina = "WorldStaminaManager.EventUpdateStamina"

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("worldStamina", AutoLoader)
end

slot0_0.Build = function(slot0_1)
	local slot1
	pg.DelegateInfo.New(slot0_1)

	slot0_1.UIMain = pg.UIMgr.GetInstance().OverlayMain
	slot1 = slot0_1:GetLoader()
	slot0_1.requestUI = slot1:GetPrefab("ui/WorldStaminaRecoverUI", "", true, function (slot0)
		local slot3
		slot0_1.transform = tf(slot0)

		setParent(slot0_1.transform, slot0_1.UIMain, false)
		setActive(slot0_1.transform, false)

		slot3 = slot0_1.transform

		onButton(slot0_1, slot3:Find("bg"), function ()
			slot0_1:Hide()
		end, SFX_CANCEL)

		slot3 = slot0_1.transform

		onButton(slot0_1, slot3:Find("window/top/btnBack"), function ()
			slot0_1:Hide()
		end, SFX_CANCEL)

		slot3 = slot0_1.transform

		onButton(slot0_1, slot3:Find("window/button_container/custom_button_2"), function ()
			slot0_1:Hide()
		end, SFX_CANCEL)
	end)
end

slot0_0.Setup = function(slot0_1, slot1)
	slot0_1.stamina = slot1[1]
	slot0_1.staminaExtra = slot1[2]
	slot0_1.staminaLastRecoverTime = slot1[3]
	slot0_1.staminaExchangeTimes = slot1[4]

	if not slot0_1.updateTimer then
		slot0_1.updateTimer = Timer.New(function ()
			slot0_1:UpdateStamina()
		end, 1, -1)

		slot0_1.updateTimer:Start()
		slot0_1.updateTimer.func()
	end
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0.updateTimer then
		slot0.updateTimer:Stop()
	end

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end

	slot0:Clear()
end

slot0_0.Reset = function(slot0)
	slot0.stamina = slot0:GetMaxStamina()
end

slot0_0.ChangeStamina = function(slot0, slot1, slot2)
	slot0.stamina = slot1
	slot0.staminaExtra = slot2

	slot0:DispatchEvent(slot0_0.EventUpdateStamina)
end

slot0_0.UpdateStamina = function(slot0, slot1)
	local slot2, slot4
	slot2 = pg.gameset.world_movepower_recovery_interval.key_value
	slot4 = math.floor((pg.TimeMgr.GetInstance():GetServerTime() - slot0.staminaLastRecoverTime) / slot2)

	if slot4 > 0 then
		slot0.staminaLastRecoverTime = slot0.staminaLastRecoverTime + slot4 * slot2

		if slot0.stamina < slot0:GetMaxStamina() then
			slot0.stamina = math.min(slot0.stamina + slot4, slot0:GetMaxStamina())

			slot0:DispatchEvent(slot0_0.EventUpdateStamina)
		end
	end
end

slot0_0.CheckUpdateShow = function(slot0)
	if slot0:IsShowing() then
		slot0:Show()
	end
end

slot0_0.Show = function(slot0_1)
	local slot2, slot4, slot5, slot7, slot8, slot13, slot1_1, slot6_1
	slot1_1 = slot0_1.transform:Find("window/world_stamina_panel")
	slot2 = pg.gameset.world_movepower_recovery_interval.key_value

	setText(slot1_1:Find("content/tip_bg/tip"), i18n("world_stamina_recover", string.format("%.2d:%.2d:%.2d", math.floor(slot2 / 3600), math.floor(slot2 % 3600 / 60), slot2 % 60)))
	setText(slot1_1:Find("content/tip_bg/stamina/value"), slot0_1:GetTotalStamina())

	slot4 = slot1_1:Find("content/item_list")
	slot5 = slot1_1:Find("item")

	setActive(slot5, false)

	slot6_1 = slot0_1.transform:Find("window/button_container/custom_button_1")

	removeAllChildren(slot4)

	slot7 = slot0_1:GetExchangeItems()

	for slot11_1, slot12_1 in ipairs(slot7) do
		slot13 = cloneTplTo(slot5, slot4)

		updateDrop(slot13:Find("IconTpl"), slot12_1.drop)
		setText(slot13:Find("IconTpl/icon_bg/count"), slot12_1.drop.count and slot12_1.drop.count or "")
		setText(slot13:Find("name/Text"), shortenString(getText(slot13:Find("IconTpl/name")), 5))
		onToggle(slot0_1, slot13, function (slot0)
			if slot0 then
				slot0_1.preSelectIndex = slot11_1

				if slot11_1 > 1 then
					setText(slot1_1:Find("content/Text"), i18n("world_stamina_text2", slot12_1.name, slot12_1.stamina))
					onButton(slot0_1, slot6_1, function ()
						local slot0, slot1, slot2
						if slot12_1.drop.count == 0 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))
						else
							slot0 = nowWorld()
							slot1 = {}
							slot2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

							if slot0:CheckResetProgress() and PlayerPrefs.GetString("world_stamina_reset_tip", "") ~= slot2 and slot0:GetResetWaitingTime() < 259200 and slot0_1:GetMaxStamina() < slot0_1:GetTotalStamina() + slot12_1.stamina then
								PlayerPrefs.SetString("world_stamina_reset_tip", slot2)
								table.insert(slot1, function (slot0)
									local slot1
									slot1 = pg.MsgboxMgr.GetInstance()

									slot1:ShowMsgBox({
										content = i18n("world_stamina_resetwarning", slot0_1:GetMaxStamina()),
										onYes = slot0
									})
								end)
							end

							seriesAsync(slot1, function ()
								pg.m02:sendNotification(GAME.WORLD_ITEM_USE, {
									count = 1,
									itemID = slot12_1.drop.id,
									args = {}
								})
							end)
						end
					end, SFX_CONFIRM)
				elseif slot11_1 == 1 then
					setText(slot1_1:Find("content/Text"), i18n("world_stamina_text", slot12_1.cost, slot12_1.stamina, slot12_1.times, slot12_1.limit))
					onButton(slot0_1, slot6_1, function ()
						local slot0, slot1, slot2
						if slot12_1.drop.count < slot12_1.cost then
							pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_oil"))
						elseif slot12_1.times == 0 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))
						else
							slot0 = nowWorld()
							slot1 = {}
							slot2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

							if slot0:CheckResetProgress() and PlayerPrefs.GetString("world_stamina_reset_tip", "") ~= slot2 and slot0:GetResetWaitingTime() < 259200 and slot0_1:GetMaxStamina() < slot0_1:GetTotalStamina() + slot12_1.stamina then
								PlayerPrefs.SetString("world_stamina_reset_tip", slot2)
								table.insert(slot1, function (slot0)
									local slot1
									slot1 = pg.MsgboxMgr.GetInstance()

									slot1:ShowMsgBox({
										content = i18n("world_stamina_resetwarning", slot0_1:GetMaxStamina()),
										onYes = slot0
									})
								end)
							end

							seriesAsync(slot1, function ()
								pg.m02:sendNotification(GAME.WORLD_STAMINA_EXCHANGE)
							end)
						end
					end, SFX_CONFIRM)
				end
			end
		end, SFX_PANEL)
	end

	if slot0_1.preSelectIndex then
		triggerToggle(slot4:GetChild(slot0_1.preSelectIndex - 1), true)
	else
		slot8 = 1

		for slot12 = 2, #slot7 do
			if slot7[slot12].drop.count > 0 then
				slot8 = slot12

				break
			end
		end

		triggerToggle(slot4:GetChild(slot8 - 1), true)
	end

	setActive(slot0_1.transform, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.transform)
end

slot0_0.Hide = function(slot0)
	slot0.preSelectIndex = nil

	setActive(slot0.transform, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.transform, slot0.UIMain)
end

slot0_0.IsShowing = function(slot0)
	if IsNil(slot0.transform) then
		return false
	end

	return isActive(slot0.transform)
end

slot0_0.GetStamina = function(slot0)
	return slot0.stamina
end

slot0_0.GetMaxStamina = function(slot0)
	return pg.gameset.world_movepower_maxvalue.key_value
end

slot0_0.GetExtraStamina = function(slot0)
	return slot0.staminaExtra
end

slot0_0.GetTotalStamina = function(slot0)
	return slot0:GetStamina() + slot0:GetExtraStamina()
end

slot0_0.GetStepStaminaCost = function(slot0)
	return pg.gameset.world_cell_cost_movepower.key_value
end

slot0_0.GetMaxMoveStep = function(slot0)
	return math.floor(slot0:GetTotalStamina() / slot0:GetStepStaminaCost())
end

slot0_0.ConsumeStamina = function(slot0, slot1)
	slot0.staminaExtra = slot0.staminaExtra - slot1

	if slot0.staminaExtra < 0 then
		slot0.stamina = slot0.stamina + slot0.staminaExtra
		slot0.staminaExtra = 0
	end

	assert(slot0.stamina >= 0, "out of stamina.")
	slot0:DispatchEvent(slot0_0.EventUpdateStamina)
end

slot0_0.PlusStamina = function(slot0, slot1)
	slot0.stamina = slot0.stamina + slot0.staminaExtra + slot1
	slot0.staminaExtra = math.max(slot0.stamina - slot0:GetMaxStamina(), 0)
	slot0.stamina = math.min(slot0.stamina, slot0:GetMaxStamina())

	slot0:DispatchEvent(slot0_0.EventUpdateStamina)
end

slot0_0.GetExchangeData = function(slot0)
	slot1 = pg.gameset.world_supply_value.description
	slot2 = pg.gameset.world_supply_price.description

	return slot1[math.min(#slot1, slot0.staminaExchangeTimes + 1)][1], slot2[math.min(#slot2, slot0.staminaExchangeTimes + 1)][3], #slot2 - slot0.staminaExchangeTimes, #slot2
end

slot0_0.GetExchangeItems = function(slot0)
	local slot6, slot10
	slot1 = nowWorld():GetInventoryProxy()
	slot2, slot3, slot4, slot5 = slot0:GetExchangeData()
	slot6 = {}
	slot10 = getProxy(PlayerProxy)
	slot11 = slot10
	slot10 = slot10.getRawData(slot11).oil
	slot6[1] = {
		drop = Drop.New({
			id = PlayerConst.ResOil,
			type = DROP_TYPE_RESOURCE,
			count = slot10
		}),
		cost = slot3,
		stamina = slot2,
		times = slot4,
		limit = slot5
	}

	for slot10, slot11 in ipairs(pg.gameset.world_supply_itemlist.description) do
		slot12 = Drop.New({
			type = DROP_TYPE_WORLD_ITEM,
			id = slot11,
			count = slot1:GetItemCount(slot11)
		})

		table.insert(slot6, {
			cost = 1,
			drop = slot12,
			name = slot12:getConfig("name"),
			stamina = slot12:getSubClass():getItemStaminaRecover()
		})
	end

	return slot6
end

slot0_0.ExchangeStamina = function(slot0, slot1, slot2)
	slot0.stamina = slot0.stamina + slot1

	if slot2 then
		slot0.staminaExchangeTimes = slot0.staminaExchangeTimes + 1
	end

	slot0:DispatchEvent(slot0_0.EventUpdateStamina)
	slot0:CheckUpdateShow()
end

slot0_0.GetDisplayStanima = function(slot0)
	return slot0:GetTotalStamina()
end

return slot0_0
