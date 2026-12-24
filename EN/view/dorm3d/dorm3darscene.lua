local slot0_0, slot1_0
slot0_0 = class("Dorm3dARScene", import("view.base.BaseUI"))
slot1_0 = "ARScene2|common/ar"
slot0_0.AR_FAIL_CODE = {
	[0] = "None",
	"Unsupported",
	"CheckingAvailability",
	"NeedsInstall",
	"Installing",
	[-1.0] = "pc editor"
}
slot0_0.AR_PASS_CODE = {
	5,
	6,
	7
}

slot0_0.getUIName = function(slot0)
	return "Dorm3DARUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot5, slot6, slot8
	slot1 = slot0_0.super.getResource(slot0)
	slot2, slot3 = unpack(string.split(slot1_0, "|"))

	table.insert(slot1, string.lower("dorm3d/scenesres/scenes/" .. slot3 .. "/" .. slot2 .. "_scene"))
	table.insert(slot1, string.lower(string.format("ui/dorm3dloading")))
	table.insert(slot1, string.lower(string.format("dorm3dholylight/eff_smoke_114")))

	slot5 = getProxy(ApartmentProxy):getApartment(slot0.contextData.groupId)
	slot6 = slot5:getConfig("asset_name")
	slot8 = pg.dorm3d_resource[slot5:GetSkinModelID(getProxy(ApartmentProxy):getRoom(slot0.contextData.roomId):getConfig("tag"))].model_id

	assert(slot8)

	for slot12, slot13 in ipairs(Dorm3dHxHelper.GetMaterialResources(slot0.contextData.groupId)) do
		table.insert(slot1, slot13)
	end

	table.insert(slot1, string.lower(string.format("dorm3d/character/%s/prefabs/%s", slot6, slot8)))

	return slot1
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.loadingQueue = function(slot0)
	return function (slot0_2)
		local slot1
		slot1 = pg.SceneAnimMgr.GetInstance()

		slot1:Dorm3DSceneChange(function (slot0)
			return slot0_2(slot0)
		end)
	end
end

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.hxHelper = Dorm3dHxHelper.New()
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot0_1.dormLoader = Dorm3dLoader.New(slot0_1)
	slot2_1 = getProxy(ApartmentProxy)
	slot0_1.room = slot2_1:getRoom(slot0_1.contextData.roomId)
	slot2_1, slot3_1 = unpack(string.split(slot1_0, "|"))

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot3_1 .. "/" .. slot2_1 .. "_scene"), slot2_1, LoadSceneMode.Additive, function (slot0, slot1)
				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:LoadCharacter({
				slot0_1.contextData.groupId
			}, slot0)
		end,
		function (slot0)
			local slot1, slot2
			slot1 = GameObject.Find("FakeAR/Main Camera")
			slot2 = GameObject.Find("AR/XR Origin/Camera Offset/Main Camera")

			if slot1 then
				originalPrint("Fix Fake AR Camera Data")
				HotfixHelper.FixARCameraData(slot1)
			end

			if slot2 then
				originalPrint("Fix True AR Camera Data")
				HotfixHelper.FixARCameraData(slot2)
			end

			slot0()
		end
	}, slot1)
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2)
	local slot3, slot10, slot14
	slot0_1.ladyDict = {}
	slot0_1.skinDict = {}
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1) do
		local slot9_1, slot11_1, slot12_1, slot13_1
		slot9_1 = slot0_1
		slot0_1.ladyDict[slot8_1] = slot9_1
		slot10 = getProxy(ApartmentProxy)
		slot10 = slot10:getApartment(slot8_1)
		slot11_1 = slot10:getConfig("asset_name")
		slot14 = slot0_1.room
		slot12_1 = slot10:GetSkinModelID(slot14:getConfig("tag"))
		slot13_1 = pg.dorm3d_resource[slot12_1].model_id

		assert(slot13_1)
		table.insert(slot3, function (slot0)
			slot0_1.hxHelper:LoadMaterials(slot0_1.dormLoader, slot8_1, slot0)
		end)

		slot9_1.skinId = slot12_1
		slot9_1.skinIdList = {
			slot12_1
		}

		table.insert(slot3, function (slot0_2)
			local slot2
			slot2 = slot0_1.dormLoader

			slot2:GetPrefab(string.format("dorm3d/character/%s/prefabs/%s", slot11_1, slot13_1), "", true, function (slot0)
				slot9_1.ladyGameObject = slot0

				setActive(slot0.transform, false)

				slot0_1.skinDict[slot12_1] = {
					ladyGameObject = slot0
				}

				slot0_2()
			end)
		end)
	end

	parallelAsync(slot3, slot2)
