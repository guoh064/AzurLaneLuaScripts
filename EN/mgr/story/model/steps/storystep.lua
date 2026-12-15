local slot0_0
slot0_0 = class("StoryStep")
slot0_0.OPTION_ANIM_ONLY_BTN = 1
slot0_0.OPTION_ANIM_ONLY_ICON = 2
slot0_0.OPTION_ANIM_BOTH = 3

slot0_0.Ctor = function(slot0, slot1)
	slot0.flashout = slot1.flashout
	slot0.flashin = slot1.flashin
	slot0.bgName = slot1.bgName
	slot0.bgShadow = slot1.bgShadow
	slot0.blackBg = slot1.blackBg
	slot0.blackFg = slot1.blackFg or 0
	slot0.bgGlitchArt = slot1.bgNoise
	slot0.oldPhoto = slot1.oldPhoto
	slot0.bgm = slot1.bgm
	slot0.bgmDelay = slot1.bgmDelay or 0
	slot0.bgmVolume = slot1.bgmVolume or -1
	slot0.stopbgm = slot1.stopbgm
	slot0.effects = slot1.effects or {}
	slot0.blink = slot1.flash
	slot0.blinkWithColor = slot1.flashN
	slot0.soundeffect = slot1.soundeffect
	slot0.seDelay = slot1.seDelay or 0
	slot0.voice = slot1.voice
	slot0.voiceDelay = slot1.voiceDelay or 0
	slot0.stopVoice = defaultValue(slot1.stopVoice, false)
	slot0.movableNode = slot1.movableNode
	slot0.options = slot1.options
	slot0.optionForceCenter = slot1.option_force_center
	slot0.optionsEffect = slot1.optionsEffect
	slot0.important = slot1.important
	slot0.branchCode = slot1.optionFlag
	slot0.globalBranchCode = slot1.globalOptionFlag
	slot0.recallOption = slot1.recallOption
	slot0.nextScriptName = slot1.jumpto
	slot0.eventDelay = slot1.eventDelay or 0
	slot0.bgColor = slot1.bgColor or {
		0,
		0,
		0
	}
	slot0.location = slot1.location
	slot0.icon = slot1.icon
	slot0.dispatcher = slot1.dispatcher
	slot0.shakeTime = defaultValue(slot1.shakeTime, 0)
	slot0.code = slot1.code or -1
	slot0.autoShowOption = defaultValue(slot1.autoShowOption, false)
	slot0.selectedBranchCode = 0
	slot0.id = 0
	slot0.placeholderType = 0
	slot0.defaultTb = slot1.defaultTb
	slot0.optionIndex = 0
	slot0.isExecuted = false
end

slot0_0.MarkIsExecuted = function(slot0)
	slot0.isExecuted = true
end

slot0_0.GetIsExecuted = function(slot0)
	return slot0.isExecuted
end

slot0_0.GetOptionEffects = function(slot0)
	if not slot0.optionsEffect then
		return nil
	end

	return {
		string.format("StoryOptionEffect%s", slot0.optionsEffect[1] or 1),
		string.format("StoryOptionEffect%sIcon", slot0.optionsEffect[2] or 1)
	}, slot0.optionsEffect[3] or slot0_0.OPTION_ANIM_BOTH
end

slot0_0.IsValid = function(slot0, slot1)
	if slot0.code == -1 then
		return true
	end

	if type(slot0.code) == "string" or type(slot0.code) == "number" then
		return slot0.code == slot1
	elseif type(slot0.code) == "table" then
		return table.contains(slot0.code, slot1)
	end

	return false
end

slot0_0.ShouldShake = function(slot0)
	return slot0.shakeTime > 0
end

slot0_0.GetShakeTime = function(slot0)
	return slot0.shakeTime
end

slot0_0.SetDefaultTb = function(slot0, slot1)
	if not slot0.defaultTb or slot0.defaultTb <= 0 then
		slot0.defaultTb = slot1
	end
end

slot0_0.SetPlaceholderType = function(slot0, slot1)
	slot0.placeholderType = slot1
end

slot0_0.ShouldReplacePlayer = function(slot0)
	return bit.band(slot0.placeholderType, Story.PLAYER) > 0
end

