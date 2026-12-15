local slot0, slot1_0, slot2_0
slot0 = class("GuideHideUIPlayer", import(".GuidePlayer"))
slot1_0 = 1
slot2_0 = 2

slot0.OnExecution = function(slot0_1, slot1, slot2)
	local slot4
	slot4 = {}

	for slot8, slot9_1 in ipairs(slot1:GetHideNodes()) do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:SearchWithoutDelay(slot9_1, function (slot0)
				if not slot0 then
					pg.NewGuideMgr.GetInstance():Stop()

					return
				end

				slot0_1:SetActive(slot0, not slot9_1.hideFlag, defaultValue(slot9_1.type, slot1_0))
				slot0_2()
			end)
		end)
	end

	parallelAsync(slot4, slot2)
end

slot0.SetActive = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot3 == slot1_0 then
		setActive(slot1, slot2)
	elseif slot3 == slot2_0 then
		slot4 = GetOrAddComponent(slot1, typeof(CanvasGroup))
		slot4.alpha = slot2 and 1 or 0
		slot4.blocksRaycasts = slot2
	end
end

slot0.RegisterEvent = function(slot0, slot1, slot2)
	slot2()
end

return slot0