end

slot0_0.InitCharacter = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.lady = slot0_1.ladyGameObject.transform
	slot2 = slot0_1.lady

	slot2:SetParent(slot0_1.mainCameraTF)

	slot2 = slot0_1.lady

	slot2:SetParent(nil)
	setActive(slot0_1.lady, true)

	slot2 = slot0_1.lady
	slot0_1.ladyAnimator = slot2:GetComponent(typeof(Animator))
	slot2 = slot0_1.ladyAnimator
	slot0_1.ladyAnimBaseLayerIndex = slot2:GetLayerIndex("Base Layer")
	slot2 = slot0_1.ladyAnimator
	slot0_1.ladyAnimFaceLayerIndex = slot2:GetLayerIndex("Face")
	slot0_1.ladyBoneMaps = {}
	slot2 = slot0_1.lady

	table.IpairsCArray(slot2:GetComponentsInChildren(typeof(Transform), true), function (slot0, slot1)
		if slot1.name == "BodyCollider" then
			slot0_1.ladyCollider = slot1
		elseif slot1.name == "Interest" then
			slot0_1.ladyInterestRoot = slot1
		elseif slot1.name == "Head Center" then
			slot0_1.ladyHeadCenter = slot1
		end
	end)
	slot0_1:HXCharacter(slot0_1.lady, slot0_1.skinId)

	slot3 = slot0_1.ladyAnimator
	slot3 = slot3:GetComponent("DftAniEvent")

	slot3:SetCommonEvent(function (slot0)
		local slot1
		if slot0_1.nowState and slot0.animatorStateInfo:IsName(slot0_1.nowState) then
			existCall(slot0_1.stateCallback)

			return
		end

		slot1 = slot0.animatorStateInfo

		for slot5, slot6 in pairs(slot0_1.animCallbacks) do
			if slot1:IsName(slot5) then
				warning("Active", slot5)
				existCall(table.removebykey(slot0_1.animCallbacks, slot5))

				return
			end
		end

		if slot0.stringParameter ~= "" then
			slot0_1:OnAnimationEvent(slot0)
		end
	end)

	slot0_1.animEventCallbacks = {}
	slot0_1.animCallbacks = {}
end

slot0_0.HXCharacter = function(slot0, slot1, slot2)
	if not HXSet.isHx() then
		return
	end

	Dorm3dHxHelper.ShowHolyLight({
		slot1
	}, slot0.holyLightRoot)
	slot0.hxHelper:Apply(slot1, slot2)
end

slot0_0.OnAnimationEvent = function(slot0, slot1)
	if slot1.animatorClipInfo.weight < 0.5 then
		return
	end

	existCall(table.removebykey(slot0.animEventCallbacks, slot1.stringParameter))
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:addListener()
end

