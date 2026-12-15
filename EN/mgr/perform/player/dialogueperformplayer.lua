local slot0_0
slot0_0 = class("DialoguePerformPlayer", import(".BasePerformPlayer"))
slot0_0.TYPEWRITE_SPEED = 0.05
slot0_0.TYPEWRITE_SPEED_UP = 0.01

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.eventTipBig = slot0._tf:Find("event_tip")
	slot0.content = slot0._tf:Find("content")
	slot0.image = slot0.content:Find("Image")
	slot0.nameTF = slot0.content:Find("name_bg")
	slot0.nameText = slot0.nameTF:Find("name")
	slot0.next = slot0.content:Find("next")
	slot0.eventTipSmall = slot0.content:Find("event_tip")
	slot0.text = slot0.content:Find("Text")
	slot0.text2 = slot0.content:Find("Text2")
	slot0.resultTF = slot0.content:Find("result")
	slot0.resultTpl = slot0.content:Find("tpl")
	slot0.nextClickTF = slot0._tf:Find("click")
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	setActive(slot0_1.nextClickTF, true)
	slot0_1:checkName()
	slot0_1:Show()

	slot3 = slot1_1.param[1]
	slot4_1 = pg.child_word[slot3]

	assert(slot3 and slot4_1, "child_word not exist id: " .. slot3)
	setActive(slot0_1.eventTipBig, slot1_1.show_event == 1)

	if slot1_1.show_event == 1 then
		onDelayTick(function ()
			if slot0_1._anim then
				slot0_1._anim:Play()
			end

			slot0_1:_play(slot1_1, slot4_1, slot2_1)
		end, 0.66)
	else
		setActive(slot0_1.eventTipBig, false)

		if slot0_1._anim then
			slot0_1._anim:Play()
		end

		slot0_1:_play(slot1_1, slot4_1, slot2_1)
	end
end

slot0_0._play = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot8, slot7_1
	slot0_1.speed = slot0_0.TYPEWRITE_SPEED

	setActive(slot0_1.eventTipSmall, slot1.show_event == 1)
	setActive(slot0_1.next, slot1.show_next == 1)

	slot0_1.drops = slot1.show_drops == 1 and slot1.drops or {}
	slot4 = slot2.char_type ~= EducateConst.WORD_TYPE_CHILD
	slot5 = slot0_1.text

	setActive(slot0_1.text, not slot4)
	setActive(slot0_1.text2, slot4)
	setActive(slot0_1.image, not slot4)

	if not slot4 then
		setImageSprite(slot0_1.image, LoadSprite("storyicon/" .. getProxy(EducateProxy):GetCharData():GetPaintingName()), true)
	end

	slot5 = slot4 and slot0_1.text2 or slot0_1.text

	setText(slot5, string.gsub(slot2.word, "$1", slot0_1.callName))

	slot7_1 = GetComponent(slot5, typeof(Typewriter))

	if slot2.char_type == EducateConst.WORD_TYPE_ASIDE then
		setActive(slot0_1.nameTF, false)
	else
		setActive(slot0_1.nameTF, true)

		slot8 = ""

		if slot2.char_type == EducateConst.WORD_TYPE_CHILD then
			slot8 = slot0_1.name
		elseif slot2.char_type == EducateConst.WORD_TYPE_PLAYER then
			slot8 = slot0_1.playerName
		end

		setText(slot0_1.nameText, slot8)
	end

	slot7_1.endFunc = function()
		local slot0
		setActive(slot0_1.resultTF, true)

		slot0 = {}

		for slot4_2 = 1, #slot0_1.drops do
			table.insert(slot0, function (slot0_3)
				local slot1, slot2, slot3
				slot0_1.resultTF = slot0_1.content:Find("result")
				slot0_1.resultTpl = slot0_1.content:Find("tpl")
				slot1 = slot0_1.drops[slot4_2]
				slot2 = slot4_2 < slot0_1.resultTF.childCount and slot0_1.resultTF:GetChild(slot4_2 - 1)
				slot2 = slot2 or cloneTplTo(slot0_1.resultTpl, slot0_1.resultTF)

				if slot1.type == EducateConst.DROP_TYPE_BUFF then
					setActive(slot2:Find("icon"), false)
					setText(slot2:Find("name"), pg.child_buff[slot1.id].name)
					setText(slot2:Find("value"), "")
				else
					setActive(slot2:Find("icon"), true)
					EducateHelper.UpdateDropShowForAttr(slot2, slot1)
				end

				setActive(slot2, true)

				slot3 = slot2:GetComponent(typeof(Animation))

				slot3:Play("anim_educate_attr_in")
				onDelayTick(function ()
					slot0_3()
				end, 0.033)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1.twId = LeanTween.delayedCall(1, System.Action(function ()
				setActive(slot0_1.resultTF, false)
				eachChild(slot0_1.resultTF, function (slot0)
					setActive(slot0, false)
				end)

				if slot3_1 then
					slot3_1()
				end
			end)).uniqueId
		end)
	end

	slot7_1:setSpeed(slot0_1.speed)
	slot7_1:Play()
	onButton(slot0_1, slot0_1.nextClickTF, function ()
		if slot0_1.speed == slot0_0.TYPEWRITE_SPEED_UP then
			if slot0_1.twId then
				LeanTween.cancel(slot0_1.twId)

				slot0_1.twId = nil
			end

			setActive(slot0_1.resultTF, false)
			eachChild(slot0_1.resultTF, function (slot0)
				setActive(slot0, false)
			end)

			if slot3_1 then
				slot3_1()
			end
		else
			slot0_1.speed = slot0_0.TYPEWRITE_SPEED_UP

			slot7_1:setSpeed(slot0_1.speed)
		end
	end)
end

slot0_0.checkName = function(slot0)
	if not slot0.callName then
		slot0.callName = getProxy(EducateProxy):GetCharData():GetCallName()
	end

	if not slot0.name then
		slot0.name = getProxy(EducateProxy):GetCharData():GetName()
	end

	if not slot0.playerName then
		slot0.playerName = getProxy(PlayerProxy):getRawData():GetName()
	end
end

slot0_0.Clear = function(slot0)
	setText(slot0.text, "")
	setText(slot0.text2, "")
	setActive(slot0.eventTipBig, false)
	setActive(slot0.eventTipSmall, false)
	slot0:Hide()
end

slot0_0.Dispose = function(slot0)
	if slot0.twId then
		LeanTween.cancel(slot0.twId)

		slot0.twId = nil
	end

	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0
