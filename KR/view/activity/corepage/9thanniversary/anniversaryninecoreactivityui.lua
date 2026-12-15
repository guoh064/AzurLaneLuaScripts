local slot0_0, slot1_0, slot2_0
slot0_0 = class("AnniversaryNineCoreActivityUI", import("view.activity.CorePage.CoreAdaptActivityMainScene"))
slot1_0 = "#a6beb7"
slot2_0 = "#584E45"

slot0_0.getUIName = function(slot0)
	return "AnniversaryNineCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot2, slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot1_1 = slot0_1._tf
	slot0_1.topPage = slot1_1:Find("adapt/TopPage")
	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	slot1_1 = nil
	slot2 = slot0_1.tabsList

	slot2:make(function (slot0, slot1, slot2_2)
		local slot5, slot7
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
				setText(slot2_2:Find("off/name"), slot0_1:GetButtonNameText(slot3_2))
				setText(slot2_2:Find("on/name"), slot0_1:GetButtonNameText(slot3_2))

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					slot5 = slot0_1.pageDic[slot3_2.id]
					slot7 = slot5:IsShowReminder()

					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
					onToggle(slot0_1, slot2_2, function (slot0)
						local slot1
						if slot0 then
							slot0_1:selectActivity(slot3_2)

							if slot1_1 ~= slot3_2.id then
								slot0_1:OnClickBtn(slot2_2, slot3_2.id)
							end

							slot1_1 = slot3_2.id
							slot1 = slot0_1:GetActivityClassName(slot3_2)

							if slot1 == "AnniversaryNineHwahJahSkinPage" or slot1 == "AnniversaryNineEvertsenSkinPage" then
								slot0_1:SetColorTab(slot1_0)
							else
								slot0_1:SetColorTab(slot2_0)
							end
						end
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

slot0_0.GetButtonNameText = function(slot0, slot1)
	return i18n(string.format(slot1:getConfig("title_res_tag")))
end

return slot0_0