slot0_0.PlaySingleAction = function(slot0_1, slot1_1, slot2)
	local slot5
	if tobool(string.find(slot1_1, "^Face_")) then
		slot0_1:PlayFaceAnim(slot1_1, slot2)

		return
	end

	slot0_1.animNameMap = slot0_1.animNameMap or {}
	slot0_1.animNameMap[slot0_1.ladyAnimator.StringToHash(slot1_1)] = slot1_1
	slot5 = {}

	if not slot0_1.ladyAnimator:GetCurrentAnimatorStateInfo(slot0_1.ladyAnimBaseLayerIndex):IsName(slot1_1) then
		table.insert(slot5, function (slot0)
			slot0_1.nowState = slot1_1
			slot0_1.stateCallback = slot0

			slot0_1.ladyAnimator:CrossFadeInFixedTime(slot1_1, 0.25, slot0_1.ladyAnimBaseLayerIndex)
		end)
		table.insert(slot5, function (slot0)
			slot0_1.nowState = nil
			slot0_1.stateCallback = nil

			slot0()
		end)
	end

	seriesAsync(slot5, slot2)
end

slot0_0.SwitchAnim = function(slot0_1, slot1_1, slot2)
	local slot5
	if tobool(string.find(slot1_1, "^Face_")) then
		slot0_1:PlayFaceAnim(slot1_1, slot2)

		return
	end

	slot0_1.animNameMap = slot0_1.animNameMap or {}
	slot0_1.animNameMap[slot0_1.ladyAnimator.StringToHash(slot1_1)] = slot1_1
	slot5 = {}

	table.insert(slot5, function (slot0)
		slot0_1.nowState = slot1_1
		slot0_1.stateCallback = slot0

		slot0_1.ladyAnimator:PlayInFixedTime(slot1_1, slot0_1.ladyAnimBaseLayerIndex)
	end)
	table.insert(slot5, function (slot0)
		slot0_1.nowState = nil
		slot0_1.stateCallback = nil

		slot0()
	end)
	seriesAsync(slot5, slot2)
end

slot0_0.PlayFaceAnim = function(slot0, slot1, slot2)
	slot0.ladyAnimator:CrossFadeInFixedTime(slot1, 0.2, slot0.ladyAnimFaceLayerIndex)
	existCall(slot2)
end

slot0_0.SetARUIActive = function(slot0, slot1)
	setActive(slot0.backBtn, slot1)
	setActive(slot0.menuListTF, slot1)
	setActive(slot0.tipTextTF, slot1)
end

slot0_0.SetARUIActiveWhenInit = function(slot0, slot1)
	setActive(slot0.resetBtn, false)
end

slot0_0.ResetCharPos = function(slot0)
	if slot0.ARCheck then
		slot0.lady.localPosition = Vector3.zero
		slot0.lady.localRotation = Vector3(0, 180, 0)
	else
		slot0.lady.localPosition = Vector3(0, 0, 2)
		slot0.lady.localRotation = Vector3(0, 180, 0)
	end
end

slot0_0.didEnter = function(slot0)
	slot0:emit(Dorm3dARMediator.IN_ITAR_PHOTO)
end

slot0_0.SetARLite = function(slot0, slot1)
	slot0.ARState = slot1
	slot0.ARCheck = table.contains(slot0_0.AR_PASS_CODE, slot1)

	if GraphApiHelper.IsUsingVulkan() then
		slot0.ARCheck = false

		warning("ar not allow on vulkan.")
	end
end

slot0_0.InitARPlane = function(slot0)
	slot0._initState = true

	if slot0.lady then
		setActive(slot0.lady, false)
	end

	slot0:SetARUIActiveWhenInit(false)
	SetActive(GameObject.Find("AR"), slot0.ARCheck)
	SetActive(GameObject.Find("FakeAR"), not slot0.ARCheck)

	if slot0.ARCheck then
		originalPrint("AR CHECK SUCCESS, INIT AR")
		slot0.aiHelperSC:Init()
		slot0:emit(Dorm3dARMediator.INIT_AR_PLANE)
	else
		originalPrint("AR CHECK FAIL")
		slot0:InitARFinish()
		slot0:EnabledDrag()
	end

	if PLATFORM == PLATFORM_WINDOWSEDITOR then
		slot0:InitARFinish()
	end
