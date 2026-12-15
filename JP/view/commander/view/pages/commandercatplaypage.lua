local slot0_0
slot0_0 = class("CommanderCatPlayPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderCatPlayui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.skillTF = slot0._tf:Find("skill/frame")
	slot0.skillNameTxt = slot0.skillTF:Find("name"):GetComponent(typeof(Text))
	slot0.skillIcon = slot0.skillTF:Find("icon/Image")
	slot0.skillLvTxt = slot0.skillTF:Find("level_container/level"):GetComponent(typeof(Text))
	slot0.skillAdditionTxt = slot0.skillTF:Find("level_container/addition"):GetComponent(typeof(Text))
	slot0.expTxt = slot0.skillTF:Find("exp/Text"):GetComponent(typeof(Text))
	slot0.descBtn = slot0._tf:Find("skill/frame/desc")
	slot0.descPage = slot0._tf:Find("skill_desc")
	slot0.descToggle = slot0.descPage:Find("tags")
	slot0.descToggleMark = slot0.descToggle:Find("sel")
	slot0.skillDescList = UIItemList.New(slot0.descPage:Find("content/list"), slot0.descPage:Find("content/list/tpl"))

	setActive(slot0.descPage, false)

	slot0.commanderLvTxt = slot0._tf:Find("select_panel/exp_bg/level_bg/Text"):GetComponent(typeof(Text))
	slot0.levelAdditionTxt = slot0._tf:Find("select_panel/exp_bg/level_bg/addition"):GetComponent(typeof(Text))
	slot0.preExpSlider = slot0._tf:Find("select_panel/exp_bg/slider"):GetComponent(typeof(Slider))
	slot0.expSlider = slot0._tf:Find("select_panel/exp_bg/slider/exp"):GetComponent(typeof(Slider))
	slot0.sliderExpTxt = slot0._tf:Find("select_panel/exp_bg/slider/Text"):GetComponent(typeof(Text))
	slot0.uilist = UIItemList.New(slot0._tf:Find("select_panel/frame/list"), slot0._tf:Find("select_panel/frame/list/commandeTF"))
	slot0.consumeTxt = slot0._tf:Find("select_panel/consume/Text"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("select_panel/confirm_btn")
	slot0.animation = CommanderCatPlayAnimation.New(slot0.expSlider)

	setText(slot0._tf:Find("select_panel/title"), i18n("commander_confirm_tip"))
	setText(slot0._tf:Find("skill_desc/title"), i18n("commander_skill_effect"))
end

slot0_0.OnInit = function(slot0_1)
	local slot2
	slot0_1:RegisterEvent()
	onButton(slot0_1, slot0_1.descBtn, function ()
		if slot0_1.isOpenDescPage then
			slot0_1:CloseDescPage()

			slot0_1.isOpenDescPage = false
		else
			slot0_1.isOpenDescPage = true

			slot0_1:UpdateDescPage()
			slot0_1:emit(CommanderCatScene.EVENT_CLOSE_DESC)
		end

		setActive(slot0_1.descBtn:Find("sel"), slot0_1.isOpenDescPage)
	end, SFX_PANEL)

	slot2 = slot0_1.descBtn

	setActive(slot2:Find("sel"), false)

	slot0_1.commonFlag = true

	onButton(slot0_1, slot0_1.descToggle, function ()
		slot0_1.commonFlag = not slot0_1.commonFlag

		setAnchoredPosition(slot0_1.descToggleMark, {
			x = slot0_1.commonFlag and 0 or slot0_1.descToggleMark.rect.width
		})
		slot0_1:UpdateDescPage()
	end, SFX_PANEL)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(CommanderCatScene.EVENT_OPEN_DESC, function (slot0)
		if slot0_1.isOpenDescPage then
			triggerButton(slot0_1.descBtn)
		end
	end)
	slot0_1:bind(CommanderCatScene.MSG_UPGRADE, function (slot0, slot1, slot2_2)
		local slot3
		slot0_1.preExpSlider.value = 0
		slot3 = pg.UIMgr.GetInstance()

		slot3:LoadingOn(false)

		slot3 = slot0_1.animation

		slot3:Action(slot1, slot2_2, function ()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:Flush(slot2_2)
			slot0_1:emit(CommanderCatScene.EVENT_UPGRADE)
		end)
	end)
	slot0_1:bind(CommanderCatScene.EVENT_FOLD, function (slot0, slot1)
		if slot1 then
			LeanTween.moveX(rtf(slot0_1._tf), 1000, 0.5)
		else
			LeanTween.moveX(rtf(slot0_1._tf), -410, 0.5)
		end
	end)
	slot0_1:bind(CommanderCatScene.EVENT_SWITCH_PAGE, function (slot0, slot1)
		if slot1 == CommanderCatScene.PAGE_DOCK then
			slot0_1:ClearSortData()
		end
	end)
	slot0_1:bind(CommanderCatScene.EVENT_SELECTED, function (slot0, slot1)
		slot0_1:Flush(slot1)
	end)
end

slot0_0.Flush = function(slot0, slot1)
	slot0.commander = slot1
	slot0.contextData.materialIds = {}

	slot0:UpdateMaterials()
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.commander = slot1

	slot0:UpdateMaterials()

	if slot0.isOpenDescPage then
		slot0:UpdateDescPage()
	end
end

slot0_0.UpdateMaterials = function(slot0_1)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCard(slot1, slot2)
		end
	end)
	slot0_1.uilist:align(CommanderConst.PLAY_MAX_COUNT)
	slot0_1:UpdateMainView()
end

slot0_0.UpdateMainView = function(slot0)
	local slot1
	slot1 = slot0.contextData.materialIds
	slot1 = slot1 or {}
	slot2, slot3 = CommanderCatUtil.GetSkillExpAndCommanderExp(slot0.commander, slot1)

	slot0:UpdateSkillTF(slot3)
	slot0:UpdateCommanderTF(slot2)
	slot0:UpdateConsume(slot1, slot3)
	setActive(go(slot0.skillAdditionTxt), #slot1 > 0)
	setActive(go(slot0.levelAdditionTxt), #slot1 > 0)
end

slot0_0.UpdateDescPage = function(slot0_1)
	local slot3, slot1_1, slot4_1, slot5_1
	slot1_1 = function(slot0, slot1)
		if not slot0 and slot1.desc_world and slot1.desc_world ~= "" then
			return slot1.desc_world
		else
			return slot1.desc
		end
	end

	setActive(slot0_1.descPage, true)

	slot3 = slot0_1.commander:getSkills()[1]
	slot4_1 = slot3:GetSkillGroup()
	slot5_1 = slot3:getConfig("lv")

	slot0_1.skillDescList:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot4_1[slot1 + 1]
			slot5 = slot3.lv <= slot5_1 and "#66472a" or "#a3a2a2"

			setText(slot2, "<color=" .. slot5 .. ">" .. slot1_1(slot0_1.commonFlag, slot3) .. "</color>" .. (slot5_1 < slot3.lv and "(Lv." .. slot3.lv .. i18n("word_take_effect") .. ")" or ""))
			setText(slot2:Find("level"), "<color=" .. slot5 .. ">" .. "Lv." .. slot3.lv .. "</color>")
		end
	end)
	slot0_1.skillDescList:align(#slot4_1)
end

slot0_0.CloseDescPage = function(slot0)
	setActive(slot0.descPage, false)
end

slot0_0.SimulateAddSkillExp = function(slot0, slot1)
	slot3 = slot0.commander:getSkills()[1]
	slot4 = Clone(slot3)

	slot4:addExp(slot1)

	return slot4, slot3
end

slot0_0.UpdateSkillTF = function(slot0, slot1)
	slot2, slot3 = slot0:SimulateAddSkillExp(slot1)
	slot4 = slot3:getConfig("lv")

	GetImageSpriteFromAtlasAsync("CommanderSkillIcon/" .. slot3:getConfig("icon"), "", slot0.skillIcon)

	slot0.skillNameTxt.text = slot3:getConfig("name")
	slot0.skillLvTxt.text = "Lv." .. slot3:getLevel()
	slot0.skillAdditionTxt.text = "+" .. slot2:getLevel() - slot3:getLevel()

	if slot3:isMaxLevel() then
		slot0.expTxt.text = "0/0"
	else
		slot0.expTxt.text = slot3.exp .. (slot1 == 0 and "" or "<color=#A9F548FF>(+" .. slot1 .. ")</color>") .. "/" .. slot3:getNextLevelExp()
	end
end

slot0_0.SimulateAddCommanderExp = function(slot0, slot1)
	slot2 = slot0.commander
	slot3 = Clone(slot2)

	slot3:addExp(slot1)

	return slot3, slot2
end

slot0_0.UpdateCommanderTF = function(slot0, slot1)
	slot2, slot3 = slot0:SimulateAddCommanderExp(slot1)

	slot0:emit(CommanderCatScene.EVENT_PREVIEW_REVERSE, slot3, slot2)

	slot0.commanderLvTxt.text = "LV." .. slot3.level

	if slot3:isMaxLevel() then
		slot0.expSlider.value = 1
		slot0.sliderExpTxt.text = "EXP: +0/MAX"
		slot0.preExpSlider.value = 1
		slot0.levelAdditionTxt.text = "+0"
	else
		slot0.expSlider.value = slot1 > 0 and 0 or slot3.exp / slot3:getNextLevelExp()
		slot0.sliderExpTxt.text = "EXP: " .. (slot1 > 0 and "<color=#A9F548FF>" .. slot3.exp + slot1 .. "</color>" or slot3.exp) .. "/" .. slot3:getNextLevelExp()

		if slot2:isMaxLevel() then
			slot0.preExpSlider.value = 1
		else
			slot0.preExpSlider.value = slot2.exp / slot2:getNextLevelExp()
		end

		slot0.levelAdditionTxt.text = "+" .. slot2.level - slot3.level
	end
end

slot0_0.UpdateConsume = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = getProxy(PlayerProxy):getRawData()
	slot0_1.total = CommanderCatUtil.CalcCommanderConsume(slot1_1)
	slot0_1.consumeTxt.text = slot3_1.gold < slot0_1.total and "<color=" .. COLOR_RED .. ">" .. slot0_1.total .. "</color>" or slot0_1.total

	slot4_1 = function()
		local slot1
		if slot3_1.gold < slot0_1.total then
			slot1 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot1, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot0_1.total - slot3_1.gold,
					slot0_1.total
				}
			})

			return
		end

		slot0_1:emit(CommanderCatMediator.UPGRADE, slot0_1.commander.id, slot1_1, slot0_1.commander:getSkills()[1].id)
	end

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot1_1 or #slot1_1 <= 0 then
			return
		end

		slot0_1:CheckTip(slot1_1, slot2_1, slot4_1)
	end, SFX_PANEL)
