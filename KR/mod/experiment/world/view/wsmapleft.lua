local slot0_0
slot0_0 = class("WSMapLeft", import("...BaseEntity"))
slot0_0.Fields = {
	map = "table",
	rtShip = "userdata",
	rtArrow = "userdata",
	delayCallFuncs = "table",
	toggles = "table",
	rtFleet = "userdata",
	rtAmmo = "userdata",
	toggleSelected = "userdata",
	onAgonyClick = "function",
	rtSubBar = "userdata",
	btnCollapse = "userdata",
	rtFleetBar = "userdata",
	toggleMask = "userdata",
	rtBG = "userdata",
	fleet = "table",
	transform = "userdata",
	onAgonyClickEnabled = "boolean",
	world = "table",
	rtVanguard = "userdata",
	rtSalvageList = "userdata",
	toggleList = "userdata",
	onLongPress = "function",
	onClickSalvage = "function",
	rtMain = "userdata"
}
slot0_0.Listeners = {
	onUpdateShipHpRate = "OnUpdateShipHpRate",
	onUpdateFleetOrder = "OnUpdateFleetOrder",
	onUpdateFleetBar = "OnUpdateFleetBar",
	onUpdateCatSalvage = "OnUpdateCatSalvage",
	onUpdateShipBroken = "OnUpdateShipBroken",
	onUpdateSelectedFleet = "OnUpdateSelectedFleet"
}
slot0_0.EventSelectFleet = "WSMapLeft.EventSelectFleet"

slot0_0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)

	slot0.delayCallFuncs = {}

	slot0:Init()
	slot0:AddWorldListener()
	slot0:UpdateAllCatSalvage()
end