end

slot0_0.Reset = function(slot0)
	slot0._initState = true

	if slot0.lady then
		setActive(slot0.lady, false)
	end

	slot0:SetARUIActiveWhenInit(false)

	if slot0.ARCheck then
		slot0.aiHelperSC:ResetAll()
	end
end

slot0_0.InitARFinish = function(slot0)
	setActive(slot0.tipsLabel, false)
	slot0:emit(Dorm3dARMediator.AR_INIT_FINISH)
	slot0:InitCharacter(slot0.contextData.groupId)

	if slot0.ARCheck then
		slot0.lady:SetParent(GameObject.Find("Tpl(Clone)").transform)
	else
		slot0.lady:SetParent(slot0.tpl)
	end

	slot0:ResetCharPos()
	slot0:SetARUIActiveWhenInit(true)

	slot0._initState = false
end

slot0_0.willExit = function(slot0)
	local slot1, slot2, slot3
	slot0.dormLoader:Dispose()

	slot0.hxHelper = nil

	if slot0.ARCheck then
		slot0.aiHelperSC:ResetAll()
		slot0.aiHelperSC:Destroy()
	end

	slot1 = GameObject.Find("Tpl(Clone)")

	if slot1 then
		Destroy(slot1)
	end

	slot2, slot3 = unpack(string.split(slot1_0, "|"))

	SceneOpMgr.Inst:UnloadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot3 .. "/" .. slot2 .. "_scene"), slot2)

	if slot0.luHandle then
		LateUpdateBeat:RemoveListener(slot0.luHandle)
	end
end

slot0_0.findUI = function(slot0)
	slot0.backBtn = slot0._tf:Find("BackBtn")
	slot0.menuListTF = slot0._tf:Find("MenuList")
	slot0.initARBtn = slot0.menuListTF:Find("InitARBtn")
	slot0.resetBtn = slot0.menuListTF:Find("ResetBtn")
	slot0.tipTextTF = slot0._tf:Find("TipText")
	slot0.tipsLabel = slot0.tipTextTF:Find("tipsText")
	slot0.tipsText = slot0.tipTextTF:Find("tipsText/text")

	setActive(slot0.tipsLabel, false)

	slot0.fakeARCanvas = GameObject.Find("FakeAR/Main Camera/ARCanvas").transform

	setSizeDelta(slot0.fakeARCanvas, Vector2(Screen.width, Screen.height))

	slot0.fakeARCamera = GameObject.Find("FakeAR/Main Camera"):GetComponent("Camera")
	slot0.drag = slot0._tf:Find("drag")
	slot0.aiHelperSC = GetComponent(GameObject.Find("ARScriptHandle"), "ARHelper")
	slot0.aiHelperSC.tplPrefab = GameObject.Find("Tpl")
	slot0.tpl = GameObject.Find("Tpl").transform
	slot0.holyLightRoot = slot0._tf:Find("HolyLightRoot")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		slot0_1:Reset()
	end, SFX_PANEL)

	slot0_1.aiHelperSC.planeCountCB = function(slot0, slot1)
		if not (slot0 > 0) then
			setActive(slot0_1.tipsLabel, true)
			setText(slot0_1.tipsText, i18n("AR_plane_check"))
		elseif not slot1 then
			setActive(slot0_1.tipsLabel, true)
			setText(slot0_1.tipsText, i18n("AR_plane_long_press_to_summon"))
		elseif slot0_1._initState then
			slot0_1:InitARFinish()
		end
	end

	slot0_1.aiHelperSC.distanceCB = function(slot0)
		if slot0 < 0.3 then
			slot0_1.distanceFlag = true

			setActive(slot0_1.lady, false)
			setActive(slot0_1.tipsLabel, true)
			setText(slot0_1.tipsText, i18n("AR_plane_distance_near"))
		elseif slot0_1.distanceFlag then
			setActive(slot0_1.tipsLabel, false)
			setActive(slot0_1.lady, true)

			slot0_1.distanceFlag = false
		end
	end

	slot0_1.aiHelperSC.insPrefabFailCB = function()
		warning("距离过近，呼出角色失败")
		pg.TipsMgr.GetInstance():ShowTips(i18n("AR_plane_summon_fail_by_near"))
	end

	slot0_1.aiHelperSC.insPrefabSuccCB = function()
		setActive(slot0_1.tipsLabel, false)
		pg.TipsMgr.GetInstance():ShowTips(i18n("AR_plane_summon_success"))
		slot0_1.aiHelperSC:StopPlaneCheck()
	end