slot0_0.ShouldReplaceTb = function(slot0)
	return bit.band(slot0.placeholderType, Story.TB) > 0
end

slot0_0.ShouldReplaceDorm = function(slot0)
	return bit.band(slot0.placeholderType, Story.DORM) > 0
end

slot0_0.ShouldReplaceCar2026 = function(slot0)
	return bit.band(slot0.placeholderType, Story.CAR2026) > 0
end

slot0_0.ReplacePlayerName = function(slot0, slot1)
	if not getProxy(PlayerProxy) or not getProxy(PlayerProxy):getRawData() then
		return slot1
	end

	return string.gsub(slot1, "{playername}", getProxy(PlayerProxy):getRawData():GetName())
end

slot0_0.ReplaceTbName = function(slot0, slot1)
	if pg.NewStoryMgr.GetInstance():IsReView() then
		return string.gsub(slot1, "{tb}", i18n("child_story_name"))
	end

	if not getProxy(EducateProxy) or not getProxy(NewEducateProxy) then
		return slot1
	end

	if not getProxy(NewEducateProxy):GetCurChar() then
		slot2, slot3 = getProxy(EducateProxy):GetStoryInfo()
		slot1 = string.gsub(slot1, "{tb}", slot3)
	else
		slot2, slot3 = getProxy(NewEducateProxy):GetStoryInfo()
		slot1 = string.gsub(slot1, "{tb}", slot3)
	end

	return slot1
end

slot0_0.ReplaceDormName = function(slot0, slot1)
	local slot2
	if not slot0.actorName then
		return slot1
	end

	slot2 = getProxy(ApartmentProxy):getApartment(slot0.actorName)

	return string.gsub(slot1, "{dorm3d}", slot2 and slot2:GetCallName() or slot0.actorName)
end

slot0_0.ReplaceCar2026Name = function(slot0, slot1)
	local slot2, slot3, slot6
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)
	slot4 = ""

	if getProxy(PlayerProxy) then
		slot4 = getProxy(PlayerProxy):getRawData():GetName()
	end

	if slot3 then
		slot6 = slot2:RawGetActivityById(slot3:getConfig("config_client").link_act)

		if slot6 and not slot6:isEnd() then
			slot4 = slot6.str_data1
		end
	end

	return string.gsub(slot1, "{car2026}", slot4)
end

slot0_0.ExistDispatcher = function(slot0)
	return slot0.dispatcher ~= nil
end

slot0_0.GetDispatcher = function(slot0)
	return slot0.dispatcher
end

slot0_0.IsRecallDispatcher = function(slot0)
	local slot1
	if not slot0:ExistDispatcher() then
		return false
	end

	slot1 = slot0:GetDispatcher()

	return slot1.callbackData ~= nil and slot1.callbackData.name ~= nil
end

slot0_0.GetDispatcherRecallName = function(slot0)
	if not slot0:IsRecallDispatcher() then
		return nil
	end

	return slot0:GetDispatcher().callbackData.name
end

slot0_0.ShouldHideUI = function(slot0)
	if not slot0:IsRecallDispatcher() then
		return false
	end

	return slot0:GetDispatcher().callbackData.hideUI == true
end

slot0_0.ExistIcon = function(slot0)
	return slot0.icon ~= nil
end

slot0_0.GetIconData = function(slot0)
	return slot0.icon
end

slot0_0.SetId = function(slot0, slot1)
	slot0.id = slot1
end

slot0_0.GetId = function(slot0)
	return slot0.id
end

slot0_0.AutoShowOption = function(slot0)
	slot0.autoShowOption = true
end

slot0_0.SkipEventForOption = function(slot0)
	return slot0:ExistOption() and slot0.autoShowOption
end

slot0_0.IsRecallOption = function(slot0)
	if slot0:ExistOption() and slot0:GetOptionCnt() > 1 and slot0.recallOption then
		return true
	end

	return false
end

slot0_0.IsOptionForceCenter = function(slot0)
	return slot0.optionForceCenter
end

slot0_0.SetBranchCode = function(slot0, slot1)
	slot0.selectedBranchCode = slot1
end

slot0_0.GetSelectedBranchCode = function(slot0)
	return slot0.selectedBranchCode
end

