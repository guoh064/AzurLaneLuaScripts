local slot0_0
slot0_0 = class("StarsCityCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "StarsCityCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot2, slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot1_1 = slot0_1._tf
	slot0_1.topPage = slot1_1:Find("adapt/TopPage")
	slot1_1 = slot0_1.topPage
	slot0_1.btnBack = slot1_1:Find("top/btn_back")
	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	slot1_1 = nil
	slot2 = slot0_1.tabsList

	slot2:make(function (slot0, slot1, slot2_2)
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

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							if slot1_1 ~= slot3_2.id then
								slot0_1:selectActivity(slot3_2)
							end

							slot1_1 = slot3_2.id
						end

						setActive(slot2_2:Find("off"), not slot0)
						setActive(slot2_2:Find("on"), slot0)
					end, SFX_PANEL)
				end
			end
		end
	end)
end

slot0_0.IsImageTgName = function(slot0)
	return true
end

slot0_0.ActiveScenarioLayer = function(slot0, slot1)
	slot0.contextData.activeScenario = slot1
end

return slot0_0
