local slot0_0
slot0_0 = class("NewYear23SkinShowPage", import("...base.BaseActivityPage"))

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.goBtn = slot0_1._tf:Find("BtnGO")
	slot0_1.skinShopBtn = slot0_1._tf:Find("BtnShop")

	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.NEWYEAR_BACKHILL_2023)
	end, SFX_PANEL)

	slot0_1.rtBg = slot0_1._tf:Find("AD")
	slot0_1.rtFront = slot0_1.rtBg:Find("front")
end

slot0_0.OnDataSetting = function(slot0)
	slot1 = pg.TimeMgr.GetInstance()
	slot0.showList = {}
	slot5 = "config_client"

	for slot5, slot6 in ipairs(slot0.activity:getConfig(slot5).display_link) do
		if slot6[2] == 0 or slot1:inTime(ShopConst.GetShopConfig(slot6[2]).time) then
			table.insert(slot0.showList, math.random(#slot0.showList + 1), slot6[1])
		end
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1:ActionInvoke("ShowOrHide", false)

	slot0_1.index = 1

	GetSpriteFromAtlasAsync("clutter/newyear23skinshowpage_" .. slot0_1.showList[slot0_1.index], "", function (slot0)
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		setImageSprite(slot0_1.rtBg, slot0)
		setImageAlpha(slot0_1.rtFront, 0)
		slot0_1:ActionInvoke("ShowOrHide", true)
		slot0_1:DelayCall()
	end)
end

slot0_0.DelayCall = function(slot0_1)
	local slot1
	slot1 = {}

	table.insert(slot1, function (slot0)
		slot0_1.uniqueId = LeanTween.delayedCall(3, System.Action(slot0)).uniqueId
	end)
	table.insert(slot1, function (slot0_2)
		slot0_1.index = slot0_1.index % #slot0_1.showList + 1

		GetSpriteFromAtlasAsync("clutter/newyear23skinshowpage_" .. slot0_1.showList[slot0_1.index], "", function (slot0)
			if slot0_1._state == slot0_0.STATES.DESTROY then
				return
			end

			slot0_1.nextSprite = slot0

			slot0_2()
		end)
	end)
	parallelAsync(slot1, function ()
		local slot1
		setImageSprite(slot0_1.rtFront, getImageSprite(slot0_1.rtBg))
		setImageAlpha(slot0_1.rtFront, 1)
		setImageSprite(slot0_1.rtBg, slot0_1.nextSprite)

		slot1 = LeanTween.alpha(slot0_1.rtFront, 0, 0.5)
		slot1 = slot1:setEase(LeanTweenType.easeOutSine)
		slot0_1.uniqueId = slot1:setOnComplete(System.Action(function ()
			slot0_1:DelayCall()
		end)).uniqueId
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.uniqueId then
		LeanTween.cancel(slot0.uniqueId)
	end
end

return slot0_0