slot0_0.ExistLocation = function(slot0)
	return slot0.location ~= nil
end

slot0_0.GetLocation = function(slot0)
	local slot1
	slot1 = {
		text = slot0.location[1] or "",
		time = slot0.location[2] or 999
	}

	return slot1
end

slot0_0.ExistMovableNode = function(slot0)
	return slot0.movableNode ~= nil and type(slot0.movableNode) == "table" and #slot0.movableNode > 0
end

slot0_0.GetPathByString = function(slot0, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot9
	slot3 = {}
	slot4 = pg.NewStoryMgr.GetInstance():GetRectSize()
	slot5 = Vector3(-slot4.x * 0.5, slot4.y * 0.5, 0)
	slot6 = Vector3(slot4.x * 0.5, slot4.y * 0.5, 0)
	slot7 = Vector3(-slot4.x * 0.5, -slot4.y * 0.5, 0)
	slot9 = slot4.x * 0.5
	slot8 = Vector3(slot9, -slot4.y * 0.5, 0)
	slot9 = slot2 or 200

	if slot1 == "LTLB" then
		slot10 = Vector3(slot9, 0, 0)
		slot3 = {
			slot5 + slot10,
			slot7 + slot10
		}
	elseif slot1 == "LBLT" then
		slot10 = Vector3(slot9, 0, 0)
		slot3 = {
			slot7 + slot10,
			slot5 + slot10
		}
	elseif slot1 == "LTRT" then
		slot10 = Vector3(0, -slot9, 0)
		slot3 = {
			slot5 + slot10,
			slot6 + slot10
		}
	elseif slot1 == "RTLT" then
		slot10 = Vector3(0, -slot9, 0)
		slot3 = {
			slot6 + slot10,
			slot5 + slot10
		}
	elseif slot1 == "RTRB" then
		slot10 = Vector3(slot9, 0, 0)
		slot3 = {
			slot6 + slot10,
			slot8 + slot10
		}
	elseif slot1 == "RBRT" then
		slot10 = Vector3(slot9, 0, 0)
		slot3 = {
			slot8 + slot10,
			slot6 + slot10
		}
	elseif slot1 == "LBRB" then
		slot10 = Vector3(0, -(slot2 or 0), 0)
		slot3 = {
			slot7 + slot10,
			slot8 + slot10
		}
	elseif slot1 == "RBLB" then
		slot10 = Vector3(0, -(slot2 or 0), 0)
		slot3 = {
			slot8 + slot10,
			slot7 + slot10
		}
	end

	return slot3
end

slot0_0.GenMoveNode = function(slot0, slot1)
	local slot3, slot5
	slot2 = {}

	if type(slot1.path) == "table" then
		for slot6, slot7 in ipairs(slot1.path) do
			table.insert(slot2, Vector3(slot7[1], slot7[2], 0))
		end
	else
		slot2 = (type(slot1.path) ~= "string" or slot0:GetPathByString(slot1.path, slot1.offset)) and slot0:GetPathByString("LTRT")
	end

	slot3 = type(slot1.spine) == "table" or slot1.spine == true
	slot4 = nil

	if slot1.spine == true then
		slot4 = {
			action = "walk",
			scale = 0.5
		}
	elseif slot3 then
		slot5 = {
			action = slot1.spine.action or "walk",
			scale = slot1.spine.scale or 0.5
		}
		slot4 = slot5
	end

	slot5 = {
		name = slot1.name,
		isSpine = slot3,
		spineData = slot4,
		path = slot2,
		time = slot1.time,
		delay = slot1.delay or 0,
		easeType = slot1.easeType or LeanTweenType.linear
	}

	return slot5
end

slot0_0.GetMovableNode = function(slot0)
	local slot1
	if not slot0:ExistMovableNode() then
		return {}
	end

	slot1 = {}
	slot2 = pairs
	slot3 = slot0.movableNode or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot1, slot0:GenMoveNode(slot6))
	end

	return slot1
end

slot0_0.OldPhotoEffect = function(slot0)
	return slot0.oldPhoto
end

slot0_0.ShouldBgGlitchArt = function(slot0)
	return slot0.bgGlitchArt
end

