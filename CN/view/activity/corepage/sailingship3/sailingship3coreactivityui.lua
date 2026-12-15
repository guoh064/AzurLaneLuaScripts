local slot0_0
slot0_0 = class("SailingShip3CoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "SailingShip3CoreActivityUI"
end

slot0_0.loadingQueue = function(slot0)
	local slot1_1
	slot1_1 = "play_jjufengyuziyouqundao_fullscreen_" .. getProxy(PlayerProxy):getPlayerId()

	if PlayerPrefs.GetInt(slot1_1, 0) == 1 then
		return nil
	else
		return function (slot0_2)
			local slot1
			slot1 = pg.SceneAnimMgr.GetInstance()

			slot1:CommonSceneChange("jufengyuziyouqundao_fullscreen", function (slot0_3)
				return slot0_2(function ()
					PlayerPrefs.SetInt(slot1_1, 1)
					existCall(slot0_3)
				end)
			end)
		end
	end
end

slot0_0.init = function(slot0_1, ...)
	local slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot1_1 = nil

	setText(slot0_1._tf:Find("adapt/top/btn_back/back"), i18n("word_back"))
	slot0_1.tabsList:make(function (slot0, slot1, slot2_2)
		local slot4, slot5, slot6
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
				slot0_1:ONToggleName(slot2_2, slot3_2)

				slot4 = slot0_1.pageDic[slot3_2.id]

				if slot4 ~= nil then
					slot5 = slot2_2:Find("tip")
					slot6 = slot4:IsShowReminder()

					if slot6 == nil then
						setActive(slot5, slot3_2:readyToAchieve())
					else
						setActive(slot5, slot6)
					end

					onToggle(slot0_1, slot2_2, function (slot0)
						if slot0 then
							if slot1_1 ~= slot3_2.id then
								slot0_1:selectActivity(slot3_2)
								slot0_1:OnplayAnimation(slot2_2)
							end

							slot1_1 = slot3_2.id
						end
					end, SFX_PANEL)
				end
			end
		end
	end)

	slot0_1.camEventId = pg.CameraFixMgr.GetInstance():bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)

	slot0_1:UpdateAdapt()
end

slot0_0.UpdateAdapt = function(slot0)
	slot1 = 1.3333333333333333
	slot2 = 2.3333333333333335
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, slot1, slot2)

	setSizeDelta(slot0._tf:Find("adapt"), {
		x = 0,
		y = 0
	})
	SetComponentEnabled(slot0._tf:Find("adapt"), "NotchAdapt", NotchAdapt.CheckNotchRatio == math.clamp(NotchAdapt.CheckNotchRatio, slot1, slot2))
end

slot0_0.ONToggleName = function(slot0, slot1, slot2)
	setText(slot1:Find("off/name"), i18n("fengfanV3_20251023_Sidebar" .. slot2:getConfig("is_show")))
	setText(slot1:Find("on/name"), i18n("fengfanV3_20251023_Sidebar" .. slot2:getConfig("is_show")))
end

slot0_0.OnplayAnimation = function(slot0, slot1)
	quickPlayAnimation(slot1, "Anim_SailingShip3SkinActUI_tabs_on_click")
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)

	if not slot0_1.contextData.activeScenario then
		slot0_1._tf:GetComponent(typeof(Animation)).enabled = true
	end

	onButton(slot0_1, slot0_1.btnBack, function ()
		local slot0
		slot0 = slot0_1.pageDic[slot0_1.activity.id]

		if slot0:IsShowingPopWindow() then
			slot0:ClosePopWindow()
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SOUND_BACK)
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
