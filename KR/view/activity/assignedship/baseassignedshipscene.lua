local slot0_0
slot0_0 = class("BaseAssignedShipScene", import("view.base.BaseUI"))
slot0_0.TipWords = {
	shrine_year = "seven_choose_one",
	login_year = "nine_choose_one",
	login_santa = "five_choose_one",
	shrine_year_winterfestival_2025 = "seven_choose_one",
	greeting_year = "spring_invited_2021"
}

slot0_0.getUIName = function(slot0)
	assert(false)
end

slot0_0.setItemVO = function(slot0, slot1)
	slot0.itemVO = slot1
	slot0.idList = slot0.itemVO:getConfig("usage_arg")
	slot0.shipIdList = underscore.map(slot0.idList, function (slot0)
		return pg.item_usage_invitation[slot0].ship_id
	end)
	slot0.style, slot0.title = unpack(slot0.itemVO:getConfig("open_ui"))
	slot0.strTip = slot0_0.TipWords[slot0.style]
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = slot0_1._tf
	slot1 = slot1:Find("layer")
	slot0_1.backBtn = slot1:Find("back")
	slot0_1.confirmBtn = slot1:Find("confirm")
	slot0_1.print = slot1:Find("print")
	slot0_1.rtName = slot1:Find("name")
	slot0_1.rtTitle = slot1:Find("title")
	slot0_1.selectPanel = slot1:Find("select_panel/layout")
	slot4 = slot0_1.selectPanel
	slot0_1.itemList = UIItemList.New(slot0_1.selectPanel, slot4:Find("item"))
	slot2 = slot0_1.itemList

	slot2:make(function (slot0, slot1_2, slot2)
		local slot3
		slot1_2 = slot1_2 + 1
		slot3 = slot0_1.shipIdList[slot1_2]

		if slot0 == UIItemList.EventUpdate then
			GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/i_" .. slot3, "", slot2)
			GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/is_" .. slot3, "", slot2:Find("selected"))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 and slot0_1.selectTarget ~= slot1_2 then
					LeanTween.cancel(slot0_1.print)

					if slot0_1.rtName then
						LeanTween.cancel(slot0_1.rtName)
					end

					slot0_1:setSelectTarget(slot1_2)
				end
			end, SFX_PANEL)
		end
	end)

	slot0_1.selectTarget = nil
	slot0_1.count = 1
	slot0_1.spList = {}
	slot0_1.afterAnima = {}
end

slot0_0.didEnter = function(slot0_1)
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
	slot0_1.itemList:align(#slot0_1.idList)
	setActive(slot0_1.rtTitle, slot0_1.title)

	if slot0_1.title then
		GetImageSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/" .. slot0_1.title, "", slot0_1.rtTitle, true)
	end

	triggerToggle(slot0_1.selectPanel:GetChild(0), true)
end

slot0_0.checkAndSetSprite = function(slot0, slot1, slot2)
	if slot0.spList[slot1] and slot0.afterAnima[slot1] then
		setImageSprite(slot2, slot0.spList[slot1], true)

		slot2:GetComponent(typeof(Image)).enabled = true
		slot0.spList[slot1] = nil
		slot0.afterAnima[slot1] = nil

		LeanTween.alpha(slot2, 1, 0.3):setFrom(0)
	end
end

slot0_0.changeShowCharacter = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	if slot3 then
		slot4 = LeanTween.alpha(rtf(slot2_1), 0, 0.3)

		slot4:setOnComplete(System.Action(function ()
			slot2_1:GetComponent(typeof(Image)).enabled = false
			slot0_1.afterAnima[slot1_1] = true

			slot0_1:checkAndSetSprite(slot1_1, slot2_1)
		end))
	else
		slot2_1:GetComponent(typeof(Image)).enabled = false
		slot0_1.afterAnima[slot1_1] = true
	end

	GetSpriteFromAtlasAsync("extra_page/" .. slot0_1.style .. "/" .. slot1_1, "", function (slot0)
		slot0_1.spList[slot1_1] = slot0

		slot0_1:checkAndSetSprite(slot1_1, slot2_1)
	end)
end

slot0_0.setSelectTarget = function(slot0, slot1)
	slot0:changeShowCharacter("p_" .. slot0.shipIdList[slot1], slot0.print, slot0.selectTarget)

	if slot0.rtName then
		slot0:changeShowCharacter("n_" .. slot0.shipIdList[slot1], slot0.rtName, slot0.selectTarget)
	end

	slot0.selectTarget = slot1
	slot0.selectedShipNumber = slot0.shipIdList[slot1]
end

slot0_0.willExit = function(slot0)
end

return slot0_0
