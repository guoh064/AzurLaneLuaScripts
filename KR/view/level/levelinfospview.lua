local slot0_0
slot0_0 = class("LevelInfoSPView", import(".LevelInfoView"))

slot0_0.getUIName = function(slot0)
	return "LevelInfoSPUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/levelmainscene_atlas"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.InitUI = function(slot0_1)
	slot0_0.super.InitUI(slot0_1)

	slot0_1.levelBanner = slot0_1._tf:Find("panel/Level")
	slot0_1.btnSwitchNormal = slot0_1._tf:Find("panel/Difficulty/Normal")
	slot0_1.btnSwitchHard = slot0_1._tf:Find("panel/Difficulty/Hard")
	slot0_1.tfAnim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.tfAniEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot0_1.tfAniEvent:SetEndEvent(function ()
		slot0_1:playSelectFX()
	end)

	slot0_1.diffBtn = slot0_1._tf:Find("panel/Difficulty")
	slot0_1.btnAnim = slot0_1._tf:Find("panel/Difficulty"):GetComponent(typeof(Animation))
	slot0_1.btnAniEvent = slot0_1._tf:Find("panel/Difficulty"):GetComponent(typeof(DftAniEvent))

	slot0_1.btnAniEvent:SetEndEvent(function ()
		slot0_1:playButtonLoopFX()
	end)

	slot0_1.btnAnimNormal = slot0_1._tf:Find("panel/Difficulty/Mask_Normal")
	slot0_1.btnAnimHard = slot0_1._tf:Find("panel/Difficulty/Mask_Difficlty")
	slot0_1.btnAnimLoopNormal = slot0_1._tf:Find("panel/Difficulty/Normal/Mask_Normal_Loop/Image")
	slot0_1.btnAnimLoopHard = slot0_1._tf:Find("panel/Difficulty/Hard/Mask_Difficulty_Loop")
	slot0_1.doEaseIn = false
end

slot0_0.playSelectFX = function(slot0)
	slot1 = 1

	if #slot0.groupInfo > 1 then
		slot1 = table.indexof(slot0.groupInfo, slot0.chapter.id)
	elseif slot0.chapter:IsSpChapter() or slot0.chapter:IsEXChapter() then
		slot1 = 2
	end

	if #slot0.groupInfo > 1 then
		if slot1 == 2 then
			setActive(slot0.btnAnimNormal, false)
			setActive(slot0.btnAnimLoopNormal, false)
			quickPlayAnimation(slot0.diffBtn, "Anim_LevelInfoSPUI_DifficultySelected")
		else
			setActive(slot0.btnAnimHard, false)
			setActive(slot0.btnAnimLoopHard, false)
			quickPlayAnimation(slot0.diffBtn, "Anim_LevelInfoSPUI_NormalSelected")
		end
	end
end

slot0_0.playButtonLoopFX = function(slot0)
	if slot0.btnAnim:IsPlaying("Anim_LevelInfoSPUI_DifficultySelected") then
		quickPlayAnimation(slot0.diffBtn, "Anim_LevelInfoSPUI_DifficultyInLoop")
	elseif slot0.btnAnim:IsPlaying("Anim_LevelInfoSPUI_NormalSelected") then
		quickPlayAnimation(slot0.diffBtn, "Anim_LevelInfoSPUI_NormalInLoop")
	end
end

slot0_0.SetChapterGroupInfo = function(slot0, slot1)
	slot0.groupInfo = slot1
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		force = true
	})
	setActive(slot0._tf, true)
	quickPlayAnimation(slot0._tf, "Anim_LevelInfoSPUI_in")
	slot0:CheckGuide()
end

