local slot0_0
slot0_0 = class("PopularityVoteAwardCorePage", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "PopularityVoteAwardCoreUI"
end

slot0_0.init = function(slot0_1, ...)
	slot0_0.super.init(slot0_1, ...)
	slot0_1.tabsList:make(function (slot0, slot1, slot2_2)
		local slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = underscore.detect(slot0_1.activities, function (slot0)
				return tostring(slot0:getConfig("is_show")) == slot2_2.name
			end)

			if not slot3_2 or slot3_2:isEnd() then
				setActive(slot2_2, false)
			elseif not slot0_1.pageDic[slot3_2.id] then
				warning(string.format("without page in act:", slot3_2.id))
			else
				slot0_1:OnToggleName(slot2_2, slot3_2)

				slot5 = slot2_2:Find("tip")
				slot6 = slot0_1.pageDic[slot3_2.id]:IsShowReminder()

				if slot6 == nil then
					setActive(slot5, slot3_2:readyToAchieve())
				else
					setActive(slot5, slot6)
				end

				onToggle(slot0_1, slot2_2, function (slot0)
					if slot0 then
						slot0_1:selectActivity(slot3_2)
					end
				end, SFX_PANEL)
			end
		end
	end)
	setText(slot0_1._tf:Find("adapt/top/deco/Text"), i18n("ActivityRemasterCoreActivityAdaptUI_TITLE"))
	setText(slot0_1._tf:Find("adapt/top/deco/Text/Text_1"), "ACTIVITY")
end

return slot0_0
