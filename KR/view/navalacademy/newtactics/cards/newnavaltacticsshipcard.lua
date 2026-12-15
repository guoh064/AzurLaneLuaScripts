slot0 = class("NewNavalTacticsShipCard", import(".NewNavalTacticsBaseCard"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = findTF(slot0_1._tf, "skill/name_Text")
	slot0_1.skillNameTxt = slot1:GetComponent(typeof(Text))
	slot1 = findTF(slot0_1._tf, "skill/icon")
	slot0_1.skillIcon = slot1:GetComponent(typeof(Image))
	slot1 = findTF(slot0_1._tf, "skill/exp")
	slot0_1.skillExpSlider = slot1:GetComponent(typeof(Slider))
	slot1 = findTF(slot0_1._tf, "skill/level")
	slot0_1.skillLevelTxt = slot1:GetComponent(typeof(Text))
	slot1 = findTF(slot0_1._tf, "skill/next")
	slot0_1.skillNextExp = slot1:GetComponent(typeof(Text))
	slot1 = findTF(slot0_1._tf, "timer_Text")
	slot0_1.timeTxt = slot1:GetComponent(typeof(Text))
	slot0_1.cancelBtn = findTF(slot0_1._tf, "cancel_btn")
	slot0_1.quickFinishBtn = findTF(slot0_1._tf, "quick_finish_btn")

	onButton(slot0_1, slot0_1.cancelBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("tactics_lesson_cancel"),
			onYes = function ()
				slot0_1:OnCancel()
			end
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1._tf, "skill"), function ()
		slot0_1:emit(NewNavalTacticsMediator.ON_SKILL, slot0_1.skillVO:GetDisplayId(), slot0_1.skillVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.quickFinishBtn, function ()
		slot0_1:emit(NewNavalTacticsMediator.ON_QUICK_FINISH, slot0_1.student.id)
	end, SFX_PANEL)
end

slot0.LoadShipCard = function(slot0_1)
	local slot1
	slot1 = ResourceMgr.Inst

	slot1:getAssetAsync("template/shipcardtpl", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1._tf)
		slot1.transform.localScale = Vector3(1.28, 1.28, 1)
		slot1.transform.localPosition = Vector3(0, 251, 0)
		slot0_1.shipCard = DockyardShipItem.New(slot1, ShipStatus.TAG_HIDE_ALL)

		slot0_1:UpdateShipCard()
	end), true, true)
end

slot0.OnUpdate = function(slot0, slot1)
	slot0.student = slot1
	slot0.ship = getProxy(BayProxy):RawGetShipById(slot0.student.shipId)
	slot0.skillVO = ShipSkill.New(slot0.ship.skills[slot0.student:getSkillId(slot0.ship)], slot0.ship.id)

	slot0:UpdateSkill()

	if not slot0.shipCard then
		slot0:LoadShipCard()
	else
		slot0:UpdateShipCard()
	end

	slot0:AddTimer()
	setActive(slot0.quickFinishBtn, getProxy(NavalAcademyProxy):getDailyFinishCnt() > 0)
end

slot0.UpdateSkill = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1.ship
	slot2 = slot0_1.student
	slot3 = slot0_1.skillVO
	slot0_1.skillNameTxt.text = shortenString(slot3:GetName(), 8)
	slot0_1.skillLevelTxt.text = slot3.level

	LoadSpriteAsync("skillicon/" .. slot3:GetIcon(), function (slot0)
		slot0_1.skillIcon.sprite = slot0
	end)

	if slot3:IsMaxLevel() then
		slot0_1.skillNextExp.text = "MAX"
		slot0_1.skillExpSlider.value = 1
	else
		slot4 = slot3:GetNextLevelExp()
		slot0_1.skillNextExp.text = slot3.exp .. "/" .. slot4
		slot0_1.skillExpSlider.value = slot3.exp / slot4
	end
end

slot0.AddTimer = function(slot0_1)
	local slot2_1
	slot0_1:RemoveTimer()

	slot2_1 = slot0_1.student:getFinishTime()
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 < 0 then
			slot0_1:OnFinish()
		else
			slot0_1.timeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.OnFinish = function(slot0)
	slot0:RemoveTimer()

	slot0.timeTxt.text = ""

	slot0:emit(NewNavalTacticsMediator.ON_CANCEL, slot0.student.id, Student.CANCEL_TYPE_AUTO)
end

