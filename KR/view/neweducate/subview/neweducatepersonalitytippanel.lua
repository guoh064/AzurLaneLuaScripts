slot0 = class("NewEducatePersonalityTipPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "NewEducatePersonalityTipPanel"
end

slot0.OnLoaded = function(slot0)
	slot0.animCom = slot0._tf:GetComponent(typeof(Animation))
	slot0.animEvent = slot0._tf:GetComponent(typeof(DftAniEvent))
	slot0.personalityTF = slot0._tf:Find("personality")
end

slot0.OnInit = function(slot0)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 2,
		pbList = {
			slot0.resTF
		}
	})

	slot1 = slot0.contextData.char
	slot1 = slot1:getConfig("personality_tag_icon")
	slot6 = slot0.personalityTF

	LoadImageSpriteAsync("neweducateicon/" .. underscore.detect(slot1, function (slot0)
		return slot0[1] == "tag1"
	end)[2], "", slot6:Find("tag1"), true)

	slot7 = slot0.personalityTF

	LoadImageSpriteAsync("neweducateicon/" .. underscore.detect(slot1, function (slot0)
		return slot0[1] == "tag2"
	end)[2], "", slot7:Find("tag2"), true)
end

slot0.FlushPersonality = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot0_1:Show()

	if slot1_1 > 0 then
		slot3_1 = slot0_1.personalityTF:Find("tag2")

		if not slot3_1 then
			slot3_1 = slot0_1.personalityTF:Find("tag1")
		end
	end

	seriesAsync({
		function (slot0_2)
			setText(slot3_1:Find("Text"), (slot1_1 > 0 and slot0_1.contextData.char:GetPersonalityTagTip(2) or slot0_1.contextData.char:GetPersonalityTagTip(1)) .. "+" .. math.abs(slot1_1))
			setActive(slot3_1, true)
			slot0_1.animEvent:SetEndEvent(function ()
				slot0_1.animEvent:SetEndEvent(nil)
				slot0_2()
			end)
			slot0_1.animCom:Play("Anim_educate_personality_show")
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1.contextData.char:GetPersonalityTag()

			if slot1 ~= slot2_1 then
				setActive(slot0_1.personalityTF:Find("tag1"), true)
				setText(slot0_1.personalityTF:Find("tag1/Text"), i18n("child2_personal_change"))
				setActive(slot0_1.personalityTF:Find("tag2"), true)
				setText(slot0_1.personalityTF:Find("tag2/Text"), i18n("child2_personal_change"))
				slot0_1.animEvent:SetEndEvent(function ()
					slot0_1.animEvent:SetEndEvent(nil)
					slot0_2()
				end)
				slot0_1.animCom:Play(slot1 == "tag1" and "Anim_educate_personality_2to1" or "Anim_educate_personality_1to2")
			else
				slot0_2()
			end
		end
	}, function ()
		slot0_1:Hide()
	end)
end

slot0.OnDestroy = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
