local slot0_0, slot1_0, slot2_0
slot0_0 = class("AttireChatFramePanel", import(".AttireFramePanel"))
slot1_0 = setmetatable

slot2_0 = function(slot0)
	local slot1, slot2_1, slot4_1
	slot1 = {}
	slot2_1 = AttireFramePanel.Card(slot0)

	slot4_1 = function(slot0, slot1, slot2)
		setAnchoredPosition(slot1, Vector2.zero)
		setText(slot1.transform:Find("Text"), "")
	end

	slot1.Update = function(slot0_2, slot1_2, slot2, slot3)
		slot2_1:Update(slot1_2, slot2, slot3)
		slot0_2:ReturnIconFrame(AttireConst.TYPE_CHAT_FRAME)

		if slot0_2:isEmpty() then
			return
		end

		slot0_2:LoadPrefab(slot1_2, function (slot0)
			slot4_1(slot0_2, slot0, slot1_2)
		end)
	end

	slot1.Dispose = function(slot0)
		slot0:ReturnIconFrame(AttireConst.TYPE_CHAT_FRAME)
	end

	(function (slot0)
	end)(slot1)

	return slot1_0(slot1, {
		__index = slot2_1
	})
end

slot0_0.getUIName = function(slot0)
	return "AttireChatFrameUI"
end

slot0_0.GetData = function(slot0)
	return slot0.rawAttireVOs.chatFrames
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot2_0(slot1)
	slot0_1.cards[slot1] = slot2_1

	onButton(slot0_1, slot2_1._go, function ()
		if slot2_1:isEmpty() then
			return
		end

		if slot0_1.card then
			slot0_1.card:UpdateSelected(false)
		end

		slot0_1.contextData.chatFrameIndex = slot2_1.attireFrame.id

		slot0_1:UpdateDesc(slot2_1)
		slot2_1:UpdateSelected(true)

		slot0_1.card = slot2_1
	end, SFX_PANEL)
end

slot0_0.GetColumn = function(slot0)
	return 3
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot4
	slot0_0.super.OnUpdateItem(slot0, slot1, slot2)

	slot4 = slot0.cards[slot2]

	if slot4.attireFrame.id == (slot0.contextData.chatFrameIndex or slot0.displayVOs[1].id) then
		triggerButton(slot4._go)
		slot4:UpdateSelected(true)
	end
end

return slot0_0
