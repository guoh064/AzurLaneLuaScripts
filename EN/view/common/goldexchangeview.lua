local slot0_0
slot0_0 = class("GoldExchangeView")
slot0_0.itemid1 = 12
slot0_0.itemid2 = 24
slot0_0.const = 5
slot0_0.goldNum = {
	[1.0] = 3000,
	[2.0] = 15000
}
slot0_0.gemNum = {
	[1.0] = 100,
	[2.0] = 450
}

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0_1)
	local slot1
	pg.DelegateInfo.New(slot0_1)

	slot1 = slot0_1:GetLoader()
	slot0_1.requestUI = slot1:GetPrefab("ui/GoldExchangeWindow", "", false, function (slot0)
		slot0.transform:SetParent(pg.UIMgr.GetInstance().UIMain.transform, false)

		slot0_1._go = slot0
		slot0_1._tf = slot0.transform

		slot0_1:init()
	end)
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:overLayMyself(true)
	slot0:updateView()
end

slot0_0.exit = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:overLayMyself(false)

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end

	pg.goldExchangeMgr = nil
end

slot0_0.initData = function(slot0)
	slot0.selectedIndex = 1
	slot0.selectedNum = 1
	slot0.selectedMax = 10
	slot0.player = getProxy(PlayerProxy):getData()
end

slot0_0.initUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.btnBack = slot0._tf:Find("Window/top/btnBack")
	slot0.contentTF = slot0._tf:Find("Window/Content")
	slot0.goldTF = {
		{}
	}
	slot0.goldTF_1 = slot0.contentTF:Find("Gold1")
	slot0.goldTF[1].itemTF = slot0.goldTF_1
	slot0.goldTF[1].countTF = slot0.goldTF_1:Find("item/icon_bg/count")
	slot0.goldTF[1].priceTF = slot0.goldTF_1:Find("item/consume/contain/price")
	slot0.goldTF[1].selectedTF = slot0.goldTF_1:Find("item/selected")
	slot0.goldTF[1].selectedNumTF = slot0.goldTF[1].selectedTF:Find("reduce/Text")

	setText(slot0.goldTF[1].countTF, slot0_0.goldNum[1])
	setText(slot0.goldTF[1].priceTF, slot0_0.gemNum[1])

	slot0.goldTF[2] = {}
	slot0.goldTF_2 = slot0.contentTF:Find("Gold2")
	slot0.goldTF[2].itemTF = slot0.goldTF_2
	slot0.goldTF[2].countTF = slot0.goldTF_2:Find("item/icon_bg/count")
	slot0.goldTF[2].priceTF = slot0.goldTF_2:Find("item/consume/contain/price")
	slot0.goldTF[2].selectedTF = slot0.goldTF_2:Find("item/selected")
	slot0.goldTF[2].selectedNumTF = slot0.goldTF[2].selectedTF:Find("reduce/Text")

	setText(slot0.goldTF[2].countTF, slot0_0.goldNum[2])
	setText(slot0.goldTF[2].priceTF, slot0_0.gemNum[2])

	slot0.gemCountText = slot0.contentTF:Find("Tip/DiamondCount")
	slot0.goldCountText = slot0.contentTF:Find("Tip/GoldCount")
	slot0.shopBtn = slot0._tf:Find("Window/button_container/ShopBtn")
	slot0.confirmBtn = slot0._tf:Find("Window/button_container/ConfirmBtn")
end

slot0_0.addListener = function(slot0_1)
	local slot4_1
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:exit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:exit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		if getProxy(ContextProxy):getContextByMediator(NewShopMainMediator) then
			slot0_1:exit()
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_ITEM
			})
		end
	end, SFX_PANEL)

	slot4_1 = function()
		local slot0
		slot0 = nil

		if slot0_1.selectedIndex == 1 then
			slot0 = slot0_0.itemid1
		elseif slot0_1.selectedIndex == 2 then
			slot0 = slot0_0.itemid2
		end

		pg.m02:sendNotification(GAME.SHOPPING, {
			isQuickShopping = true,
			id = slot0,
			count = slot0_1.selectedNum
		})
		slot0_1:exit()
	end

	onButton(slot0_1, slot0_1.confirmBtn, slot4_1, SFX_PANEL)

	for slot4_1 = 1, 2 do
		onButton(slot0_1, slot0_1.goldTF[slot4_1].itemTF, function ()
			if slot0_1.selectedIndex == slot4_1 then
				slot0_1.selectedNum = math.min(slot0_1.selectedNum + 1, slot0_1.selectedMax)
			else
				slot0_1.selectedIndex = slot4_1
				slot0_1.selectedNum = 1
			end

			slot0_1:updateView()
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.goldTF[slot4_1].selectedTF, function ()
			if slot0_1.selectedNum > 1 then
				slot0_1.selectedNum = slot0_1.selectedNum - 1

				slot0_1:updateView()
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateView = function(slot0)
	local slot1, slot2
	for slot4 = 1, 2 do
		setActive(slot0.goldTF[slot4].selectedTF, slot4 == slot0.selectedIndex)
		setActive(slot0.goldTF[3 - slot4].selectedTF, slot4 ~= slot0.selectedIndex)

		if slot4 == slot0.selectedIndex then
			setText(slot0.goldTF[slot4].selectedNumTF, slot0.selectedNum)
		end
	end

	slot1, slot2 = nil
	slot1 = slot0_0.gemNum[slot0.selectedIndex] * slot0.selectedNum
	slot2 = slot0_0.goldNum[slot0.selectedIndex] * slot0.selectedNum

	setText(slot0.gemCountText, slot1)

	if slot0.player:getTotalGem() < slot1 then
		setTextColor(slot0.gemCountText, Color.red)
	else
		setTextColor(slot0.gemCountText, Color.yellow)
	end

	setText(slot0.goldCountText, slot2)
end

slot0_0.overLayMyself = function(slot0, slot1)
	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end
end

return slot0_0
