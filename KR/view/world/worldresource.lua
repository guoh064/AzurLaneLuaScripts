local slot0_0
slot0_0 = class("WorldResource", import("..base.BaseUI"))
slot0_0.Listeners = {
	onUpdateInventory = "OnUpdateInventory",
	onUpdateActivate = "OnUpdateActivate",
	onUpdateStamina = "OnUpdateStamina",
	onBossProgressUpdate = "OnBossProgressUpdate"
}

slot0_0.Ctor = function(slot0_1)
	local slot1
	slot0_0.super.Ctor(slot0_1)

	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("WorldResPanel", false, function (slot0)
		slot0.transform:SetParent(pg.UIMgr.GetInstance().UIMain.transform, false)
		slot0_1:onUILoaded(slot0)
	end)
end

slot0_0.init = function(slot0_1)
	local slot1_1
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot1_1 = nowWorld()
	slot0_1.stamina = slot0_1._tf:Find("res/stamina")

	onButton(slot0_1, slot0_1.stamina, function ()
		slot1_1.staminaMgr:Show()
	end, SFX_PANEL)

	slot0_1.oil = slot0_1._tf:Find("res/oil")

	onButton(slot0_1, slot0_1.oil, function ()
		local slot1, slot2, slot4, slot0_2
		slot0_2 = ShoppingStreet.getRiseShopId(ShopArgs.BuyOil, slot0_1.player.buyOilCount)

		if not slot0_2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_today_buy_limit"))

			return
		end

		slot1 = ShopConst.GetShopConfig(slot0_2)
		slot2 = slot1.num

		if slot1.num == -1 and slot1.genre == ShopArgs.BuyOil then
			slot2 = ShopArgs.getOilByLevel(slot0_1.player.level)
		end

		if slot0_1.player.buyOilCount < pg.gameset.buy_oil_limit.key_value then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				content = i18n("oil_buy_tip", slot1.resource_num, slot2, slot0_1.player.buyOilCount),
				drop = {
					id = 2,
					type = DROP_TYPE_RESOURCE,
					count = slot2
				},
				onYes = function ()
					pg.m02:sendNotification(GAME.SHOPPING, {
						isQuickShopping = true,
						count = 1,
						id = slot0_2
					})
				end
			})
		else
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("help_oil_buy_limit"),
				custom = {
					{
						text = "text_iknow",
						sound = SFX_CANCEL
					}
				}
			})
		end
	end, SFX_PANEL)

	slot0_1.Whuobi = slot0_1._tf:Find("res/Whuobi")

	onButton(slot0_1, slot0_1.Whuobi, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = Drop.New({
				type = DROP_TYPE_WORLD_ITEM,
				id = WorldItem.MoneyId
			})
		})
	end, SFX_PANEL)

	slot0_1.bossProgress = slot0_1._tf:Find("res/boss_progress")

	onButton(slot0_1, slot0_1.bossProgress, function ()
		local slot0, slot2, slot1_2
		slot0 = WorldBossConst.GetCurrBossItemInfo()
		slot1_2 = WorldBossConst.CanUnlockCurrBoss()
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			name = slot0.name,
			content = slot0.display,
			iconPath = slot0.icon,
			frame = slot0.rarity,
			yesText = i18n("common_go_to_analyze"),
			yesGray = not slot1_2,
			onYes = function ()
				if slot1_2 and slot1_1:GetBossProxy():IsOpen() then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLDBOSS)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_progress_no_enough"))
					pg.MsgboxMgr.GetInstance():hide()
				end
			end
		})
	end, SFX_PANEL)

	if slot1_1:GetActiveMap() then
		slot0_1:setStaminaMgr(slot1_1.staminaMgr)
	else
		slot0_1.atlas = slot1_1:GetAtlas()

		slot0_1.atlas:AddListener(WorldAtlas.EventUpdateActiveMap, slot0_1.onUpdateActivate)
		setActive(slot0_1.stamina, false)
	end

	slot0_1:setWorldInventory(slot1_1:GetInventoryProxy())
	slot0_1:SetWorldBossRes(slot1_1:GetBossProxy())
