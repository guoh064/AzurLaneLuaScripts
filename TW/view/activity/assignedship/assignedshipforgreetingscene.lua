local slot0_0, slot1_0
slot0_0 = class("AssignedShipForGreetingScene", import(".BaseAssignedShipScene"))
slot1_0 = {
	select_panel_7 = {
		Vector2(80, -110),
		Vector2(80, -330),
		Vector2(80, -550),
		Vector2(80, -770),
		Vector2(240, -160),
		Vector2(240, -380),
		Vector2(240, -600)
	}
}

slot0_0.getUIName = function(slot0)
	return "AssignedShipUI6"
end

slot0_0.init = function(slot0)
	slot1 = slot0._tf:Find("layer")
	slot0.backBtn = slot1:Find("top/back")
	slot0.confirmBtn = slot1:Find("confirm")
	slot0.print = slot1:Find("print")
	slot0.rtName = slot1:Find("name")
	slot0.rtTitle = slot1:Find("top/title")
	slot0.selectTarget = nil
	slot0.count = 1
	slot0.spList = {}
	slot0.afterAnima = {}
end

slot0_0.didEnter = function(slot0_1)
	local slot2_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n(slot0_1.strTip, pg.ship_data_statistics[slot0_1.selectedShipNumber].name),
			onYes = function ()
				slot0_1:emit(AssignedShipMediator.ON_USE_ITEM, slot0_1.itemVO.id, slot0_1.count, {
					slot0_1.idList[slot0_1.selectTarget]
				})
			end
		})
	end, SFX_PANEL)
	setActive(slot0_1.rtTitle, slot0_1.title)

	if slot0_1.title then
		GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/" .. slot0_1.title, "", slot0_1.rtTitle, true)
	end

	slot2_1 = "select_panel_" .. #slot0_1.shipIdList

	setActive(slot0_1._tf:Find("layer/" .. slot2_1), true)

	slot0_1.selectPanel = slot0_1._tf:Find("layer/" .. slot2_1 .. "/layout")
	slot0_1.itemList = UIItemList.New(slot0_1.selectPanel, slot0_1.selectPanel:Find("item"))

	slot0_1.itemList:make(function (slot0, slot1_2, slot2_2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot1_0[slot2_1] then
			setAnchoredPosition(slot2_2, slot1_0[slot2_1][slot1_2])
		end

		slot3 = slot0_1.shipIdList[slot1_2]

		if slot0 == UIItemList.EventUpdate then
			GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/i_" .. slot3, "", slot2_2:Find("unselected/icon"))
			GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/i_" .. slot3, "", slot2_2:Find("selected/icon"))

			if slot1_2 == 5 then
				slot2_2:Find("unselected/icon"):GetComponent("Image"):SetNativeSize()

				slot2_2:Find("unselected/icon"):GetComponent("Image").rectTransform.sizeDelta = Vector2(96, 228)
				slot2_2:Find("unselected/icon"):GetComponent("Image").rectTransform.anchoredPosition = Vector2(0, -20)
			end

			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 and slot0_1.selectTarget ~= slot1_2 then
					if slot1_2 == 5 then
						slot2_2:Find("unselected/icon"):GetComponent("Image"):SetNativeSize()

						slot2_2:Find("unselected/icon"):GetComponent("Image").rectTransform.sizeDelta = Vector2(96, 228)
						slot2_2:Find("unselected/icon"):GetComponent("Image").rectTransform.anchoredPosition = Vector2(0, -20)
					end

					LeanTween.cancel(slot0_1.print)

					if slot0_1.rtName then
						LeanTween.cancel(slot0_1.rtName)
					end

					slot0_1:setSelectTarget(slot1_2)
				end
			end, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot0_1.idList)
	triggerToggle(slot0_1.selectPanel:GetChild(0), true)
end

return slot0_0
