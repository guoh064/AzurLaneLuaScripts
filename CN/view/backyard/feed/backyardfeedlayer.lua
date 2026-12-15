local slot0_0, slot1_0, slot2_0
slot0_0 = class("BackyardFeedLayer", import("...base.BaseUI"))
slot1_0 = {
	50001,
	50002,
	50003,
	50004,
	50005,
	50006
}

slot0_0.getUIName = function(slot0)
	return "BackyardFeedUI"
end

slot0_0.SetIsRemind = function(slot0, slot1)
	slot0.remindEndTime = slot1
end

slot0_0.OnUsageItem = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot1_0, slot1)

	if not slot2 or slot2 <= 0 then
		return
	end

	slot0.cards[slot2]:UpdateCnt(getProxy(BagProxy):getItemCountById(slot1))
end

slot0_0.OnDormUpdated = function(slot0)
	slot0:UpdateDorm()
end

slot0_0.OnShopDone = function(slot0)
	slot0:UpdateCards()
	slot0:UpdateDorm()
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.chatTxt = slot0._tf:Find("chat/Text"):GetComponent(typeof(Text))
	slot0.chatTxt1 = slot0._tf:Find("chat/Text1"):GetComponent(typeof(Text))
	slot0.chatTime = slot0._tf:Find("chat/Text/time"):GetComponent(typeof(Text))
	slot0.chatTxt2 = slot0._tf:Find("chat/Text2"):GetComponent(typeof(Text))
	slot0.capacityBar = slot0._tf:Find("frame/progress"):GetComponent(typeof(Slider))
	slot0.capacityBarEffect = slot0._tf:Find("frame/progress_effect"):GetComponent(typeof(Slider))
	slot0.capacityTxt = slot0._tf:Find("frame/Text"):GetComponent(typeof(Text))
	slot0.extendBtn = slot0._tf:Find("frame/extend_btn")
	slot0.additionTxt = slot0._tf:Find("frame/addition"):GetComponent(typeof(Text))
	slot0.paint = slot0._tf:Find("lenggui")
	slot0.cardTpl = slot0._tf:Find("frame/foodtpl")
	slot0.purchasePage = BackyardFeedPurchasePage.New(slot0._tf, slot0.event)
	slot0.extendPage = BackyardFeedExtendPage.New(slot0._tf, slot0.event)
	slot0.closeBtn = slot0._tf:Find("close")
	Input.multiTouchEnabled = false

	setText(slot0._tf:Find("frame/extend_btn/Text"), i18n("enter_extend_food_label"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.extendBtn, function ()
		local slot0, slot1
		slot0 = getProxy(DormProxy):getRawData()
		slot1 = ShoppingStreet.getRiseShopId(ShopArgs.BackyardFoodExtend, slot0.food_extend_count)

		if not slot1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_buy_max_count"))

			return
		end

		slot0_1.extendPage:ExecuteAction("Show", slot1, slot0:GetCapcity())
	end, SFX_PANEL)
	GetOrAddComponent(slot0_1.paint, "SpineAnimUI"):SetAction("animation", 0)
	slot0_1:UpdateDorm()
	slot0_1:InitFoods()
end

slot0_0.UpdateDorm = function(slot0)
	local slot1
	slot1 = getProxy(DormProxy):getRawData()

	slot0:InitCharChat(slot1)

	if not slot0.playing then
		slot0:InitCapcity(slot1)
	end
end

slot0_0.InitCharChat = function(slot0, slot1)
	slot0:RemoveTimer()
	slot0:ClearTxts()

	slot0.chatTxt2.text = ""

	if slot1:GetFloorShipCnt(DormShip.FLOOR_1) <= 0 then
		slot0.chatTxt2.text = i18n("backyard_backyardGranaryLayer_noShip")
	elseif slot1.food <= 0 then
		slot0.chatTxt2.text = i18n("backyard_backyardGranaryLayer_word")
	else
		slot0:AddChatTimer(slot1)
	end
end

slot0_0.ClearTxts = function(slot0)
	slot0.chatTxt.text = ""
	slot0.chatTxt1.text = ""
	slot0.chatTime.text = ""
end

slot0_0.AddChatTimer = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:getFoodLeftTime()
	slot0_1.chatTxt.text = i18n("backyard_backyardGranaryLayer_foodTimeNotice_top")
	slot0_1.chatTxt1.text = i18n("backyard_backyardGranaryLayer_foodTimeNotice_bottom")

	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= 0 then
			slot0_1:RemoveTimer()

			slot0_1.chatTxt2.text = i18n("backyard_backyardGranaryLayer_word")

			slot0_1:ClearTxts()
		else
			slot0_1.chatTime.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.InitCapcity = function(slot0, slot1)
	slot0:UpdateCapacity(slot1.food, slot1:GetCapcity())
end

slot0_0.UpdateCapacity = function(slot0, slot1, slot2)
	slot3 = slot1 / slot2
	slot0.capacityBar.value = slot3
	slot0.capacityBarEffect.value = slot3

	slot0:UpdateCapacityTxt(slot1, slot2)
end

slot0_0.UpdateCapacityTxt = function(slot0, slot1, slot2)
	slot0.capacityTxt.text = "<color=#eb9e30>" .. slot1 .. "</color><color=#606064>/" .. slot2 .. "</color>"
end

slot0_0.UpdateCapacityWithAnim = function(slot0_1, slot1, slot2)
	local slot3, slot4
	if LeanTween.isTweening(slot0_1.capacityBarEffect.gameObject) then
		LeanTween.cancel(slot0_1.capacityBarEffect.gameObject)
	end

	if LeanTween.isTweening(slot0_1.capacityBar.gameObject) then
		LeanTween.cancel(slot0_1.capacityBar.gameObject)
	end

	slot0_1.playing = true
	slot3 = slot0_1.capacityBarEffect.value
	slot4 = slot1 / slot2

	slot0_1:UpdateCapacityTxt(slot1, slot2)
	LeanTween.value(slot0_1.capacityBarEffect.gameObject, slot3, slot4, 0.396):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.capacityBarEffect.value = slot0
	end)):setEase(LeanTweenType.easeOutQuint)
	LeanTween.value(slot0_1.capacityBar.gameObject, slot3, slot4, 0.396):setEase(LeanTweenType.easeInOutQuart):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.capacityBar.value = slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1:UpdateDorm()

		slot0_1.playing = false
	end)):setDelay(0.069)
