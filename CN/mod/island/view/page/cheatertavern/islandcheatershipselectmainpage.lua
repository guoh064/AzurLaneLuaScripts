local slot0_0
slot0_0 = class("IslandCheaterShipSelectMainPage", import("..ship.IslandShipMainPage"))

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		local slot0
		if slot0_1.childPage then
			slot0 = slot0_1.childPage

			slot0:CheckInReturn(function ()
				local slot0
				if slot0_1.needLoadingUI then
					slot0 = pg.SceneAnimMgr.GetInstance()

					slot0:CommonSceneChange("Dorm3DLoading", function (slot0)
						slot0_1:Hide()

						slot0_1.childPage = nil

						slot0()
					end)
				else
					slot0_1:Hide()
				end
			end)
		elseif slot0_1.needLoadingUI then
			slot0 = pg.SceneAnimMgr.GetInstance()

			slot0:CommonSceneChange("Dorm3DLoading", function (slot0)
				slot0_1:Hide()
				print("3333eeee")
				slot0()
			end)
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0_0.super.AddListeners(slot0)
	slot0:AddListener(CheaterTavernEvent.CLOSE_SHIP_SELECT_PAGE, slot0.SetNeedNotLoadingUI)
end

slot0_0.RemoveListeners = function(slot0)
	slot0_0.super.RemoveListeners(slot0)
	slot0:RemoveListener(CheaterTavernEvent.CLOSE_SHIP_SELECT_PAGE, slot0.SetNeedNotLoadingUI)
end

slot0_0.Show = function(slot0, slot1)
	slot0.changeDressType = slot1

	slot0_0.super.Show(slot0)
	setActive(slot0.togglePanel, false)

	slot0.needLoadingUI = true
end

slot0_0.FlushShips = function(slot0, slot1)
	local slot2, slot7
	slot0.displays = {}
	slot0.displays = slot1:GetUnlockOrCanUnlockShipConfigIds()
	slot2 = nil

	if #slot0.displays > 0 then
		slot2 = slot1:GetShipById(slot0.displays[1])
	end

	slot0.contextData.selectedId = slot0.contextData.selectedId or slot2 and slot2.configId

	for slot6 = #slot0.displays, 1, -1 do
		slot7 = slot0.displays[slot6]

		if slot7 and getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot7) == nil then
			table.remove(slot0.displays, slot6)
		end
	end

	slot0.shipRect:SetTotalCount(#slot0.displays)
end

slot0_0.UpdateMainView = function(slot0, slot1)
	if slot0.contextData.selectedId == slot1.configId then
		return
	end

	if not slot0.shipDressHelper then
		slot0.shipDressHelper = IslandShipDressHelperNew.New()
	end

	slot0.shipDressHelper:SetShipId(slot1.configId)
	slot0:LoadCharacter(slot1:GetModel())

	slot0.contextData.selectedId = slot1.configId

	slot0:TriggerPage(IslandShipMainPage.PAGE_DRESS)
end

slot0_0.SwitchPage = function(slot0_1, slot1)
	local slot2
	if not slot0_1.contextData.selectedId then
		return
	end

	if slot0_1.page then
		slot0_1:ClosePage(slot0_1.page)

		slot0_1.page = nil
	end

	slot2 = slot0_1.pages[slot1]

	if slot1 == 1 then
		slot0_1.childPage = slot0_1:OpenPage(slot2, slot0_1.contextData.selectedId, false, slot0_1.shipDressHelper, function (slot0)
			slot0_1:SetObjInitRotaion(slot0)
		end, slot0_1.changeDressType)
	else
		slot0_1:OpenPage(slot2, slot0_1.contextData.selectedId)

		slot0_1.childPage = nil
	end

	slot0_1.page = slot2
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
end

slot0_0.ClearCharacterScene = function(slot0_1, slot1_1)
	if slot0_1.isLoadCharacterScene then
		if slot0_1.needLoadUI then
			slot0_1:ClearCharacterContainer()
			slot0_1:UnLoadCharacterScene(function ()
				slot0_1:ActivityPlayerCamera()
				existCall(slot1_1)
			end)
		else
			slot0_1:ClearCharacterContainer()
			slot0_1:UnLoadCharacterScene(function ()
				slot0_1:ActivityPlayerCamera()
				existCall(slot1_1)
			end)
		end

		slot0_1:ResetCameraMask()
		slot0_1:emitCore(ISLAND_EVT.REFRESH_WEATHER_SYSTEM)
	end

	slot0_1.isLoadCharacterScene = false
end

slot0_0.SetNeedNotLoadingUI = function(slot0)
	slot0.needLoadingUI = false
end

slot0_0.GetNeedHideUnlockShipFlag = function(slot0)
	return true
end

return slot0_0
