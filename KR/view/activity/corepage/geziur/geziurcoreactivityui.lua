local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("GeZiURCoreActivityUI", import("view.activity.CorePage.Helena.HelenaCoreActivityUI"))
slot1_0 = "#473C2F"
slot2_0 = "#29323B"
slot3_0 = "#B39D83"

slot0_0.getUIName = function(slot0)
	return "GeZiURCoreActivityUI"
end

slot0_0.init = function(slot0_1, ...)
	local slot2, slot1_1
	slot0_0.super.init(slot0_1, ...)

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
								slot0_1:OnAnimations(slot2_2, slot3_2)
							end

							slot1_1 = slot3_2.id

							if slot0_1:GetActivityClassName(slot3_2) == "YidaliV5FramePage" then
								slot0_1:SetColorTab(slot1_0)
							elseif slot0_1:GetActivityClassName(slot3_2) == "OutPostOmenPage" then
								slot0_1:SetColorTab(slot2_0)
							else
								slot0_1:SetColorTab(slot3_0)
							end
						end

						setActive(slot2_2:Find("off"), not slot0)
						setActive(slot2_2:Find("on"), slot0)
					end, SFX_PANEL)
				end
			end
		end
	end)
end

slot0_0.SetColorTab = function(slot0, slot1)
	local slot7
	for slot5 = 0, slot0.tabs.childCount - 1 do
		slot7 = slot0.tabs:GetChild(slot5):Find("off/name")

		if slot7 then
			setTextColor(slot7, Color.NewHex(slot1))
		end
	end
end

slot0_0.OnToggleName = function(slot0, slot1, slot2)
	setText(slot1:Find("off/name"), i18n(slot2:getConfig("title_res_tag")))
	setText(slot1:Find("on/name/name"), i18n(slot2:getConfig("title_res_tag")))
end

slot0_0.GetActivityClassName = function(slot0, slot1)
	local slot2
	if not slot1 then
		return nil
	end

	slot2 = slot1:getConfig("page_info")

	if type(slot2) == "table" then
		return slot2.class_name
	end

	return nil
end

return slot0_0