slot0.OnCancel = function(slot0)
	slot0:emit(NewNavalTacticsMediator.ON_CANCEL, slot0.student.id, Student.CANCEL_TYPE_MANUAL)
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.UpdateShipCard = function(slot0)
	if slot0.ship.id == slot0.shipID then
		return
	end

	slot0.shipCard:update(slot0.ship)

	slot0.shipID = slot0.ship.id
end

slot0.OnDispose = function(slot0)
	slot0:RemoveTimer()

	if LeanTween.isTweening(slot0.skillExpSlider.gameObject) then
		LeanTween.cancel(slot0.skillExpSlider.gameObject)
	end

	if LeanTween.isTweening(slot0.skillNextExp.gameObject) then
		LeanTween.cancel(slot0.skillNextExp.gameObject)
	end
end

slot0.DoAddExpAnim = function(slot0, slot1, slot2, slot3)
	if slot2.level - slot1.level > 0 then
		slot0:DoLevelUpAnim(slot1, slot2, slot3)
	else
		slot0:DoUnLevelUpAnim(slot1, slot2, slot3)
	end
end

slot0.DoLevelUpAnim = function(slot0_1, slot1_1, slot2_1, slot3)
	seriesAsync({
		function (slot0)
			slot0_1:Curr2One(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:Zero2One(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:Zero2New(slot2_1, slot0)
		end
	}, slot3)
end

slot0.Curr2One = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = slot1_1:GetNextLevelExp()
	slot4 = slot1_1.exp / slot3_1
	slot5 = 1 - slot4
	slot6 = LeanTween.value(slot0_1.skillExpSlider.gameObject, slot4, 1, slot5)

	slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillExpSlider.value = slot0
	end))

	slot6 = LeanTween.value(slot0_1.skillNextExp.gameObject, slot1_1.exp, slot3_1, slot5 + 0.001)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillNextExp.text = math.ceil(slot0) .. "/" .. slot3_1
	end))

	slot6:setOnComplete(System.Action(function ()
		slot0_1.skillLevelTxt.text = slot1_1.level + 1

		slot2_1()
	end))
end

slot0.Zero2One = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot4_1
	slot4_1 = slot1.level + 1

	if slot4_1 == slot2.level then
		slot3()

		return
	end

	slot5 = function(slot0_2)
		local slot1, slot3, slot2_2
		slot1 = 0.3
		slot2_2 = LeanTween.value(slot0_1.skillExpSlider.gameObject, 0, 1, slot1)

		slot2_2:setOnUpdate(System.Action_float(function (slot0)
			slot0_1.skillExpSlider.value = slot0
		end))

		slot2_2 = ShipSkill.StaticGetNextLevelExp(slot4_1)
		slot3 = LeanTween.value(slot0_1.skillNextExp.gameObject, 0, slot2_2, slot1 + 0.001)
		slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
			slot0_1.skillNextExp.text = math.ceil(slot0) .. "/" .. slot2_2
		end))

		slot3:setOnComplete(System.Action(function ()
			slot0_1.skillLevelTxt.text = slot4_1 + 1
			slot4_1 = slot4_1 + 1

			slot0_2()
		end))
	end

	slot6 = {}

	for slot10 = 1, slot2.level - slot1.level - 1 do
		table.insert(slot6, slot5)
	end

	seriesAsync(slot6, slot3)
end

slot0.Zero2New = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot1:GetNextLevelExp()
	slot4 = slot1.exp / slot3_1

	if slot4 == 0 or slot1:IsMaxLevel() then
		slot2()

		return
	end

	LeanTween.value(slot0_1.skillExpSlider.gameObject, 0, slot4, slot4):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillExpSlider.value = slot0
	end))
	LeanTween.value(slot0_1.skillNextExp.gameObject, 0, slot3_1, slot4 + 0.001):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillNextExp.text = math.ceil(slot0) .. "/" .. slot3_1
	end)):setOnComplete(System.Action(slot2))
end

slot0.DoUnLevelUpAnim = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = slot2:GetNextLevelExp()

	LeanTween.value(slot0_1.skillExpSlider.gameObject, slot1.exp / slot4_1, slot2.exp / slot4_1, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillExpSlider.value = slot0
	end))
	LeanTween.value(slot0_1.skillNextExp.gameObject, slot1.exp, slot2.exp, 1.001):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.skillNextExp.text = math.ceil(slot0) .. "/" .. slot4_1
	end)):setOnComplete(System.Action(slot3))
end

return slot0
