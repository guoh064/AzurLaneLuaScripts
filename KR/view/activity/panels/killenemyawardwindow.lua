local slot0, slot1_0
slot0 = class("KillEnemyAwardWindow", import(".PtAwardWindow"))

slot1_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
			setActive(slot2:Find("target/Text"), false)
			setText(slot2:Find("target/title"), slot2_1[slot1 + 1])
			setActive(slot2:Find("target/icon"), false)

			slot5_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2:Find("award"), slot5_2, {
				hideName = true
			})
			onButton(slot0_1.binder, slot2:Find("award"), function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setActive(slot2:Find("award/mask"), slot1 + 1 <= slot3_1)
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
end

slot0.Show = function(slot0, slot1)
	slot1_0(slot0, slot1.dropList, slot1.descs, slot1.finishedIndex)
	setActive(slot0.ptTF, false)
	setActive(slot0._tf, true)
end

return slot0
