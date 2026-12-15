local slot0_0
slot0_0 = class("IslandCheaterTavernDisplayPage", import("..ship.IslandBaseShipDisplayPage"))

slot0_0.getUIName = function(slot0)
	return "IslandCheaterTavernDisplayUI"
end

slot0_0.AddListeners = function(slot0)
end

slot0_0.RemoveListeners = function(slot0)
end

slot0_0.NeedCache = function(slot0)
	return false
end

slot0_0.AddSubLayers = function(slot0_1, slot1)
	local slot4
	slot4 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(IslandMediator)
	slot1.data = {
		container = slot0_1._tf,
		onClose = function ()
			slot0_1:Hide()
		end
	}

	pg.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = slot4,
		context = slot1
	})
end

slot0_0.RemoveSubLayers = function(slot0, slot1)
	local slot4
	slot4 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot1.mediator)

	if slot4 then
		pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot4
		})
	end
end

slot0_0.GetContext = function(slot0)
	return Context.New({
		mediator = PlayRoomEntranceMediator,
		viewComponent = PlayRoomCheatBarEntranceScene
	})
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SPX_PANEL)
end

slot0_0.OnLoaded = function(slot0)
	slot0.playRoomPop = PlayRoomPop.New(slot0._tf:Find("playRoomPop"), slot0)

	slot0.playRoomPop:didEnter()
end

slot0_0.OnShow = function(slot0)
	slot0:AddSubLayers(slot0:GetContext())
	slot0.playRoomPop:Show(true)
	PlayRoomTools.SetGameTypeID(PlayRoomConst.GAME_TYPE.CHEATER_TAVERN)

	slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()
	slot3 = slot1:GetShipById(slot1:GetViewGameShipViewId(PlayRoomTools.GetGameTypeID()))

	if not slot0.shipDressHelper then
		slot0.shipDressHelper = IslandShipDressHelperNew.New()
	end

	slot0.shipDressHelper:SetShipId(slot3.configId, {}, true)
	slot0:LoadCharacter(slot3:GetModel())
	setText(slot0.uiNameText, getProxy(PlayerProxy):getRawData().name)
end

slot0_0.OnHide = function(slot0)
	slot0:RemoveSubLayers(slot0:GetContext())
	slot0.playRoomPop:Show(false)
	slot0:UnloadCharacter(slot0.loadData)

	slot0.loadData = nil

	if slot0.shipDressHelper then
		slot0.shipDressHelper:Destroy()
	end
end

slot0_0.OnDisable = function(slot0)
	slot0_0.super.OnDisable(slot0)
	slot0:RemoveSubLayers(slot0:GetContext())
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
	slot0.playRoomPop:willExit()

	slot0.playRoomPop = nil
end

slot0_0.OnEnable = function(slot0)
	slot0:OnShow()
end

slot0_0.OnCharLoaded = function(slot0, slot1)
	if slot0.shipDressHelper then
		slot0.shipDressHelper:OnRoleLoaded(slot0.role.transform, slot1)
	end
end

slot0_0.GetSmoothRotateObject = function(slot0)
	return slot0._tf:Find("adapt/char")
end

slot0_0.SetCharterPos = function(slot0)
	local slot3
	if not slot0.role then
		return
	end

	slot2 = GameObject.Find("UICamera"):GetComponent(typeof(Camera)):WorldToScreenPoint(slot0.uiCharPos.position)
	slot3 = IslandCameraMgr.instance

	if IsNil(slot3) then
		slot3 = CheatTavernCameraMgr.instance
	end

	slot0.role.transform.localPosition = slot3._mainCamera:ScreenToWorldPoint(Vector3(slot2.x, slot2.y, 7))
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2)
	local slot3_1
	slot0_1:UnloadCharacter(slot0_1.loadData)

	slot3_1 = {
		isCommander = slot2,
		modelData = slot1
	}
	slot0_1.loadData = slot3_1

	slot0_1:_LoadModel(slot3_1, function (slot0, slot1)
		local slot3, slot5
		if slot0_1.loadData == nil then
			return
		end

		if slot3_1.modelData.model ~= slot0_1.loadData.modelData.model then
			slot0_1:UnloadCharacter(slot3_1)

			return
		end

		slot0_1.role = slot0

		GetOrAddComponent(slot0_1.role, typeof(CharacterHandleController))
		pg.ViewUtils.SetLayer(slot0_1.role.transform, Layer.Character3D)
		setParent(slot0_1.role, slot0_1.roleContainer)

		slot0_1.role.transform.eulerAngles = Vector3(0, 180, 0)

		slot0_1:SetCharterPos()

		slot3 = GetOrAddComponent(slot0_1:GetSmoothRotateObject(), typeof(SmoothRotateObject))

		slot3:SetUp(slot0_1.role.transform)

		slot3.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int

		if slot1 and slot1 ~= "" then
			slot5 = GetOrAddComponent(slot0_1.role.transform:GetChild(0), typeof(Animator))

			for slot9 = 1, slot5.layerCount do
				slot5:CrossFadeInFixedTime(slot1, 0, slot9 - 1)
			end
		end

		slot0_1:OnCharLoaded(slot3_1.modelData)
	end)
end

slot0_0.LoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:LoadSceneAsyncWithProgress("island/scenesres/scenes/bar/map_xyd_bar_character02_scene", "map_xyd_bar_character02", LoadSceneMode.Additive, function (slot0)
		if slot0 == 1 then
			slot1_1()
		end
	end)
end

slot0_0.UnLoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:UnloadSceneAsync("island/scenesres/scenes/bar/map_xyd_bar_character02_scene", "map_xyd_bar_character02", function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

return slot0_0
