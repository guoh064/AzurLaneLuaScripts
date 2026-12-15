local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("NewNavalTacticsStudentsPage", import("....base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.getUIName = function(slot0)
	return "NewNavalTacticsStudentsPage"
end

slot0_0.OnUnlockSlot = function(slot0)
	slot0:Flush()
end

slot0_0.OnAddStudent = function(slot0)
	slot0:Flush()
end

slot0_0.OnExitStudent = function(slot0)
	slot0:Flush()
end

slot0_0.OnLoaded = function(slot0)
	local slot1, slot2, slot3
	slot0.helpBtn = slot0._tf:Find("help_btn")
	slot1 = slot0._tf:Find("info")
	slot2 = slot0._tf:Find("add")
	slot3 = slot0._tf:Find("lock")
	slot0.cards = {
		{},
		{},
		{}
	}

	table.insert(slot0.cards[slot1_0], NewNavalTacticsShipCard.New(slot1, slot0.event))
	table.insert(slot0.cards[slot2_0], NewNavalTacticsEmptyCard.New(slot2, slot0.event))
	table.insert(slot0.cards[slot3_0], NewNavalTacticsLockCard.New(slot3, slot0.event))
end

slot0_0.OnInit = function(slot0)
	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.tactics_lesson_system_introduce.tip
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.students = slot1

	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	local slot1
	slot1 = {
		0,
		0,
		0
	}
	slot2 = getProxy(NavalAcademyProxy):getSkillClassNum()

	for slot6 = 1, NavalAcademyProxy.MAX_SKILL_CLASS_NUM do
		slot7 = slot0:GetCardType(slot6, slot2)
		slot1[slot7] = slot1[slot7] + 1

		slot0:UpdateTypeCard(slot7, slot1[slot7], slot6)
	end

	for slot6, slot7 in ipairs(slot1) do
		slot0:ClearDisableCards(slot6, slot7)
	end
end

slot0_0.GetCardType = function(slot0, slot1, slot2)
	if slot2 < slot1 then
		return slot3_0
	else
		return slot0.students[slot1] and slot1_0 or slot2_0
	end
end

slot0_0.UpdateTypeCard = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0.cards[slot1]
	slot5 = slot4[slot2]

	if not slot5 then
		slot5 = slot4[1]:Clone()
		slot4[slot2] = slot5
	end

	slot5:Enable()
	slot5:Update(slot3, slot0.students[slot3])
end

slot0_0.ClearDisableCards = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot1]

	for slot7 = #slot3, slot2 + 1, -1 do
		slot3[slot7]:Disable()
	end
end

slot0_0.GetCard = function(slot0, slot1_1)
	return underscore.detect(slot0.cards[slot1_0], function (slot0)
		return slot0.index == slot1_1
	end)
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in ipairs(slot0.cards) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:Dispose()
		end
	end

	slot0.cards = nil
end

return slot0_0
