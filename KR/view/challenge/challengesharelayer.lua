slot0 = class("ChallengeShareLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ChallengeShareUI"
end

slot0.init = function(slot0)
	slot0.painting = slot0._tf:Find("main/Painting")
	slot0.shipList = slot0._tf:Find("main/ship_list")
	slot0.cardTF = slot0.shipList:Find("ship_card")
	slot0.itemList = UIItemList.New(slot0.shipList, slot0.cardTF)
	slot0.wordTF = slot0._tf:Find("main/word")
	slot0.touchBtn = slot0._tf:Find("touch_btn")

	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0.setLevel = function(slot0, slot1)
	slot0.level = slot1
end

slot0.setShipPaintList = function(slot0, slot1)
	slot0.shipPaintList = slot1
end

slot0.setFlagShipPaint = function(slot0, slot1)
	slot0.flagShipPaint = slot1
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.touchBtn, function ()
		if slot0_1.isLoading then
			return
		end

		slot0_1:closeView()
	end, SFX_PANEL)
	slot0_1.itemList:make(function (slot0, slot1_2, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			table.insert(slot0_1.funcs, function (slot0_3)
				LoadSpriteAsync("shipYardIcon/" .. slot0_1.shipPaintList[slot1_2 + 1], "", function (slot0)
					if not IsNil(slot2_2) then
						setImageSprite(slot2_2:Find("back/Image"), slot0)
					end

					slot0_3()
				end)
			end)
		end
	end)
	slot0_1:flush()
end

slot0.flush = function(slot0_1)
	slot0_1.funcs = {}

	slot0_1.itemList:align(#slot0_1.shipPaintList)
	table.insert(slot0_1.funcs, function (slot0)
		slot0_1._loader:GetPaintingPrefab({
			slot0_1.painting,
			slot0_1.flagShipPaint,
			"chuanwu"
		}, true, slot0)
	end)

	slot0_1.isLoading = true

	parallelAsync(slot0_1.funcs, function ()
		slot0_1.isLoading = false

		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeChallenge)
	end)
	setText(slot0_1.wordTF:Find("Text"), i18n("challenge_share_progress"))
	setText(slot0_1.wordTF:Find("number/Text"), slot0_1.level)
	setText(slot0_1.wordTF:Find("Text2"), i18n("challenge_share"))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