end

slot0_0.EnabledDrag = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot4_1, slot6_1
	slot0_1.lady.localScale = Vector3(5, 5, 5)
	slot1 = LuaHelper.GetWorldCorners(slot0_1._tf:GetComponent("RectTransform"))
	slot2 = slot1[2].x - slot1[0].x
	slot3 = slot1[2].y - slot1[0].y
	slot0_1.widthRate = slot2 / pg.CameraFixMgr.GetInstance().actualWidth
	slot0_1.heightRate = slot3 / pg.CameraFixMgr.GetInstance().actualHeight
	slot0_1.halfWidth = slot2 / 2
	slot0_1.halfHeight = slot3 / 2
	slot0_1.isEnableDrag = true
	slot4_1 = slot0_1.drag.gameObject

	GetOrAddComponent(slot4_1, typeof(Button))

	slot0_1.zoom = GetOrAddComponent(slot0_1._tf, typeof(PinchZoom))
	slot0_1.zoom.enabled = true
	slot5 = GetOrAddComponent(slot4_1, typeof(EventTriggerListener))
	slot6_1 = Vector3(0, 0, 0)

	slot5:AddBeginDragFunc(function (slot0, slot1)
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot0_1.zoom.processing then
			return
		end

		setButtonEnabled(slot4_1, false)

		if Input.touchCount > 1 then
			return
		end

		slot6_1 = slot0_1.drag.localPosition - slot0_0.Screen2Local(slot4_1.transform.parent, slot1.position)
	end)
	slot5:AddDragFunc(function (slot0, slot1)
		local slot2
		if Application.isEditor and Input.GetMouseButton(2) then
			return
		end

		if slot0_1.zoom.processing then
			return
		end

		if Input.touchCount > 1 then
			return
		end

		slot2 = slot0_0.Screen2Local(slot4_1.transform.parent, slot1.position)
		slot0_1.drag.localPosition = Vector3(slot2.x, slot2.y, 0) + slot6_1
		slot0_1.tpl.localPosition = slot0_1:GetUI2Char(slot1.position)
	end)
	slot5:AddDragEndFunc(function ()
		setButtonEnabled(slot4_1, true)
	end)

	slot5.enabled = true
	Input.multiTouchEnabled = true
	slot0_1.fakeARCamera.orthographicSize = 8
	slot0_1.fakeARCamera.orthographic = true
	slot0_1.luHandle = LateUpdateBeat:CreateListener(function ()
		local slot0
		if slot0_1.zoom.processing then
			slot0 = slot0_1.drag.localScale.x
			slot0_1.tpl.localScale = Vector3(slot0, slot0, slot0)
		end
	end, slot0_1)

	LateUpdateBeat:AddListener(slot0_1.luHandle)
end

slot0_0.GetUI2Char = function(slot0, slot1)
	return Vector3(slot0.widthRate * slot1.x - slot0.halfWidth, slot0.heightRate * slot1.y - slot0.halfHeight, 2)
end

slot0_0.Screen2Local = function(slot0, slot1)
	slot4 = LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))

	return Vector3(slot4.x, slot4.y, 0)
end

return slot0_0
