local slot0_0
slot0_0 = class("ChocolateWorkshopSkinPage", import(".TemplatePage.SkinTemplatePage"))
slot0_0.FADE_TIME = 0.5
slot0_0.SHOW_TIME = 2
slot0_0.FADE_OUT_TIME = 0.5

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = slot0_1.bg
	slot0_1.finishContainer = slot1:Find("FinishContainer")
	slot1 = slot0_1.bg
	slot0_1.bubbleTF = slot1:Find("Bubble")
	slot1 = slot0_1.bubbleTF
	slot0_1.bubbleText = slot1:Find("Text")
	slot0_1.bubbleCG = GetComponent(slot0_1.bubbleTF, "CanvasGroup")
	slot1 = slot0_1.bg
	slot0_1.sdContainer = slot1:Find("SDcontainer")
	slot1 = slot0_1.bg
	slot0_1.sdBtn = slot1:Find("SDBtn")

	onButton(slot0_1, slot0_1.sdBtn, function ()
		local slot0
		slot0 = {
			{
				{
					2022,
					2,
					14
				},
				{
					0,
					0,
					0
				}
			},
			{
				{
					2022,
					2,
					23
				},
				{
					23,
					59,
					59
				}
			}
		}

		if type(slot0) == "table" and pg.TimeMgr.GetInstance():inTime(slot0) then
			setActive(slot0_1.boxTF, true)
		end
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.boxTF = slot1:Find("Box")
	slot1 = slot0_1.boxTF
	slot0_1.boxBG = slot1:Find("BG")
	slot1 = slot0_1.boxTF
	slot0_1.boxText = slot1:Find("Content/Text")

	setText(slot0_1.boxText, i18n("valentinesday__shop_tip"))

	slot1 = slot0_1.boxTF
	slot0_1.confirmBtn = slot1:Find("Content/Confirm")
	slot1 = slot0_1.boxTF
	slot0_1.cancelBtn = slot1:Find("Content/Cancel")

	onButton(slot0_1, slot0_1.boxBG, function ()
		setActive(slot0_1.boxTF, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		setActive(slot0_1.boxTF, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
		setActive(slot0_1.boxTF, false)
	end, SFX_PANEL)

	slot0_1.sdNameList = {
		"anshan_3",
		"shiyu_4"
	}
	slot0_1.bubbleTextTable = {
		anshan_3 = {
			"valentinesday__txt1_tip",
			"valentinesday__txt2_tip",
			"valentinesday__txt3_tip"
		},
		shiyu_4 = {
			"valentinesday__txt4_tip",
			"valentinesday__txt5_tip",
			"valentinesday__txt6_tip"
		}
	}
	slot1 = slot0_1.bg
	slot0_1.aniContainerTF = slot1:Find("AniContainer")
	slot0_1.sdName = slot0_1.sdNameList[math.random(#slot0_1.sdNameList)]
	slot0_1.animChar = nil
	slot1 = slot0_1._loader

	slot1:GetSpine(slot0_1.sdName, function (slot0)
		slot0_1.animChar = slot0

		slot0_1.animChar:SetParent(slot0_1.sdContainer)
		slot0_1.animChar:SetLocalScale(Vector3.one)
		slot0_1.animChar:SetAction("stand2", 0)
	end)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13, slot14
		if slot0 == UIItemList.EventUpdate then
			local slot6_2, slot8_2
			slot4 = slot2:Find("item")
			slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
			slot6_2 = slot0_1.taskProxy:getTaskById(slot5)
			slot6_2 = slot6_2 or slot0_1.taskProxy:getFinishTaskById(slot5)

			assert(slot6_2, "without this task by id: " .. slot5)

			slot7 = slot6_2:getConfig("award_display")[1]
			slot8_2 = {
				type = slot7[1],
				id = slot7[2],
				count = slot7[3]
			}

			updateDrop(slot4, slot8_2)
			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot8_2)
			end, SFX_PANEL)

			slot9 = slot6_2:getProgress()
			slot10 = slot6_2:getConfig("target_num")

			setText(slot2:Find("description"), slot6_2:getConfig("desc"))
			setText(slot2:Find("progressText"), setColorStr(slot9, "#BBCF2EFF") .. "/" .. slot10)
			setSlider(slot2:Find("progress"), 0, slot10, slot9)

			slot11 = slot2:Find("go_btn")
			slot12 = slot2:Find("get_btn")
			slot13 = slot2:Find("got_btn")
			slot14 = slot6_2:getTaskStatus()

			setActive(slot11, slot14 == 0)
			setActive(slot12, slot14 == 1)
			setActive(slot13, slot14 == 2)
			onButton(slot0_1, slot11, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot12, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_2)
			end, SFX_PANEL)
		end
	end)

	slot0_1.showBubbleTag = false
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot3
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.boxTF, false)

	for slot4 = 1, slot0.finishContainer.childCount do
		setActive(slot0.finishContainer:GetChild(slot4 - 1), slot4 <= slot0.nday)
	end

	slot3 = slot0.taskProxy:getTaskVO(slot0.taskGroup[slot0.nday][1]):getTaskStatus()

	if not slot0.showBubbleTag then
		if slot3 == 0 then
			slot0:showBubble(i18n(slot0.bubbleTextTable[slot0.sdName][1]))

			slot0.showBubbleTag = true
		elseif slot3 == 1 then
			slot0:showBubble(i18n(slot0.bubbleTextTable[slot0.sdName][2]))

			slot0.showBubbleTag = true
		end
	end

	eachChild(slot0.aniContainerTF, function (slot0)
		setActive(slot0, false)
	end)

	if slot3 == 0 then
		setActive(slot0.aniContainerTF:Find("choco_factory_rest"), true)
	else
		setActive(slot0.aniContainerTF:Find("choco_factory_working"), true)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.animChar then
		slot0.animChar:Dispose()

		slot0.animChar = nil
	end
end

slot0_0.showBubble = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	slot2 = nil

	setText(slot0_1.bubbleText, (slot1 or i18n(slot0_1.bubbleTextList[math.random(#slot0_1.bubbleTextList)])) and slot1)

	slot3_1 = function(slot0)
		slot0_1.bubbleCG.alpha = slot0

		setLocalScale(slot0_1.bubbleTF, Vector3.one * slot0)
	end

	slot4_1 = function()
		LeanTween.value(go(slot0_1.bubbleTF), 1, 0, slot0_0.FADE_OUT_TIME):setOnUpdate(System.Action_float(slot3_1)):setOnComplete(System.Action(function ()
			setActive(slot0_1.bubbleTF, false)
		end))
	end

	LeanTween.cancel(go(slot0_1.bubbleTF))
	setActive(slot0_1.bubbleTF, true)
	LeanTween.value(go(slot0_1.bubbleTF), 0, 1, slot0_0.FADE_TIME):setOnUpdate(System.Action_float(slot3_1)):setOnComplete(System.Action(function ()
		LeanTween.delayedCall(go(slot0_1.bubbleTF), slot0_0.SHOW_TIME, System.Action(slot4_1))
	end))
end

return slot0_0
