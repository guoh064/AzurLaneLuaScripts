local slot0_0
slot0_0 = class("PrayPoolSelectPoolView", import("..base.BaseSubView"))

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/prayselectpoolpage_atlas"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "PrayPoolSelectPoolView"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.OnBackPress = function(slot0)
end

slot0_0.initData = function(slot0)
	slot0.prayProxy = getProxy(PrayProxy)
	slot0.poolToggleList = {}
	slot0.selectedPoolType = nil
end

slot0_0.initUI = function(slot0_1)
	slot0_1.poolListContainer = slot0_1._tf:Find("PoolList")
	slot0_1.poolTpl = slot0_1._tf:Find("PoolTpl")
	slot0_1.preBtn = slot0_1._tf:Find("PreBtn")
	slot0_1.nextBtn = slot0_1._tf:Find("NextBtn")
	slot0_1.nextBtnCom = GetComponent(slot0_1.nextBtn, "Button")
	slot0_1.poolList = UIItemList.New(slot0_1.poolListContainer, slot0_1.poolTpl)

	slot0_1.poolList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1 + 1

			setImageSprite(slot2:Find("PoolImg"), GetSpriteFromAtlas("ui/prayselectpoolpage_atlas", "pool" .. slot3_2))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.nextBtnCom.interactable = true
					slot0_1.selectedPoolType = slot3_2

					slot0_1.prayProxy:setSelectedPoolNum(slot3_2)
				else
					slot0_1.nextBtnCom.interactable = false
					slot0_1.selectedPoolType = nil

					slot0_1.prayProxy:setSelectedPoolNum(nil)
				end
			end, SFX_PANEL)

			slot0_1.poolToggleList[slot3_2] = slot2
		end
	end)
	slot0_1.poolList:align(#pg.activity_ship_create.all)

	slot0_1.nextBtnCom.interactable = false

	onButton(slot0_1, slot0_1.preBtn, function ()
		slot0_1.prayProxy:updatePageState(PrayProxy.STATE_HOME)
		slot0_1:emit(PrayPoolConst.SWITCH_TO_HOME_PAGE, PrayProxy.STATE_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1.prayProxy:updateSelectedPool(slot0_1.selectedPoolType)
		slot0_1.prayProxy:updatePageState(PrayProxy.STAGE_SELECT_SHIP)
		slot0_1:emit(PrayPoolConst.SWITCH_TO_SELECT_SHIP_PAGE, PrayProxy.STAGE_SELECT_SHIP)
	end, SFX_PANEL)
	slot0_1:Show()
end

slot0_0.updateUI = function(slot0)
	local slot1
	slot1 = slot0.prayProxy:getSelectedPoolType()

	if slot1 then
		triggerToggle(slot0.poolToggleList[slot1], true)
	else
		return
	end
end

return slot0_0
