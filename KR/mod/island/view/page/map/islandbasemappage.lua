local slot0_0
slot0_0 = class("IslandBaseMapPage", import("...base.IslandBasePage"))
slot0_0.HIDE_DESC = "IslandBaseMapPage:HIDE_DESC"
slot0_0.CLOSE = "IslandBaseMapPage:CLOSE"

slot0_0.getUIName = function(slot0)
	return "IslandMapUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.maps = {}
	slot0.bg = slot0._tf:Find("bg")

	slot0:InitMaps()
	setText(slot0._tf:Find("adapt/title/Text"), i18n("island_map_title"))
end

slot0_0.InitMaps = function(slot0_1)
	eachChild(slot0_1.bg, function (slot0)
		if slot0.name:sub(-1) ~= "$" then
			slot0_1.maps[tonumber(slot0.name)] = slot0
		end
	end)
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	for slot4_1, slot5 in pairs(slot0_1.maps) do
		onButton(slot0_1, slot5, function ()
			if not slot0_1:CheckUnlock(slot4_1) then
				return
			end

			slot0_1:ShowDesc(slot4_1)
		end, SFX_PANEL)
	end

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		if slot0_1.selectedId then
			slot0_1:HideSelected()
		end
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/back"), function ()
		slot0_1:ClosePage(slot0_1.class)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	slot0_1:bind(slot0_0.HIDE_DESC, function ()
		slot0_1:HideSelected()
	end)
	slot0_1:bind(slot0_0.CLOSE, function ()
		slot0_1:ClosePage(slot0_1.class)
	end)
end

slot0_0.OnShow = function(slot0)
	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	for slot4, slot5 in pairs(slot0.maps) do
		setActive(slot5:Find("selcted"), false)

		slot6 = slot0:CheckUnlock(slot4)

		setActive(slot5:Find("lock"), not slot6)
		setActive(slot5:Find("full"), false)
		setActive(slot5:Find("finish"), false)
		setActive(slot5:Find("fetch"), false)
		setActive(slot5:Find("icon"), slot6)
	end
end

slot0_0.CheckUnlock = function(slot0, slot1)
	return slot0:GetIsland():GetAblityAgency():IsUnlockMap(slot1)
end

slot0_0.ShowDesc = function(slot0, slot1)
	if slot0.selectedId then
		slot0:HideSelected(slot0.selectedId)
	end

	setActive(slot0.maps[slot1]:Find("selcted"), true)
	slot0:GoDesc(slot1)

	slot0.selectedId = slot1
end

slot0_0.HideSelected = function(slot0)
	local slot2, slot3_1
	slot2 = slot0.maps[slot0.selectedId]

	if slot2 == nil then
		return
	end

	slot3_1 = slot2:Find("selcted")
	dftAniEvent = slot3_1:GetComponent(typeof(DftAniEvent))

	dftAniEvent:SetEndEvent(function ()
		dftAniEvent:SetEndEvent(nil)
		setActive(slot3_1, false)
	end)
	slot3_1:GetComponent(typeof(Animation)):Play("IslandMapUI_selectedout")

	slot0.selectedId = nil
end

slot0_0.GoDesc = function(slot0, slot1)
	slot0:OpenPage(IslandBaseMapDescPage, slot1)
end

return slot0_0