end

slot2_0 = function(slot0_1, slot1_1)
	onButton(slot0_1, slot1_1.mask, function ()
		slot0_1.purchasePage:ExecuteAction("Show", slot1_1.foodId)
	end, SFX_PANEL)
	onButton(slot0_1, slot1_1.addTF, function ()
		slot0_1.purchasePage:ExecuteAction("Show", slot1_1.foodId)
	end, SFX_PANEL)
	pressPersistTrigger(slot1_1.icon, 0.5, function (slot0)
		slot0_1:SimulateAddFood(slot1_1.foodId, slot0)
	end, function ()
		slot0_1:TriggerAddFood(slot1_1.foodId, slot0_1.simulateUsageCnt)

		slot0_1.simulateFood = nil
		slot0_1.simulateCapacity = nil
		slot0_1.simulateAddition = nil
		slot0_1.simulateItemCnt = nil
		slot0_1.simulateUsageCnt = nil
		slot0_1.isSimulation = nil
	end, true, true, 0.15, SFX_PANEL)
end

slot0_0.InitFoods = function(slot0_1)
	local slot1, slot2
	slot0_1.cards = {}
	slot1 = FoodCard.New(slot0_1.cardTpl)

	table.insert(slot0_1.cards, slot1)
	slot2_0(slot0_1, slot1)

	slot2 = {}

	for slot6_1 = 1, #slot1_0 - 1 do
		table.insert(slot2, function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot1 = FoodCard.New(cloneTplTo(slot0_1.cardTpl, slot0_1.cardTpl.parent))

			slot1:UpdatePositin(slot6_1)
			slot2_0(slot0_1, slot1)
			table.insert(slot0_1.cards, slot1)
			onNextTick(slot0)
		end)
	end

	seriesAsync(slot2, function ()
		if slot0_1.exited then
			return
		end

		slot0_1:UpdateCards()
	end)
end

slot0_0.UpdateCards = function(slot0)
	local slot5
	for slot4 = 1, #slot1_0 do
		slot5 = slot1_0[slot4]

		slot0.cards[slot4]:Update(slot5, getProxy(BagProxy):getItemCountById(slot5))
	end
