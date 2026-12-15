slot0 = class("ShipProfileCvBtn")

slot0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0._go = go(slot1)
	slot0.nameTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))

	setActive(slot0._tf:Find("tag_common"), true)

	slot0.tagDiff = slot0._tf:Find("tag_diff")
	slot0.playIcon = slot0._tf:Find("play_icon")
end

slot0.Init = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot10, slot13
	slot0.shipGroup = slot1
	slot0.isLive2d = slot3
	slot0.skin = slot2
	slot0.voice = slot4
	slot0.words = pg.ship_skin_words[slot0.skin.id]
	slot6 = slot1:getIntimacyName(slot0.voice.key)

	if slot6 then
		slot0.voice = setmetatable({
			voice_name = slot6
		}, {
			__index = slot4
		})
	end

	slot7, slot8, slot9, slot10, slot11, slot12 = nil
	slot13 = slot4.key

	if string.find(slot13, ShipWordHelper.WORD_TYPE_MAIN) then
		slot10 = tonumber(string.gsub(slot13, ShipWordHelper.WORD_TYPE_MAIN, ""))
		slot7, slot8, slot9 = ShipWordHelper.GetWordAndCV(slot0.skin.id, ShipWordHelper.WORD_TYPE_MAIN, slot10)

		if slot0.isLive2d then
			slot11 = ShipWordHelper.GetL2dCvCalibrate(slot0.skin.id, ShipWordHelper.WORD_TYPE_MAIN, slot10)
			slot12 = ShipWordHelper.GetL2dSoundEffect(slot0.skin.id, ShipWordHelper.WORD_TYPE_MAIN, slot10)
		end
	else
		slot7, slot8, slot9 = ShipWordHelper.GetWordAndCV(slot0.skin.id, slot13)

		if slot0.isLive2d then
			slot11 = ShipWordHelper.GetL2dCvCalibrate(slot0.skin.id, slot13)
			slot12 = ShipWordHelper.GetL2dSoundEffect(slot0.skin.id, slot13)
		end
	end

	slot0.l2dEventFlag = slot11 == -1

	if slot0.l2dEventFlag then
		slot11 = 0
	end

	slot0.wordData = {
		maxfavor = 0,
		cvKey = slot7,
		cvPath = slot8,
		textContent = slot9,
		mainIndex = slot10,
		voiceCalibrate = slot11,
		se = slot12
	}
end

slot0.Update = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.voice
	slot2 = slot1.unlock_condition[1] < 0
	slot3 = slot0.wordData.textContent == nil or slot0.wordData.textContent == "nil" or slot0.wordData.textContent == ""

	if not slot0.isLive2d then
		slot2 = slot2 or slot3
	else
		slot4 = slot1.l2d_action:match("^" .. ShipWordHelper.WORD_TYPE_MAIN .. "_")
		slot2 = slot2 or slot3 and slot4
	end

	setActive(slot0._tf, not slot2)

	if not slot2 then
		slot0:UpdateCvBtn()
		slot0:UpdateIcon()
	end
end

slot0.UpdateCvBtn = function(slot0)
	local slot1, slot3, slot4_1
	slot1 = slot0.voice
	slot3, slot4_1 = slot0.shipGroup:VoiceReplayCodition(slot1)
	slot0.nameTxt.text = slot3 and slot1.voice_name or "???"

	setActive(slot0.tagDiff, ShipWordHelper.ExistDifferentWord(slot0.skin.id, slot1.key, slot0.wordData.mainIndex))

	if not slot3 then
		onButton(nil, slot0._tf, function ()
			pg.TipsMgr.GetInstance():ShowTips(slot4_1)
		end, SFX_PANEL)
	end
end

slot0.UpdateIcon = function(slot0)
	setActive(slot0.playIcon, slot0.voice.key == "unlock" and checkABExist("ui/skinunlockanim/star_level_unlock_anim_" .. slot0.skin.id))
end

slot0.L2dHasEvent = function(slot0)
	return slot0.l2dEventFlag
end

slot0.isEx = function(slot0)
	return false
end

slot0.Destroy = function(slot0)
	Destroy(slot0._go)
	removeOnButton(slot0._tf)
end

return slot0
