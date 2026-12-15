local slot0_0, slot1_0
slot0_0 = class("IslandFriendCodePage", import("view.base.BaseSubView"))
slot1_0 = 4

slot0_0.getUIName = function(slot0)
	return "IslandFirendCodeUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.enterBtn = slot0._tf:Find("frame/visit")
	slot0.saveBtn = slot0._tf:Find("frame/like")
	slot0.inputTr = slot0._tf:Find("frame/input")
	slot0.uiItemlist = UIItemList.New(slot0._tf:Find("frame/list"), slot0._tf:Find("frame/list/tpl"))
	slot0.tipTxt = slot0._tf:Find("frame/sub_title/Text"):GetComponent(typeof(Text))
	slot0.frequentlyUsedList = slot0:GetSaveCodeList()

	setText(slot0._tf:Find("frame/title/Text"), i18n("island_input_code_tip"))
	setText(slot0._tf:Find("frame/input/Text"), i18n("island_input_code_tip_1"))
	setText(slot0._tf:Find("frame/like/Text"), i18n("island_set_like"))
	setText(slot0._tf:Find("frame/visit/Text"), i18n("island_btn_label_visit"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.enterBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.inputTr)

		if not slot0 or slot0 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_input_code_erro"))

			return
		end

		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandVisitByCode())
		slot0_1:emit(IslandMediator.ENTER_ISLAND_BY_CODE, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saveBtn, function ()
		slot0_1:AddCode()
	end, SFX_PANEL)
	slot0_1:InitFrequentlyUsedList()
end

slot0_0.GetSaveCodeList = function(slot0)
	local slot2
	slot2 = PlayerPrefs.GetString("_ISLAND_CODE_" .. getProxy(PlayerProxy):getRawData().id, "")

	if slot2 == "" then
		return {}
	end

	return string.split(slot2, "#")
end

slot0_0.AddCode = function(slot0)
	local slot1
	if slot1_0 <= #slot0.frequentlyUsedList then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip7"))

		return
	end

	slot1 = getInputText(slot0.inputTr)

	if not slot1 or slot1 == "" then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_input_code_erro"))

		return
	end

	if table.contains(slot0.frequentlyUsedList, slot1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_code_exist"))

		return
	end

	table.insert(slot0.frequentlyUsedList, slot1)
	slot0:InitFrequentlyUsedList()
end

slot0_0.RemoveCode = function(slot0, slot1)
	table.removebyvalue(slot0.frequentlyUsedList, slot1)
	slot0:InitFrequentlyUsedList()
end

slot0_0.SaveCodeList = function(slot0)
	slot3 = PlayerPrefs.SetString("_ISLAND_CODE_" .. getProxy(PlayerProxy):getRawData().id, table.concat(slot0.frequentlyUsedList, "#"))

	PlayerPrefs.Save()
end

slot0_0.InitFrequentlyUsedList = function(slot0_1)
	slot0_1.uiItemlist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.frequentlyUsedList[slot1 + 1]

			setActive(slot2:Find("btns"), slot3)
			setActive(slot2:Find("empty"), not slot3)

			if slot3 then
				slot0_1:UpdateCodeTpl(slot2:Find("btns"), slot3)
			end
		end
	end)
	slot0_1.uiItemlist:align(slot1_0)

	slot0_1.tipTxt.text = i18n("island_like_title") .. #slot0_1.frequentlyUsedList .. "/" .. slot1_0
end

slot0_0.UpdateCodeTpl = function(slot0_1, slot1, slot2_1)
	setText(slot1:Find("id/Text"), slot2_1)
	onButton(slot0_1, slot1:Find("copy"), function ()
		UniPasteBoard.SetClipBoardString(slot2_1)
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_id_copy_ok"))
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("remove"), function ()
		slot0_1:RemoveCode(slot2_1)
	end, SFX_PANEL)
	setText(slot1:Find("remove/Text"), i18n("island_btn_label_remove"))
	setText(slot1:Find("copy/Text"), i18n("island_btn_label_copy"))
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:SaveCodeList()
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
