local slot0_0
slot0_0 = class("SecretsAbyssCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "SecretsAbyssCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot2, slot4, slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot2 = slot0_1._tf

	quickPlayAnimation(slot2:Find("adapt/TopPage/top"), "Anim_SecretsAbyssCoreActivityUI_top_In")

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text"), i18n("masaina_main_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("masaina_main_title_en"))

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
				slot0_1:UpdateBtnText(slot3_2, slot2_2)

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							slot0_1:selectActivity(slot3_2)

							if slot1_1 ~= slot3_2.id then
								quickPlayAnimation(slot2_2, "Anim_SecretsAbyssCoreActivityUI_tabs_on_In")
							end

							slot1_1 = slot3_2.id
						end
					end, SFX_PANEL)
				end
			end
		end
	end)

	slot2 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot2:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)

	slot0_1:UpdateAdapt()

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("adapt/TopPage/top/btn_back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
end

slot0_0.UpdateBtnText = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:getConfig("title_res_tag")

	if pg.gametip[slot3] then
		slot4 = i18n(slot3)

		setText(slot2:Find("off/name"), slot4)
		setText(slot2:Find("on/name"), slot4)
	else
		setText(slot2:Find("off/name"), i18n("masaina_main_sheet" .. slot1:getConfig("is_show")))
		setText(slot2:Find("on/name"), i18n("masaina_main_sheet" .. slot1:getConfig("is_show")))
	end
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.1666666666666665)
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