end

slot0_0.setParent = function(slot0, slot1, slot2)
	setParent(slot0._go, slot1, slot2)
end

slot0_0.setPlayer = function(slot0, slot1)
	assert(isa(slot1, Player), "should be an instance of Player")

	slot0.player = slot1

	setText(slot0.oil:Find("max_value"), "MAX:" .. pg.user_level[slot1.level].max_oil)
	setText(slot0.oil:Find("value"), slot1.oil)
end

slot0_0.OnUpdateActivate = function(slot0)
	slot0:setStaminaMgr(nowWorld().staminaMgr)
	slot0.atlas:RemoveListener(WorldAtlas.EventUpdateActiveMap, slot0.onUpdateActivate)
end

slot0_0.setStaminaMgr = function(slot0, slot1)
	slot0.staminaMgr = slot1

	setText(slot0.stamina:Find("max_value"), "MAX:" .. slot1:GetMaxStamina())
	slot0.staminaMgr:AddListener(WorldStaminaManager.EventUpdateStamina, slot0.onUpdateStamina)
	slot0:OnUpdateStamina()
	setActive(slot0.stamina, true)
end

slot0_0.setWorldInventory = function(slot0, slot1)
	slot0.inventoryProxy = slot1

	slot0.inventoryProxy:AddListener(WorldInventoryProxy.EventUpdateItem, slot0.onUpdateInventory)
	slot0:OnUpdateInventory()
end

slot0_0.OnUpdateStamina = function(slot0)
	setText(slot0.stamina:Find("value"), slot0.staminaMgr:GetDisplayStanima())
end

slot0_0.OnUpdateInventory = function(slot0, slot1, slot2, slot3)
	if not slot1 or slot1 == WorldInventoryProxy.EventUpdateItem and slot3.id == WorldItem.MoneyId then
		setText(slot0.Whuobi:Find("value"), slot0.inventoryProxy:GetItemCount(WorldItem.MoneyId))
	end
end

slot0_0.SetWorldBossRes = function(slot0, slot1)
	slot0.worldBossProxy = slot1

	slot0.worldBossProxy:AddListener(WorldBossProxy.EventUnlockProgressUpdated, slot0.onBossProgressUpdate)
	slot0:OnBossProgressUpdate()
end

slot0_0.OnBossProgressUpdate = function(slot0)
	local slot9
	slot1 = WorldBossConst.GetCurrBossItemProgress()
	slot2, slot3, slot4 = WorldBossConst.GetCurrBossItemCapacity()
	slot5, slot6 = WorldBossConst.GetCurrBossConsume()
	slot7 = slot0.bossProgress:Find("value")
	slot8 = slot0.bossProgress:Find("max_value")
	slot9 = slot4 <= slot3 and COLOR_GREY
	slot9 = slot9 or COLOR_WHITE

	setText(slot7, "<color=" .. slot9 .. ">" .. slot1 .. "/" .. slot6 .. "</color>")
	setText(slot8, "<color=" .. slot9 .. ">DAILY:" .. slot3 .. "/" .. slot4 .. "</color>")
	setActive(slot0.bossProgress, nowWorld():IsSystemOpen(WorldConst.SystemWorldBoss))
end

slot0_0.willExit = function(slot0)
	if slot0.staminaMgr then
		slot0.staminaMgr:RemoveListener(WorldStaminaManager.EventUpdateStamina, slot0.onUpdateStamina)
	else
		slot0.atlas:RemoveListener(WorldAtlas.EventUpdateActiveMap, slot0.onUpdateActivate)
	end

	slot0.inventoryProxy:RemoveListener(WorldInventoryProxy.EventUpdateItem, slot0.onUpdateInventory)
	slot0.worldBossProxy:RemoveListener(WorldBossProxy.EventUnlockProgressUpdated, slot0.onBossProgressUpdate)
	PoolMgr.GetInstance():ReturnUI("WorldResPanel", slot0._go)
end

return slot0_0
