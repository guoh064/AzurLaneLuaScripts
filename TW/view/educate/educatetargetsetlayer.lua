local slot0_0
slot0_0 = class("EducateTargetSetLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateTargetSetUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0:initTargetList()

	slot0.selectedIndex = 1
end

slot0_0.initTargetList = function(slot0)
	local slot1, slot3, slot5, slot6, slot7, slot8, slot9, slot13, slot14, slot2_1
	slot1 = getProxy(EducateProxy)
	slot2_1 = slot1:GetCharData()
	slot0.maxAttrId = slot2_1:GetAttrSortIds()[1]
	slot3 = slot2_1:GetStage()
	slot5 = slot1:GetTaskProxy():GetTargetId() == 0 and 1 or slot3 + 1
	slot6 = slot1:GetPersonalityId()
	slot7 = {}
	slot8 = {}

	for slot12, slot13 in ipairs(pg.child_target_set.all) do
		if pg.child_target_set[slot13].stage == slot5 then
			slot14 = pg.child_target_set[slot13].condition

			if slot14 == "" or #slot14 == 0 then
				table.insert(slot7, slot13)
			elseif slot6 == slot14[2][1] then
				table.insert(slot8, slot13)
			end
		end
	end

	slot13 = function(slot0)
		return slot0
	end

	table.sort(slot8, CompareFuncs({
		function (slot0)
			return -slot2_1:GetAttrById(pg.child_target_set[slot0].condition[1][1])
		end,
		slot13
	}))

	slot9 = 0
	slot0.targetList = {}

	for slot13, slot14 in ipairs(slot8) do
		table.insert(slot0.targetList, slot14)

		slot9 = slot9 + 1

		if slot9 == 4 then
			break
		end
	end

	if slot9 < 4 then
		for slot13, slot14 in ipairs(slot7) do
			table.insert(slot0.targetList, slot14)

			if slot9 + 1 == 4 then
				break
			end
		end
	end
end

slot0_0.findUI = function(slot0)
	slot0.windowTF = slot0._tf:Find("anim_root/window")
	slot0.targetContent = slot0.windowTF:Find("content")
	slot0.targetTpl = slot0.targetContent:Find("tpl")

	setActive(slot0.targetTpl, false)

	slot0.sureBtn = slot0.windowTF:Find("sure_btn")

	setText(slot0.sureBtn:Find("Text"), i18n("word_ok"))
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		local slot0_2
		slot0_2 = slot0_1.targetList[slot0_1.selectedIndex]

		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_target_set_sure_tip", pg.child_attr[pg.child_target_set[slot0_2].recommend_attr2].name),
			onYes = function ()
				local slot0, slot1_3
				slot0_1:emit(EducateTargetSetMediator.ON_TARGET_SET, {
					open = true,
					id = slot0_2
				})

				slot0 = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
				slot1_3 = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

				slot1_3:SetEndEvent(function ()
					slot1_3:SetEndEvent(nil)
					slot0_1:emit(slot0_0.ON_CLOSE)
				end)
				slot0:Play("anim_educate_targetset_out")
			end
		})
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:initTarget()
end

slot0_0.initTarget = function(slot0_1)
	local slot1, slot6
	for slot4_1 = 1, #slot0_1.targetList do
		local slot5_1
		slot5_1 = cloneTplTo(slot0_1.targetTpl, slot0_1.targetContent, tostring(slot4_1))
		slot6 = slot0_1.targetList[slot4_1]

		setImageSprite(slot5_1:Find("animroot/icon/Image"), LoadSprite("educatetarget/" .. pg.child_target_set[slot6].icon), true)
		setImageSprite(slot5_1:Find("animroot/name"), LoadSprite("educatetarget/" .. pg.child_target_set[slot6].pic), true)
		onButton(slot0_1, slot5_1, function ()
			if slot0_1.selectedIndex == slot4_1 then
				return
			end

			slot0_1.selectedIndex = slot4_1

			slot0_1:updateTarget()
		end, SFX_PANEL)
		setActive(slot5_1:Find("animroot/recommand"), pg.child_target_set[slot6].recommend_attr == slot0_1.maxAttrId)
	end

	slot0_1:updateTarget()

	slot1 = {}

	table.insert(slot1, function (slot0_2)
		onDelayTick(function ()
			slot0_2()
		end, 0.066)
	end)

	for slot5_1 = 1, #slot0_1.targetList do
		table.insert(slot1, function (slot0_2)
			local slot1, slot2
			slot1 = slot0_1.targetContent
			slot1 = slot1:Find(tostring(slot5_1))
			slot2 = slot1:GetComponent(typeof(Animation))

			slot2:Play("anim_educate_targetset_tpl_in")
			onDelayTick(function ()
				slot0_2()
			end, 0.066)
		end)
	end

	seriesAsync(slot1, function ()
	end)
end

slot0_0.updateTarget = function(slot0_1)
	eachChild(slot0_1.targetContent, function (slot0)
		setActive(slot0:Find("animroot/selected"), slot0_1.selectedIndex == tonumber(slot0.name))
	end)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
end

return slot0_0
