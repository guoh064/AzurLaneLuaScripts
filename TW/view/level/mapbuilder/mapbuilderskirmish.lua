local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("MapBuilderSkirmish", import(".MapBuilderPermanent"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESKIRMISH
end

slot0_0.getUIName = function(slot0)
	return "skirmish_levels"
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot6
	slot1 = slot0._tf
	slot2 = 0.21875
	slot1.pivot = Vector2(slot2, 1)
	slot1.anchorMin = Vector2(0.5, 1)
	slot1.anchorMax = Vector2(0.5, 1)
	slot1.anchoredPosition = Vector2((slot2 - 0.5) * slot0._parentTf.rect.width, 0)
	slot0.map.pivot = Vector2(slot2, 1)
	slot6 = nil
	slot6 = slot0.map.rect.width / slot0.map.rect.height < slot0._parentTf.rect.width / slot0._parentTf.rect.height and slot0._parentTf.rect.width / slot0._tf.rect.width or slot0._parentTf.rect.height / slot0._tf.rect.height
	slot0._tf.localScale = Vector3(slot6, slot6, slot6)

	slot0_0.super.UpdateView(slot0)
end

slot1_0 = Vector2(-193.5, 120.6)
slot2_0 = Vector2(211.3, 116.5263)
slot3_0 = Vector2(0, -622)
slot4_0 = Vector2(-114, -372)

slot0_0.UpdateMapItems = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14, slot15, slot5_1, slot11_1_1
	slot0_0.super.UpdateMapItems(slot0_1)

	slot1 = getProxy(SkirmishProxy)

	if slot1:TryFetchNewTask() then
		return
	end

	slot2 = slot0_1._tf
	slot3 = slot2:Find("skirmish_items")
	slot4 = slot2:Find("point_Links")
	slot5_1 = slot2:Find("levelinfo")

	slot1:UpdateSkirmishProgress()

	slot6 = slot1:getRawData()

	for slot10 = 1, slot3.childCount do
		go(slot3:GetChild(slot10 - 1)):SetActive(false)
	end

	for slot10 = 1, slot4.childCount do
		go(slot4:GetChild(slot10 - 1)):SetActive(false)
	end

	slot7 = 0
	slot8 = false
	slot9 = 0
	slot10 = 0

	for slot14, slot15 in ipairs(slot6) do
		local slot16_1, slot17_1, slot18_1, slot19_1_1
		slot16_1 = slot15
		slot17_1 = slot3:GetChild(slot14 - 1)

		if slot14 - 2 >= 0 then
			go(slot4:GetChild(slot14 - 2)):SetActive(SkirmishVO.StateActive < slot16_1:GetState())
		end

		slot18_1 = slot15:GetState()

		setActive(slot17_1, SkirmishVO.StateActive < slot18_1)
		setActive(slot17_1:Find("flag"), slot18_1 == SkirmishVO.StateWorking)
		setActive(slot17_1:Find("clear"), slot18_1 == SkirmishVO.StateClear)

		if SkirmishVO.StateInactive < slot18_1 then
			slot9 = slot9 + 1
		end

		if slot18_1 == SkirmishVO.StateClear then
			slot10 = slot10 + 1
		end

		if slot18_1 == SkirmishVO.StateWorking then
			slot7 = slot14
		end

		if slot16_1.flagNew then
			slot16_1.flagNew = nil

			if slot14 ~= 1 then
				local slot19_1
				go(slot17_1):SetActive(false)

				slot8 = true
				slot19_1 = slot4:GetChild(slot14 - 2):GetComponent(typeof(Image))
				slot19_1.fillAmount = 0

				LeanTween.value(go(slot17_1), 0, 1, 2):setOnUpdate(System.Action_float(function (slot0)
					slot19_1.fillAmount = slot0
				end)):setOnComplete(System.Action(function ()
					go(slot17_1):SetActive(true)
					go(slot5_1):SetActive(true)
				end)):setDelay(0.5)
			end
		end

		slot19_1_1 = slot16_1:getConfig("task_id")

		onButton(slot0_1, slot17_1, function ()
			local slot0, slot1, slot2, slot3
			if slot18_1 ~= SkirmishVO.StateWorking then
				return
			end

			slot0 = slot16_1:GetType()
			slot1 = slot16_1:GetEvent()

			if slot0 == SkirmishVO.TypeStoryOrExpedition then
				if tonumber(slot1) then
					local slot2_2
					slot1 = tonumber(slot1)
					slot2_2 = slot0_1.contextData
					slot3 = slot0_1

					slot3:emit(LevelMediator2.ON_PERFORM_COMBAT, slot1, function ()
						slot2_2.preparedTaskList = slot2_2.preparedTaskList or {}

						table.insert(slot2_2.preparedTaskList, slot19_1_1)
					end)

					return
				end

				slot2 = pg.NewStoryMgr.GetInstance()

				slot2:Play(slot1, function ()
					slot0_1:emit(LevelMediator2.ON_SUBMIT_TASK, slot19_1_1)
				end)
			elseif slot0 == SkirmishVO.TypeChapter then
				slot0_1:TryOpenChapterInfo(tonumber(slot1))
			end
		end)
	end

	if slot7 > 0 then
		local slot11_1
		setActive(slot5_1, not slot8)

		slot11_1 = slot3:GetChild(slot7 - 1)
		slot12 = slot11_1.anchoredPosition
		slot14 = slot12
		slot13 = slot12.Add
		slot15 = slot7 == 3 and slot2_0
		slot5_1.anchoredPosition = slot13(slot14, slot15 or slot1_0)

		setActive(slot5_1:Find("line1"), slot7 ~= 3)
		setActive(slot5_1:Find("line2"), slot7 == 3)
		setText(slot5_1:Find("info/position"), string.format("POSITION  %02d", slot7))
		setText(slot5_1:Find("info/name"), slot6[slot7]:getConfig("name"))
		onButton(slot0_1, slot5_1, function ()
			triggerButton(slot11_1)
		end)
	else
		setActive(slot5_1, false)
	end

	slot11_1_1 = slot2:Find("cloud")
	slot11_1_1.anchoredPosition = slot3_0

	LeanTween.value(go(slot11_1_1), slot3_0, slot4_0, 30):setOnUpdateVector2(function (slot0)
		slot11_1_1.anchoredPosition = slot0
	end)

	slot0_1.sceneParent.skirmishBar:Find("text"):GetComponent(typeof(Text)).text = slot9 - slot10
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	setActive(slot0.sceneParent.topChapter:Find("type_skirmish"), true)
	setActive(slot0.sceneParent.skirmishBar, true)
	setActive(slot0.sceneParent.leftChapter:Find("buttons"), false)
	setActive(slot0.sceneParent.rightChapter, false)
end

slot0_0.OnHide = function(slot0)
	local slot1
	setActive(slot0.sceneParent.topChapter:Find("type_skirmish"), false)
	setActive(slot0.sceneParent.skirmishBar, false)
	setActive(slot0.sceneParent.leftChapter:Find("buttons"), true)
	setActive(slot0.sceneParent.rightChapter, true)

	slot1 = slot0._tf:Find("skirmish_items")

	for slot5 = 1, slot1.childCount do
		LeanTween.cancel(go(slot1:GetChild(slot5 - 1)))
	end

	LeanTween.cancel(go(slot0._tf:Find("cloud")))
	slot0_0.super.OnHide(slot0)
end

slot0_0.HideFloat = function(slot0)
	setActive(slot0._tf:Find("skirmish_items"), false)
end

slot0_0.ShowFloat = function(slot0)
	setActive(slot0._tf:Find("skirmish_items"), true)
end

return slot0_0