slot0_0.Dispose = function(slot0)
	local slot1_1
	slot1_1 = function(slot0)
		LeanTween.cancel(go(slot0))
		LeanTween.cancel(go(slot0:Find("text")))
	end

	eachChild(slot0.rtMain, function (slot0)
		local slot1
		slot1 = slot0:Find("HP_POP")

		slot1_1(slot1:Find("heal"))
		slot1_1(slot1:Find("normal"))
	end)
	eachChild(slot0.rtVanguard, function (slot0)
		local slot1
		slot1 = slot0:Find("HP_POP")

		slot1_1(slot1:Find("heal"))
		slot1_1(slot1:Find("normal"))
	end)
	slot0:RemoveWorldListener()
	slot0:RemoveFleetListener(slot0.fleet)
	slot0:RemoveMapListener()
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0_0.Init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.transform
	slot0_1.rtBG = slot1:Find("bg")
	slot0_1.rtFleet = slot0_1.rtBG:Find("fleet")
	slot0_1.rtMain = slot0_1.rtFleet:Find("main")
	slot0_1.rtVanguard = slot0_1.rtFleet:Find("vanguard")
	slot0_1.rtShip = slot0_1.rtFleet:Find("shiptpl")
	slot0_1.btnCollapse = slot0_1.rtBG:Find("collapse")
	slot0_1.rtArrow = slot0_1.btnCollapse:Find("arrow")
	slot0_1.rtFleetBar = slot1:Find("other/fleet_bar")
	slot0_1.toggleMask = slot1:Find("mask")
	slot0_1.toggleList = slot0_1.toggleMask:Find("list")
	slot0_1.toggles = {}

	for slot5 = 0, slot0_1.toggleList.childCount - 1 do
		table.insert(slot0_1.toggles, slot0_1.toggleList:GetChild(slot5))
	end

	slot0_1.rtSubBar = slot1:Find("other/sub_bar")
	slot2 = slot0_1.rtSubBar
	slot0_1.rtAmmo = slot2:Find("text")
	slot0_1.rtSalvageList = slot1:Find("other/salvage_list")

	setActive(slot0_1.rtShip, false)
	setActive(slot0_1.toggleMask, false)
	setActive(slot0_1.rtSubBar, false)
	onButton(slot0_1, slot0_1.btnCollapse, function ()
		slot0_1:Collpase()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rtFleetBar, function ()
		local slot0
		slot0 = slot0_1

		slot0:ShowToggleMask(function (slot0)
			slot0_1:DispatchEvent(slot0_0.EventSelectFleet, slot0)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.toggleMask, function ()
		slot0_1:HideToggleMask()
	end, SFX_PANEL)
end

slot0_0.AddWorldListener = function(slot0_1)
	local slot2
	slot2 = nowWorld()

	underscore.each(slot2:GetNormalFleets(), function (slot0)
		slot0:AddListener(WorldMapFleet.EventUpdateCatSalvage, slot0_1.onUpdateCatSalvage)
	end)
end

slot0_0.RemoveWorldListener = function(slot0_1)
	local slot2
	slot2 = nowWorld()

	underscore.each(slot2:GetNormalFleets(), function (slot0)
		slot0:RemoveListener(WorldMapFleet.EventUpdateCatSalvage, slot0_1.onUpdateCatSalvage)
	end)
end

slot0_0.UpdateMap = function(slot0, slot1)
	slot0:RemoveMapListener()

	slot0.map = slot1

	slot0:AddMapListener()
	slot0:OnUpdateSelectedFleet()
	slot0:OnUpdateSubmarineSupport()
end

slot0_0.AddMapListener = function(slot0)
	if slot0.map then
		slot0.map:AddListener(WorldMap.EventUpdateFIndex, slot0.onUpdateSelectedFleet)
	end
end

slot0_0.RemoveMapListener = function(slot0)
	if slot0.map then
		slot0.map:RemoveListener(WorldMap.EventUpdateFIndex, slot0.onUpdateSelectedFleet)
	end
end

slot0_0.AddFleetListener = function(slot0_1, slot1)
	if slot1 then
		slot1:AddListener(WorldMapFleet.EventUpdateShipOrder, slot0_1.onUpdateFleetOrder)
		slot1:AddListener(WorldMapFleet.EventUpdateBuff, slot0_1.onUpdateFleetBar)
		_.each(slot1:GetShips(true), function (slot0)
			slot0:AddListener(WorldMapShip.EventHpRantChange, slot0_1.onUpdateShipHpRate)
			slot0:AddListener(WorldMapShip.EventUpdateBroken, slot0_1.onUpdateShipBroken)
		end)
	end
end

slot0_0.RemoveFleetListener = function(slot0_1, slot1)
	if slot1 then
		slot1:RemoveListener(WorldMapFleet.EventUpdateShipOrder, slot0_1.onUpdateFleetOrder)
		slot1:RemoveListener(WorldMapFleet.EventUpdateBuff, slot0_1.onUpdateFleetBar)
		_.each(slot1:GetShips(true), function (slot0)
			slot0:RemoveListener(WorldMapShip.EventHpRantChange, slot0_1.onUpdateShipHpRate)
			slot0:RemoveListener(WorldMapShip.EventUpdateBroken, slot0_1.onUpdateShipBroken)
		end)
	end
end

slot0_0.OnUpdateSelectedFleet = function(slot0)
	local slot1
	slot1 = slot0.map:GetFleet()

	if slot0.fleet ~= slot1 then
		slot0:RemoveFleetListener(slot0.fleet)

		slot0.fleet = slot1

		slot0:AddFleetListener(slot0.fleet)

		slot0.delayCallFuncs = {}

		slot0:UpdateShipList(slot0.rtMain, slot0.fleet:GetTeamShips(TeamType.Main, true))
		slot0:UpdateShipList(slot0.rtVanguard, slot0.fleet:GetTeamShips(TeamType.Vanguard, true))
		setImageSprite(slot0.rtFleetBar:Find("text_selected/x"), getImageSprite(slot0.toggles[slot1.index]:Find("text_selected/x")))
		slot0:OnUpdateFleetBar(nil, slot1)
	end
end

slot0_0.UpdateAllCatSalvage = function(slot0_1)
	local slot1, slot2
	slot1 = nowWorld():GetNormalFleets()
	slot2 = slot0_1.rtSalvageList:GetChild(0)

	for slot6 = slot0_1.rtSalvageList.childCount + 1, #slot1 do
		cloneTplTo(slot2, slot0_1.rtSalvageList, slot2.name)
	end

	for slot6 = #slot1 + 1, slot0_1.rtSalvageList.childCount do
		setActive(slot0_1.rtSalvageList:GetChild(slot6 - 1), false)
	end

	underscore.each(slot1, function (slot0)
		slot0_1:OnUpdateCatSalvage(nil, slot0)
	end)
end

slot0_0.OnUpdateCatSalvage = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot2_1:IsCatSalvage()
	slot4 = slot0_1.rtSalvageList:GetChild(slot2_1.index - 1)

	setActive(slot4, slot3)

	if slot3 then
		GetImageSpriteFromAtlasAsync("commandericon/" .. slot2_1:GetDisplayCommander():getPainting(), "", slot4:Find("icon"))
		setActive(slot4:Find("rarity"), slot2_1:GetRarityState() > 0)
		setActive(slot4:Find("doing"), slot2_1.catSalvageStep < #slot2_1.catSalvageList)
		setSlider(slot4:Find("doing/Slider"), 0, #slot2_1.catSalvageList, slot2_1.catSalvageStep)
		setActive(slot4:Find("finish"), slot2_1.catSalvageStep == #slot2_1.catSalvageList)
	end

	onButton(slot0_1, slot4, function ()
		slot0_1.onClickSalvage(slot2_1.id)
	end, SFX_PANEL)
end

slot0_0.OnUpdateSubmarineSupport = function(slot0)
	local slot2
	slot1 = nowWorld()

	setActive(slot0.rtSubBar, slot1:IsSubmarineSupporting())

	slot2 = slot1:GetSubmarineFleet()

	if slot2 then
		slot3, slot4 = slot2:GetAmmo()

		setText(slot0.rtAmmo, slot3 .. "/" .. slot4)
		setGray(slot0.rtSubBar, slot2:GetAmmo() <= 0, true)
	end
end

slot0_0.OnUpdateFleetOrder = function(slot0)
	slot0.delayCallFuncs = {}

	slot0:UpdateShipList(slot0.rtMain, slot0.fleet:GetTeamShips(TeamType.Main, true))
	slot0:UpdateShipList(slot0.rtVanguard, slot0.fleet:GetTeamShips(TeamType.Vanguard, true))
end

slot0_0.GetShipObject = function(slot0, slot1)
	for slot6, slot7 in pairs({
		[TeamType.Main] = slot0.rtMain,
		[TeamType.Vanguard] = slot0.rtVanguard
	}) do
		for slot12, slot13 in ipairs(slot0.fleet:GetTeamShips(slot6, true)) do
			if slot1.id == slot13.id then
				return slot7:GetChild(slot12 - 1)
			end
		end
	end
end

slot0_0.OnUpdateShipHpRate = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1:GetShipObject(slot2_1)

	assert(slot3_1, "can not find this ship in display fleet: " .. slot2_1.id)
	table.insert(slot0_1.delayCallFuncs[slot2_1.id], function ()
		slot0_1:ShipDamageDisplay(slot2_1, slot3_1, true)
	end)

	if not slot0_1.delayCallFuncs[slot2_1.id].isDoing then
		table.remove(slot0_1.delayCallFuncs[slot2_1.id], 1)()
	end
end

slot0_0.OnUpdateShipBroken = function(slot0, slot1, slot2)
	setActive(slot0:GetShipObject(slot2):Find("broken"), slot2:IsBroken())
end

slot0_0.OnUpdateFleetBar = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2:GetWatchingBuff()

	setActive(slot0.rtFleetBar:Find("watching_buff"), slot3)

	if slot3 then
		if #slot3.config.icon > 0 then
			GetImageSpriteFromAtlasAsync("world/watchingbuff/" .. slot3.config.icon, "", slot0.rtFleetBar:Find("watching_buff"))
		else
			setImageSprite(slot0.rtFleetBar:Find("watching_buff"), nil)
		end
	end
end

slot0_0.UpdateShipList = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = UIItemList.New(slot1, slot0_1.rtShip)

	slot3:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			updateShip(slot2, WorldConst.FetchShipVO(slot3_2.id))
			onButton(slot0_1, slot2:Find("agony"), function ()
				if slot0_1.onAgonyClickEnabled then
					slot0_1.onAgonyClick()
				end
			end, SFX_PANEL)

			slot0_1.delayCallFuncs[slot3_2.id] = {}

			slot0_1:ShipDamageDisplay(slot3_2, slot2)

			slot4 = GetOrAddComponent(slot2, "UILongPressTrigger").onLongPressed

			pg.DelegateInfo.Add(slot0_1, slot4)
			slot4:RemoveAllListeners()
			slot4:AddListener(function ()
				slot0_1.onLongPress(slot3_2)
			end)
		end
	end)
	slot3:align(#slot2_1)
end

slot0_0.ShipDamageDisplay = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot4 = slot2:Find("HP_POP")

	setActive(slot4, true)
	setActive(slot4:Find("heal"), false)
	setActive(slot4:Find("normal"), false)

	slot5 = slot2:Find("blood")

	if slot3 then
		slot7 = WorldConst.FetchShipVO(slot1_1.id)
		slot8 = calcFloor((slot1_1.hpRant - slot5:GetComponent(typeof(Slider)).value) / 10000 * slot7:getShipProperties()[AttributeType.Durability])

		slot9 = function(slot0_2, slot1)
			setActive(slot0_2, true)
			setText(findTF(slot0_2, "text"), slot1)
			setTextAlpha(findTF(slot0_2, "text"), 0)

			slot0_1.delayCallFuncs[slot1_1.id].isDoing = true

			parallelAsync({
				function (slot0)
					LeanTween.moveY(slot0_2, 60, 1):setOnComplete(System.Action(slot0))
				end,
				function (slot0_3)
					local slot1
					slot1 = LeanTween.textAlpha(findTF(slot0_2, "text"), 1, 0.3)

					slot1:setOnComplete(System.Action(function ()
						LeanTween.textAlpha(findTF(slot0_2, "text"), 0, 0.5):setDelay(0.4):setOnComplete(System.Action(slot0_3))
					end))
				end
			}, function ()
				slot0_2.localPosition = Vector3(0, 0, 0)

				if not slot0_1.delayCallFuncs[slot1_1.id] then
					return
				end

				slot0_1.delayCallFuncs[slot1_1.id].isDoing = false

				if #slot0_1.delayCallFuncs[slot1_1.id] > 0 then
					table.remove(slot0_1.delayCallFuncs[slot1_1.id], 1)()
				end
			end)
		end

		slot10 = function(slot0)
			LeanTween.moveX(slot0, slot0.transform.localPosition.x, 0.05):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(4)
			LeanTween.alpha(findTF(slot0, "red"), 0.5, 0.4)
			LeanTween.alpha(findTF(slot0, "red"), 0, 0.4):setDelay(0.4)
		end

		if slot8 > 0 then
			slot9(findTF(slot4, "heal"), slot8)
		elseif slot8 < 0 then
			slot10(slot2)
			slot9(findTF(slot4, "normal"), slot8)
		end
	end

	slot6 = slot5:Find("fillarea/green")
	slot7 = slot5:Find("fillarea/red")
	slot8 = not slot1_1:IsHpSafe()

	setActive(slot6, not slot8)
	setActive(slot7, slot8)

	slot10 = slot5
	slot5.GetComponent(slot10, typeof(Slider)).fillRect = slot8 and slot7 or slot6

	setSlider(slot5, 0, 10000, slot1_1.hpRant)
	setActive(slot2:Find("agony"), slot8)
	setActive(slot2:Find("broken"), slot1_1:IsBroken())
end

slot0_0.ShowToggleMask = function(slot0_1, slot1_1)
	local slot2, slot3, slot10, slot11
	slot2 = slot0_1.toggleList.position
	slot2.x = slot0_1.rtFleetBar.position.x
	slot0_1.toggleList.position = slot2

	setActive(slot0_1.toggleMask, true)

	slot3 = slot0_1.map:GetNormalFleets()

	for slot7, slot8 in ipairs(slot0_1.toggles) do
		local slot9_1
		slot9_1 = slot3[slot7]

		setActive(slot8, slot9_1)

		if slot9_1 then
			slot10 = slot7 == slot0_1.map.findex
			slot11 = slot9_1:GetWatchingBuff()

			setActive(slot8:Find("selected"), slot10)
			setActive(slot8:Find("text"), not slot10)
			setActive(slot8:Find("text_selected"), slot10)
			setActive(slot8:Find("watching_buff"), slot11)

			if slot11 then
				if #slot11.config.icon > 0 then
					GetImageSpriteFromAtlasAsync("world/watchingbuff/" .. slot11.config.icon, "", slot8:Find("watching_buff"))
				else
					setImageSprite(slot8:Find("watching_buff"), nil)
				end
			end

			onButton(slot0_1, slot8, function ()
				slot0_1:HideToggleMask()
				slot1_1(slot9_1)
			end, SFX_UI_TAG)
		end
	end
end

slot0_0.HideToggleMask = function(slot0)
	setActive(slot0.toggleMask, false)
end

slot0_0.Collpase = function(slot0)
	setActive(slot0.rtFleet, not isActive(slot0.rtFleet))

	slot1 = slot0.rtArrow.localScale
	slot1.x = -slot1.x
	slot0.rtArrow.localScale = slot1
end

return slot0_0