slot0_0.IsSameBranch = function(slot0, slot1)
	return not slot0.branchCode or slot0.branchCode == slot1
end

slot0_0.IsGlobalFlagHit = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.GetGlobalFlagKey(slot0.globalBranchCode.id)
	slot2 = 1
	slot3 = 0

	while PlayerPrefs.HasKey(slot1 .. slot2) do
		slot3 = slot3 + PlayerPrefs.GetInt(slot1 .. slot2)
		slot2 = slot2 + 1
	end

	for slot8, slot9 in ipairs(slot0.globalBranchCode.section) do
		if slot9[1] <= slot3 and slot3 <= slot9[2] then
			return true
		end
	end

	return false
end

slot0_0.GetGlobalFlagKey = function(slot0)
	return getProxy(PlayerProxy):getRawData().id .. "GlobalStoryFlag_" .. slot0 .. "_"
end

slot0_0.GetMode = function(slot0)
	assert(false, "should override this function")
end

slot0_0.GetFlashoutData = function(slot0)
	if slot0.flashout then
		return slot0.flashout.alpha[1], slot0.flashout.alpha[2], slot0.flashout.dur, slot0.flashout.black
	end
end

slot0_0.GetFlashinData = function(slot0)
	if slot0.flashin then
		return slot0.flashin.alpha[1], slot0.flashin.alpha[2], slot0.flashin.dur, slot0.flashin.black, slot0.flashin.delay
	end
end

slot0_0.GetBgColor = function(slot0)
	return Color.New(slot0.bgColor[1] or 0, slot0.bgColor[2] or 0, slot0.bgColor[3] or 0)
end

slot0_0.IsBlackBg = function(slot0)
	return slot0.blackBg
end

slot0_0.GetBgName = function(slot0)
	return slot0.bgName
end

slot0_0.GetBgShadow = function(slot0)
	return slot0.bgShadow
end

slot0_0.IsDialogueMode = function(slot0)
	return slot0:GetMode() == Story.MODE_DIALOGUE
end

slot0_0.GetBgmData = function(slot0)
	return slot0.bgm, slot0.bgmDelay, slot0.bgmVolume
end

slot0_0.ShoulePlayBgm = function(slot0)
	return slot0.bgm ~= nil
end

slot0_0.ShouldStopBgm = function(slot0)
	return slot0.stopbgm
end

slot0_0.GetEffects = function(slot0)
	return slot0.effects
end

slot0_0.ShouldBlink = function(slot0)
	return slot0.blink ~= nil
end

slot0_0.GetBlinkData = function(slot0)
	return slot0.blink
end

slot0_0.ShouldBlinkWithColor = function(slot0)
	return slot0.blinkWithColor ~= nil
end

slot0_0.GetBlinkWithColorData = function(slot0)
	return slot0.blinkWithColor
end

slot0_0.ShouldPlaySoundEffect = function(slot0)
	return slot0.soundeffect ~= nil
end

slot0_0.GetSoundeffect = function(slot0)
	return slot0.soundeffect, slot0.seDelay
end

slot0_0.ShouldPlayVoice = function(slot0)
	return slot0.voice ~= nil
end

slot0_0.ShouldStopVoice = function(slot0)
	return slot0.stopVoice
end

slot0_0.GetVoice = function(slot0)
	return slot0.voice, slot0.voiceDelay
end

slot0_0.ExistOption = function(slot0)
	return slot0.options ~= nil and #slot0.options > 0
end

slot0_0.GetOptionCnt = function(slot0)
	if slot0:ExistOption() then
		return #slot0.options
	else
		return 0
	end
end

slot0_0.SetOptionSelCodes = function(slot0, slot1)
	slot0.optionSelCode = slot1
end

slot0_0.IsBlackFrontGround = function(slot0)
	return slot0.blackFg > 0, Mathf.Clamp01(slot0.blackFg)
end

slot0_0.GetOptionIndexByAutoSel = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.options) do
		if slot0.optionSelCode and slot7.flag == slot0.optionSelCode then
			slot1 = slot6

			break
		end

		if slot7.autochoice and slot7.autochoice == 1 then
			slot2 = slot6
		end
	end

	if slot1 > 0 then
		return slot1
	end

	if slot2 > 0 then
		return slot2
	end

	return nil
