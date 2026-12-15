local slot0_0
slot0_0 = class("ActivityBossBristolScene", import(".ActivityBossSceneTemplate"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossBristolUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	setText(slot0.top:Find("ticket/Desc"), i18n("word_special_challenge_ticket"))
end

slot0_0.UpdateDropItems = function(slot0_1)
	local slot1, slot2, slot6
	slot1 = ipairs
	slot2 = slot0_1.contextData.DisplayItems or {}

	for slot4, slot5 in slot1(slot2) do
		local slot7_1
		slot6 = slot0_1.barList[slot4]
		slot6 = slot6:Find("milestone/item/IconTpl")
		slot7_1 = {
			type = slot0_1.contextData.DisplayItems[5 - slot4][1],
			id = slot0_1.contextData.DisplayItems[5 - slot4][2],
			count = slot0_1.contextData.DisplayItems[5 - slot4][3]
		}

		updateDrop(slot6, slot7_1)
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

return slot0_0
