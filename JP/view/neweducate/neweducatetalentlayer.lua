local slot0_0
slot0_0 = class("NewEducateTalentLayer", import("view.newEducate.base.NewEducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateTalentUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.animCom = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetTriggerEvent(function ()
		slot0_1.animEvent:SetEndEvent(nil)
		slot0_1:RefreshView()
	end)

	slot1 = slot0_1._tf
	slot0_1.rootTF = slot1:Find("root")
	slot1 = slot0_1.rootTF
	slot0_1.bgTF = slot1:Find("bg")
	slot1 = slot0_1.rootTF
	slot1 = slot1:Find("window/content")
	slot0_1.uiList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0_1.uiList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot2.name = slot1 + 1

			slot0_1:UpdateItem(slot0_1.talentList[slot1 + 1], slot2)
		end
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1,
		pbList = {
			slot0.bgTF
		}
	})
	NewEducateGuideSequence.CheckGuide(slot0.__cname)
end

slot0_0.GetRarityBg = function(slot0, slot1)
	return switch(slot1, {
		[NewEducateBuff.RARITY.BLUE] = function ()
			return "bg_blue"
		end,
		[NewEducateBuff.RARITY.PURPLE] = function ()
			return "bg_purple"
		end,
		[NewEducateBuff.RARITY.GOLD] = function ()
			return "bg_gold"
		end,
		[NewEducateBuff.RARITY.COLOURS] = function ()
			return "bg_colours"
		end
	})
end

slot0_0.UpdateItem = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = pg.child2_benefit_list[slot1_1]

	setText(slot2_1:Find("name/Text"), slot3.name)
	setText(slot2_1:Find("desc/Text"), slot3.desc)
	LoadImageSpriteAtlasAsync("ui/neweducatetalentui_atlas", slot0_1:GetRarityBg(slot3.rare), slot2_1, true)
	LoadImageSpriteAsync("neweducateicon/" .. slot3.item_icon, slot2_1:Find("icon"), true)

	slot4_1 = not table.contains(slot0_1.reTalentList, slot1_1)

	setGray(slot2_1:Find("refresh_btn"), not slot4_1)
	onButton(slot0_1, slot2_1:Find("refresh_btn"), function ()
		if slot0_1.isPlaying then
			return
		end

		if not slot4_1 then
			return
		end

		slot0_1:emit(NewEducateTalentMediator.ON_REFRESH_TALENT, slot1_1, tonumber(slot2_1.name))
	end, SFX_PANEL)
	setText(slot2_1:Find("refresh_btn/Text"), slot4_1 and 1 or 0)
	onButton(slot0_1, slot2_1, function ()
		if slot0_1.isPlaying then
			return
		end

		slot0_1:emit(NewEducateTalentMediator.ON_SELECT_TALENT, slot1_1, tonumber(slot2_1.name))
	end, SFX_PANEL)
end

slot0_0.RefreshView = function(slot0)
	slot1 = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.TALENT)
	slot0.talentList = slot1:GetTalents()
	slot0.reTalentList = slot1:GetReTalents()

	slot0.uiList:align(#slot0.talentList)
end

slot0_0.OnRefreshTalent = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1.contextData.char
	slot3 = slot3:GetFSM()
	slot3 = slot3:GetState(NewEducateFSM.SYSTEM.TALENT)
	slot0_1.talentList = slot3:GetTalents()
	slot0_1.reTalentList = slot3:GetReTalents()

	eachChild(slot0_1.uiList.container, function (slot0_2)
		if tonumber(slot0_2.name) == slot1_1 then
			local slot1_2
			slot1_2 = slot0_2:GetComponent(typeof(DftAniEvent))

			slot1_2:SetTriggerEvent(function ()
				slot1_2:SetTriggerEvent(nil)

				slot0_1.isPlaying = false

				slot0_1:UpdateItem(slot2_1, slot0_2)
			end)
			slot0_2:GetComponent(typeof(Animation)):Play("Anim_educate_talent_tpl_change")

			slot0_1.isPlaying = true
		end
	end)
end

slot0_0.OnSelectedDone = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0_2)
			if #slot1_1.drops > 0 then
				slot0_1:emit(slot0_0.ON_DROP, {
					items = slot1_1.drops,
					removeFunc = function ()
						slot0_2()
					end
				})
			else
				slot0_2()
			end
		end
	}, function ()
		local slot0
		slot0 = slot0_1.animEvent

		slot0:SetEndEvent(function ()
			slot0_1.animEvent:SetEndEvent(nil)

			slot0_1.isPlaying = false

			slot0_1:closeView()
		end)

		slot0 = slot0_1.animCom

		slot0:Play("Anim_educate_talent_select")

		slot0_1.isPlaying = true

		eachChild(slot0_1.uiList.container, function (slot0)
			if tonumber(slot0.name) ~= slot1_1.idx then
				slot0:GetComponent(typeof(Animation)):Play("Anim_educate_talent_tpl_out")
			end
		end)
	end)
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.contextData.onExit)
end

return slot0_0