end

slot0_0.CheckTip = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = {}

	if CommanderCatUtil.AnySSRCommander(slot1) then
		table.insert(slot4, function (slot0)
			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_material_is_rarity"),
				onYes = slot0
			})
		end)
	end

	slot5, slot6 = slot0_1:SimulateAddSkillExp(slot2)

	if slot5:isMaxLevel() and slot5.exp > 0 and not slot6:isMaxLevel() then
		table.insert(slot4, function (slot0)
			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_exp_overflow_tip"),
				onYes = slot0
			})
		end)
	end

	if slot0_1.commander:isMaxLevel() then
		table.insert(slot4, function (slot0)
			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_material_is_maxLevel"),
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot4, slot3)
end

slot0_0.UpdateCard = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot7, slot3_1, slot4_1
	slot3_1 = slot0_1.contextData.materialIds
	slot3_1 = slot3_1 or {}
	slot4_1 = slot3_1[slot1 + 1]
	slot5 = slot2:Find("add")
	slot6 = slot2:Find("icon")

	if slot4_1 then
		onButton(slot0_1, slot6, function ()
			table.remove(slot3_1, table.indexof(slot3_1, slot4_1))
			slot0_1:UpdateMaterials()
		end, SFX_PANEL)

		slot7 = getProxy(CommanderProxy):getCommanderById(slot4_1)

		GetImageSpriteFromAtlasAsync("commandericon/" .. slot7:getPainting(), "", slot6)
		setActive(slot6:Find("up"), slot0_1.commander:isSameGroup(slot7.groupId))
		setActive(slot6:Find("formation"), slot7.inFleet)
		setText(slot6:Find("level_bg/Text"), slot7.level)
	else
		onButton(slot0_1, slot5, function ()
			if table.getCount(getProxy(CommanderProxy):getRawData()) == 1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_material_noenough"))

				return
			end

			if not slot0_1.commander:getSkills()[1]:isMaxLevel() or not slot0_1.commander:isMaxLevel() then
				slot0_1:emit(CommanderCatMediator.ON_SELECT, slot0_1:GenSelectData())
			end
		end, SFX_PANEL)
	end

	setActive(slot5, not slot4_1)
	setActive(slot6, slot4_1)
end

slot0_0.GenSelectData = function(slot0_1)
	return {
		activeCommander = slot0_1.commander,
		selectedIds = slot0_1.contextData.materialIds or {},
		onSelected = function (slot0, slot1)
			slot0_1.contextData.materialIds = slot0

			slot0_1:UpdateMaterials()
			slot1()
		end,
		OnSort = function (slot0)
			slot0_1:SaveSortData(slot0)
		end,
		sortData = slot0_1:GetSortData()
	}
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.animation then
		slot0.animation:Dispose()

		slot0.animation = nil
	end

	slot0:ClearSortData()
end

slot0_0.GetSortData = function(slot0)
	if not slot0_0.SortData then
		slot0_0.SortData = Clone(slot0.contextData.sortData) or {
			asc = true,
			sortData = "Rarity",
			nationData = {},
			rarityData = {}
		}
	end

	return slot0_0.SortData
end

slot0_0.SaveSortData = function(slot0, slot1)
	slot0_0.SortData = slot1
end

slot0_0.ClearSortData = function(slot0)
	slot0_0.SortData = nil
end

return slot0_0