end

slot0_0.SimulateAddFood = function(slot0, slot1, slot2)
	local slot3
	if not slot0.isSimulation then
		slot3 = getProxy(DormProxy):getRawData()
		slot0.simulateFood = slot3.food
		slot0.simulateCapacity = slot3:GetCapcity()
		slot0.simulateAddition = Item.getConfigData(slot1).usage_arg[1]
		slot0.simulateItemCnt = getProxy(BagProxy):getItemCountById(slot1)
		slot0.simulateUsageCnt = 0
		slot0.isSimulation = true
	end

	if slot0.simulateCapacity <= slot0.simulateFood then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_full"))
		slot2()

		return
	elseif slot0.simulateItemCnt == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardGranaryLayer_foodCountLimit"))
		slot2()

		return
	elseif slot0.simulateCapacity < slot0.simulateFood + slot0.simulateAddition and slot0.remindEndTime < pg.TimeMgr.GetInstance():GetServerTime() then
		slot0:ShowCapcityTip(slot1, slot0.simulateFood, slot0.simulateCapacity, slot0.simulateAddition)
		slot2()

		return
	end

	slot0.simulateItemCnt = slot0.simulateItemCnt - 1
	slot0.simulateUsageCnt = slot0.simulateUsageCnt + 1
	slot0.simulateFood = slot0.simulateFood + slot0.simulateAddition

	slot0:UpdateCapacityWithAnim(slot0.simulateFood, slot0.simulateCapacity)
	slot0.cards[table.indexof(slot1_0, slot1)]:UpdateCnt(slot0.simulateItemCnt)
	slot0:DoAddFoodAnimation(slot0.simulateAddition)
end

slot0_0.DoAddFoodAnimation = function(slot0_1, slot1)
	local slot2
	slot0_1.additionTxt.text = "+" .. slot1

	if LeanTween.isTweening(go(slot0_1.additionTxt)) then
		LeanTween.cancel(go(slot0_1.additionTxt))
	end

	slot2 = LeanTween.moveLocalY(go(slot0_1.additionTxt), 220, 0.5)
	slot2 = slot2:setFrom(160)

	slot2:setOnComplete(System.Action(function ()
		slot0_1.additionTxt.text = ""
	end))
end

slot0_0.ShowCapcityTip = function(slot0_1, slot1_1, slot2, slot3, slot4)
	local slot5_1
	slot5_1 = pg.MsgboxMgr.GetInstance()

	slot5_1:ShowMsgBox({
		showStopRemind = true,
		type = MSGBOX_TYPE_SINGLE_ITEM,
		content = i18n("backyard_food_remind", Item.getConfigData(slot1_1).name),
		name = i18n("backyard_food_count", slot2 .. "/" .. slot3),
		drop = {
			type = DROP_TYPE_ITEM,
			id = slot1_1,
			count = i18n("common_food") .. ":" .. slot4
		},
		onYes = function ()
			slot0_1:emit(BackyardFeedMediator.USE_FOOD, slot1_1, 1, slot5_1.stopRemindToggle.isOn)
		end
	})
end

slot0_0.TriggerAddFood = function(slot0, slot1, slot2)
	if not slot2 or slot2 <= 0 then
		return
	end

	slot0:emit(BackyardFeedMediator.USE_FOOD, slot1, slot2)
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.willExit = function(slot0)
	if LeanTween.isTweening(slot0.capacityBarEffect.gameObject) then
		LeanTween.cancel(slot0.capacityBarEffect.gameObject)
	end

	if LeanTween.isTweening(slot0.capacityBar.gameObject) then
		LeanTween.cancel(slot0.capacityBar.gameObject)
	end

	slot0:RemoveTimer()

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	if LeanTween.isTweening(go(slot0.additionTxt)) then
		LeanTween.cancel(go(slot0.additionTxt))
	end

	if slot0.purchasePage then
		slot0.purchasePage:Destroy()

		slot0.purchasePage = nil
	end

	if slot0.extendPage then
		slot0.extendPage:Destroy()

		slot0.extendPage = nil
	end

	Input.multiTouchEnabled = true
end

return slot0_0