slot0_0.setAfterResDownload = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot8, slot9, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot4_1, slot6_1, slot7_1
	slot0_0.super.setAfterResDownload(slot0_1, slot1, slot2, slot3)

	slot4_1 = slot0_1.groupInfo

	assert(slot4_1)

	slot5 = {
		"Normal",
		"Hard"
	}
	slot6_1 = 1
	slot7_1 = nil

	if #slot4_1 > 1 then
		slot8 = table.indexof(slot4_1, slot1)
		slot6_1 = slot8
		slot7_1 = slot4_1[#slot4_1 - slot8 + 1]
	elseif slot3:IsSpChapter() or slot3:IsEXChapter() then
		slot6_1 = 2
	end

	for slot11, slot12 in ipairs(slot5) do
		setActive(slot0_1.titleBG:Find(slot12), slot11 == slot6_1)
	end

	for slot11, slot12 in ipairs(slot5) do
		setActive(slot0_1.levelBanner:Find(slot12), slot11 == slot6_1)
	end

	setActive(slot0_1.btnSwitchNormal, #slot4_1 > 1 and slot6_1 == 1)
	setActive(slot0_1.btnSwitchHard, #slot4_1 > 1 and slot6_1 == 2)

	if #slot4_1 > 1 then
		slot8 = slot6_1 == 1 and slot0_1.btnSwitchNormal
		slot8 = slot8 or slot0_1.btnSwitchHard

		for slot12 = 1, 2 do
			slot13 = slot8:Find("Bonus" .. slot12)
			slot14 = getProxy(ChapterProxy):getChapterById(slot4_1[slot12], true)
			slot15 = slot14:GetDailyBonusQuota()

			setActive(slot13, slot15)

			if slot15 then
				GetImageSpriteFromAtlasAsync("ui/levelmainscene_atlas", "bonusX" .. slot14:GetDailyBonusRate(), slot13:Find("Image"), true)

				slot16 = getProxy(ChapterProxy):getMapById(slot14:getConfig("map"))
				slot19 = slot16.getConfig
				slot17 = getProxy(ActivityProxy):getActivityById(slot19(slot16, "on_activity"))

				if slot17 then
					slot19 = slot17
					slot18 = slot17.GetConfigClientPTActivity(slot19)

					if not slot18 then
						slot18 = nil
					end
				end

				slot19 = slot18 and slot18:GetPTDrop()

				GetImageSpriteFromAtlasAsync(slot19:getIcon(), "", slot13:Find("Image/icon"), true)
			end
		end
	end

	slot8 = slot6_1 == 1 and Color.NewHex("FFDE38")
	slot8 = slot8 or Color.white

	setTextColor(slot0_1.txTitle:Find("title_index"), slot8)
	setTextColor(slot0_1.txTitle:Find("title"), slot8)
	setTextColor(slot0_1.txTitle:Find("title_en"), slot8)

	slot9 = slot3:getConfig("boss_expedition_id")

	if slot3:getPlayType() == ChapterConst.TypeMultiStageBoss then
		slot9 = pg.chapter_model_multistageboss[slot3.id].boss_expedition_id
	end

	slot12 = slot0_1.levelBanner

	setText(slot12:Find("Text"), "LV " .. pg.expedition_data_template[slot9[#slot9]].level)

	slot13 = slot0_1.btnSwitchNormal

	onButton(slot0_1, slot13:Find("Switch"), function ()
		setActive(slot0_1.btnAnimNormal, false)
		setActive(slot0_1.btnAnimLoopNormal, false)
		quickPlayAnimation(slot0_1.diffBtn, "Anim_LevelInfoSPUI_DifficultySelected")
		slot0_1:emit(LevelUIConst.SWITCH_SPCHAPTER_DIFFICULTY, slot7_1)
		slot0_1:set(slot7_1)
	end, SFX_PANEL)

	slot13 = slot0_1.btnSwitchHard

	onButton(slot0_1, slot13:Find("Switch"), function ()
		setActive(slot0_1.btnAnimHard, false)
		setActive(slot0_1.btnAnimLoopHard, false)
		quickPlayAnimation(slot0_1.diffBtn, "Anim_LevelInfoSPUI_NormalSelected")
		slot0_1:emit(LevelUIConst.SWITCH_SPCHAPTER_DIFFICULTY, slot7_1)
		slot0_1:set(slot7_1)
	end, SFX_PANEL);
	(function ()
		local slot0
		if IsUnityEditor and not ENABLE_GUIDE then
			return
		end

		if slot6_1 ~= 1 or #slot4_1 == 1 then
			return
		end

		slot0 = "NG0045"

		if pg.NewStoryMgr.GetInstance():IsPlayed(slot0) then
			return
		end

		pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot0)
	end)()
end

return slot0_0