end

slot0_0.IsImport = function(slot0)
	return slot0.important
end

slot0_0.SetOptionIndex = function(slot0, slot1)
	slot0.optionIndex = slot1
end

slot0_0.GetOptionIndex = function(slot0)
	return slot0.optionIndex
end

slot0_0.GetOptions = function(slot0_1)
	return _.map(slot0_1.options or {}, function (slot0)
		local slot1
		slot1 = slot0.content

		if slot0_1:ShouldReplacePlayer() then
			slot1 = slot0_1:ReplacePlayerName(slot1)
		end

		if slot0_1:ShouldReplaceTb() then
			slot1 = slot0_1:ReplaceTbName(slot1)
		end

		if slot0_1:ShouldReplaceDorm() then
			slot1 = slot0_1:ReplaceDormName(slot1)
		end

		if slot0_1:ShouldReplaceCar2026() then
			slot1 = slot0_1:ReplaceCar2026Name(slot1)
		end

		return {
			HXSet.hxLan(slot1),
			slot0.flag,
			slot0.type,
			slot0.globalFlag
		}
	end)
end

slot0_0.ShouldJumpToNextScript = function(slot0)
	return slot0.nextScriptName ~= nil
end

slot0_0.GetNextScriptName = function(slot0)
	return slot0.nextScriptName
end

slot0_0.ShouldDelayEvent = function(slot0)
	return slot0.eventDelay and slot0.eventDelay > 0
end

slot0_0.GetEventDelayTime = function(slot0)
	return slot0.eventDelay
end

slot0_0.GetUsingPaintingNames = function(slot0)
	return {}
end

slot0_0.GetResList = function(slot0)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot10, slot12, slot14, slot5_1, slot9_1, slot11_1, slot13_1
	slot1 = {}
	slot2 = slot0:GetBgName()

	if slot2 then
		table.insert(slot1, slot2)
	end

	if slot0.GetSubBg then
		slot3 = slot0:GetSubBg()

		if slot3 then
			table.insert(slot1, slot3)
		end
	end

	slot3 = _.map(slot1, function (slot0)
		return ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.Base, slot0)
	end)
	slot4 = {}
	slot5_1 = {}
	slot6, slot7, slot8 = slot0:GetBgmData()

	if slot6 then
		table.insert(slot4, slot6)
	end

	if slot0:ShouldPlaySoundEffect() then
		slot9_1, slot10 = slot0:GetSoundeffect()

		if slot9_1 then
			slot11_1 = pg.CriMgr.GetInstance()
			slot11_1 = slot11_1:CheckFModeEvent(slot9_1, function ()
			end, function ()
			end)

			if slot11_1 then
				table.insert(slot4, slot11_1)
			end
		end
	end

	if slot0:ShouldPlayVoice() then
		slot9_1, slot10 = slot0:GetVoice()

		if slot9_1 then
			slot11_1 = pg.CriMgr.GetInstance()
			slot11_1 = slot11_1:CheckFModeEvent(slot9_1, function ()
			end, function ()
			end)

			if slot11_1 then
				table.insert(slot4, slot11_1)
			end
		end
	end

	_.each(slot4, function (slot0)
		table.insertto(slot5_1, ResPathSupport.GetSoundResList(slot0))
	end)

	slot9_1 = {}

	_.each(slot0:GetEffects(), function (slot0)
		table.insert(slot9_1, slot0.name)
	end)

	slot11_1 = {}

	_.each(slot9_1, function (slot0)
		table.insert(slot11_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Base, slot0))
		table.insert(slot11_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot0))
	end)

	slot12 = {}

	if slot0:ExistIcon() then
		slot13_1 = slot0:GetIconData()

		if slot13_1 and slot13_1.image then
			table.insert(slot12, slot13_1.image)
		end
	end

	slot13_1 = {}
	slot14 = StoryRecorder.New()

	slot14:Add(slot0)
	_.each(slot14:GetContentList(), function (slot0)
		if slot0.icon then
			table.insertto(slot13_1, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot0.icon))
		end
	end)

	return ResPathSupport.MergeLuaArr(slot3, slot5_1, slot11_1, slot12, slot13_1)
end

return slot0_0
