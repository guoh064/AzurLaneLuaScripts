local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
pg = pg or {}
slot0_0 = singletonClass("UIMgr")
pg.UIMgr = slot0_0
slot1_0 = pg
slot0_0._loadPanel = nil
slot0_0.CameraUI = 1
slot0_0.CameraLevel = 2
slot0_0.CameraOverlay = 3
slot0_0.OptimizedBlur = 1
slot0_0.PartialBlur = 2

slot2_0 = function(slot0)
	if slot0 == nil then
		return
	end

	slot0.downsample = 2
	slot0.blurSize = 1
	slot0.blurIteration = 2
end

slot3_0 = function(slot0)
	if slot0 == nil then
		return
	end

	slot0.downsample = 2
	slot0.blurSize = 1
	slot0.blurIteration = 4
end

slot4_0 = function(slot0)
	if slot0 == nil then
		return
	end

	slot0.downsample = 2
	slot0.blurSize = 1
	slot0.blurIteration = 1
end

slot5_0 = function(slot0)
	if slot0 == nil then
		return
	end

	slot0.downsample = 2
	slot0.blurSize = 1
	slot0.blurIteration = 1
end

slot0_0.Init = function(slot0_1, slot1)
	local slot2, slot5
	print("initializing ui manager...")

	slot0_1.mainCamera = GameObject.Find("MainCamera")

	setActive(slot0_1.mainCamera, false)

	slot0_1.mainCameraComp = slot0_1.mainCamera:GetComponent("Camera")
	slot0_1.uiCamera = tf(GameObject.Find("UICamera"))
	slot0_1.uiCameraComp = slot0_1.uiCamera:GetComponent("Camera")
	slot0_1.uiCameraComp.allowMSAA = false
	slot0_1.levelCamera = tf(GameObject.Find("LevelCamera"))
	slot0_1.levelCameraComp = slot0_1.levelCamera:GetComponent("Camera")
	slot0_1.levelCameraComp.allowMSAA = false
	slot0_1.overlayCamera = tf(GameObject.Find("OverlayCamera"))
	slot0_1.overlayCameraComp = slot0_1.overlayCamera:GetComponent("Camera")
	slot0_1.overlayCameraComp.allowMSAA = false
	slot0_1.uiCameraComp = slot0_1.uiCamera:GetComponent("Camera")
	slot0_1.UICanvas = slot0_1.uiCamera:Find("Canvas")
	slot0_1.UIMain = slot0_1.uiCamera:Find("Canvas/UIMain")
	slot0_1.UIOrigin = slot0_1.uiCamera:Find("Canvas/UIOrigin")
	slot0_1.LevelMain = slot0_1.levelCamera:Find("Canvas/UIMain")
	slot0_1.OverlayMain = slot0_1.overlayCamera:Find("Overlay/UIMain")
	slot0_1.OverlayToast = slot0_1.overlayCamera:Find("Overlay/UIOverlay")
	slot0_1.OverlayUITop = slot0_1.overlayCamera:Find("Overlay/UITop")
	slot0_1.OverlayEffect = slot0_1.overlayCamera:Find("Overlay/UIEffect")
	slot0_1._normalUIMain = nil
	slot0_1._cameraBlurPartial = slot0_1.uiCamera:GetComponent("UIPartialBlur")
	slot0_1._levelCameraPartial = slot0_1.levelCamera:GetComponent("UIPartialBlur")
	slot5 = slot0_1.overlayCamera
	slot0_1.cameraBlurs = {
		[slot0_0.CameraUI] = {
			slot0_1.uiCamera:GetComponent("BlurOptimized"),
			slot0_1._cameraBlurPartial
		},
		[slot0_0.CameraLevel] = {
			slot0_1.levelCamera:GetComponent("BlurOptimized"),
			slot0_1._levelCameraPartial
		},
		[slot0_0.CameraOverlay] = {
			slot5:GetComponent("BlurOptimized")
		}
	}
	slot2 = DevicePerformanceUtil.GetDeviceLevel()

	for slot6, slot7 in ipairs(slot0_1.cameraBlurs) do
		if slot2 == DevicePerformanceLevel.Low then
			slot4_0(slot7[slot0_0.OptimizedBlur])
			slot5_0(slot7[slot0_0.PartialBlur])
		else
			slot2_0(slot7[slot0_0.OptimizedBlur])
			slot3_0(slot7[slot0_0.PartialBlur])
		end
	end

	slot0_1.defaultMaterial = Material.New(Shader.Find("UI/Default"))
	slot0_1.partialBlurMaterial = Material.New(Shader.Find("UI/PartialBlur"))
	slot0_1._debugPanel = DebugPanel.New()

	setActive(slot0_1.uiCamera, false)
	seriesAsync({
		function (slot0)
			setActive(slot0_1.uiCamera, true)

			slot0_1._loadPanel = LoadingPanel.New(slot0)
		end
	}, slot1)
end

slot0_0.Loading = function(slot0, slot1)
	slot0._loadPanel:appendInfo(slot1)
end

slot0_0.LoadingOn = function(slot0, slot1)
	slot0._loadPanel:on(slot1)
end

slot0_0.displayLoadingBG = function(slot0, slot1)
	if tobool(slot0.showBG) == slot1 then
		return
	end

	slot0._loadPanel:displayBG(slot1)

	slot0.showBG = slot1

	if slot0.showBG then
		slot1_0.UIMgr.GetInstance():LoadingOn()
	else
		slot1_0.UIMgr.GetInstance():LoadingOff()
	end
end

slot0_0.LoadingOff = function(slot0)
	slot0._loadPanel:off()
end

slot0_0.OnLoading = function(slot0)
	return slot0._loadPanel:onLoading()
end

slot0_0.LoadingRetainCount = function(slot0)
	return slot0._loadPanel:getRetainCount()
end

slot0_0.AddDebugButton = function(slot0, slot1, slot2)
	slot0._debugPanel:addCustomBtn(slot1, slot2)
end

slot0_0.AddWorldTestButton = function(slot0_1, slot1, slot2_1)
	slot0_1._debugPanel:addCustomBtn(slot1, function ()
		slot0_1._debugPanel:hidePanel()
		slot2_1()
	end)
end

slot0_0._maxbianjie = 50
slot0_0._maxbianjieInv = 0.02
slot0_0._maxbianjieSqr = 2500
slot0_0._followRange = 0
slot0_0._stick = nil
slot0_0._areaImg = nil
slot0_0._stickImg = nil
slot0_0._stickCom = nil
slot0_0._normalColor = Color(255, 255, 255, 1)
slot0_0._darkColor = Color(255, 255, 255, 0.5)
slot0_0._firstPos = Vector3.zero

slot0_0.AttachStickOb = function(slot0_1, slot1)
	local slot2
	slot0_1.hrz = 0
	slot0_1.vtc = 0
	slot0_1.fingerId = -1

	print(slot1)

	slot2 = slot1:Find("Area")

	print(slot2)

	slot0_1._stick = slot2:Find("Stick")

	print(slot0_1._stick)

	slot0_1._areaImg = slot2:GetComponent(typeof(Image))
	slot0_1._stickImg = slot0_1._stick:GetComponent(typeof(Image))
	slot0_1._stickCom = slot1:GetComponent(typeof(StickController))
	slot0_1._stickCom.StickBorderRate = 1

	slot0_1._stickCom:SetStickFunc(function (slot0, slot1)
		slot0_1:UpdateStick(slot0, slot1)
	end)

	slot0_1._firstPos = slot2.localPosition
	slot0_1.vtc = 0
	slot0_1._stickTailPS = slot0_1._stick:Find("tailGizmos")

	slot0_1:SetActive(true)
end

slot0_0.SetActive = function(slot0, slot1)
	slot0._stickActive = slot1
end

slot0_0.Marching = function(slot0_1)
	local slot1_1
	slot1_1 = ys.Battle.BattleConfig

	LeanTween.value(go(slot0_1._stick), 0, 0.625, 1.8):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.hrz = slot1_1.START_SPEED_CONST_B * (slot0 - slot1_1.START_SPEED_CONST_A) * (slot0 - slot1_1.START_SPEED_CONST_A)
	end)):setOnComplete(System.Action(function ()
		slot0_1.hrz = 0
	end))
end

slot0_0.UpdateStick = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	if not slot0._stickActive then
		return
	end

	if slot0._stickTailPS then
		if slot2 == -1 then
			if slot2 ~= slot0.fingerId then
				setActive(slot0._stickTailPS, false)
			end
		elseif slot2 >= 0 and slot2 ~= slot0.fingerId then
			setActive(slot0._stickTailPS, true)
		end
	end

	if slot2 == -2 then
		slot0:SetOutput(slot1.x, slot1.y, -2)

		return
	elseif slot2 == -1 then
		slot0:SetOutput(0, 0, slot2)

		return
	end

	slot3 = slot1
	slot3.z = 0
	slot4 = slot3:SqrMagnitude()

	if slot0._maxbianjieSqr < slot4 then
		slot3 = slot3 / math.sqrt(slot4)
		slot5 = slot3 * slot0._maxbianjie

		if slot1 - slot5 ~= slot0._firstPos then
			slot6 = slot0._firstPos
		end

		slot0._stick.localPosition = slot5

		slot0:SetOutput(slot3.x, slot3.y, slot2)
	else
		slot0._stick.localPosition = slot1

		slot0:SetOutput(slot3.x * slot0._maxbianjieInv, slot3.y * slot0._maxbianjieInv, slot2)
	end
end

slot0_0.SetStickPosition = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = slot1 * slot1 + slot2 * slot2

	if slot4 > 1 then
		slot5 = math.sqrt(slot4)
		slot1 = slot1 / slot5
		slot2 = slot2 / slot5
	end

	slot5 = Vector3(slot1 * slot0._maxbianjie, slot2 * slot0._maxbianjie, 0)

	if slot3 then
		slot5 = Vector3.MoveTowards(slot0._stick.localPosition, slot5, slot3 * slot0._maxbianjie)
	end

	slot0._stick.localPosition = slot5
	slot6 = slot5:SqrMagnitude() > 0
	slot7 = slot6 and slot0_0._normalColor
	slot7 = slot7 or slot0_0._darkColor

	if slot0._areaImg then
		slot0._areaImg.color = slot7
	end

	if slot0._stickImg then
		slot0._stickImg.color = slot7
	end

	if slot0._stickTailPS then
		setActive(slot0._stickTailPS, slot6)
	end
end

slot0_0.SetOutput = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0.hrz = slot1
	slot0.vtc = slot2
	slot4 = (slot3 >= 0 and 1 or 0) - (slot0.fingerId >= 0 and 1 or 0)

	if slot4 ~= 0 and slot0._areaImg and slot0._stickImg then
		slot0._areaImg.color = slot4 > 0 and slot0_0._normalColor or slot0_0._darkColor
		slot0._stickImg.color = slot4 > 0 and slot0_0._normalColor or slot0_0._darkColor
	end

	if slot3 < 0 then
		slot0._stick.localPosition = Vector3.zero
	end

	slot0.fingerId = slot3
end

slot0_0.ClearStick = function(slot0)
	slot0._stick.localPosition = Vector3.zero

	slot0._stickCom:ClearStickFunc()

	slot0._stick = nil
	slot0._areaImg = nil
	slot0._stickImg = nil
	slot0._stickCom = nil
end

slot0_0.OverlayPanel = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot2.type = LayerWeightConst.UI_TYPE_SUB

	slot1_0.LayerWeightMgr.GetInstance():Add2Overlay(slot1, slot2)
end

slot0_0.BlurPanel = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot2.type = LayerWeightConst.UI_TYPE_SUB
	slot2.globalBlur = true

	slot1_0.LayerWeightMgr.GetInstance():Add2Overlay(slot1, slot2)
end

slot0_0.UnOverlayPanel = function(slot0, slot1, slot2)
	slot1_0.LayerWeightMgr.GetInstance():DelFromOverlay(slot1, slot2 or slot0.UIMain)
end

slot0_0.PartialBlurTfs = function(slot0, slot1)
	slot0:UpdatePBList(slot1)

	if slot0.levelCameraComp.enabled then
		slot0:UpdatePBEnable(true, slot0.cameraBlurs[slot0_0.CameraLevel])
		slot0:UpdatePBEnable(false, slot0.cameraBlurs[slot0_0.CameraUI])
	else
		slot0:UpdatePBEnable(false, slot0.cameraBlurs[slot0_0.CameraLevel])
		slot0:UpdatePBEnable(true, slot0.cameraBlurs[slot0_0.CameraUI])
	end
end

slot0_0.ShutdownPartialBlur = function(slot0)
	slot0:UpdatePBList({})
	slot0:UpdatePBEnable(false, slot0.cameraBlurs[slot0_0.CameraLevel])
	slot0:UpdatePBEnable(false, slot0.cameraBlurs[slot0_0.CameraUI])
end

slot6_0 = {}

slot0_0.UpdatePBList = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot6_0) do
		if not IsNil(slot5) then
			slot5.material = slot6
		end

		slot6_0[slot5] = nil
	end

	slot6_0 = {}

	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot6:GetComponent(typeof(Image))

		assert(slot7, "mask should be an image.")

		slot6_0[slot7] = slot7.material
		slot7.material = slot0.partialBlurMaterial
	end
end

slot0_0.UpdatePBEnable = function(slot0, slot1, slot2)
	slot2[slot0_0.PartialBlur].enabled = slot1
end

slot7_0 = nil

slot0_0.TempOverlayPanelPB = function(slot0, slot1, slot2_1)
	local slot3
	slot0:OverlayPanel(slot1, setmetatable({}, {
		__index = function (slot0, slot1)
			if slot1 == "pbList" then
				return nil
			end

			return slot2_1[slot1]
		end
	}))

	slot3 = slot2_1.baseCamera
	slot7_0 = {
		slot3:GetComponent("BlurOptimized"),
		slot3:GetComponent("UIPartialBlur")
	}

	if DevicePerformanceUtil.GetDeviceLevel() == DevicePerformanceLevel.Low then
		slot4_0(slot7_0[slot0_0.OptimizedBlur])
		slot5_0(slot7_0[slot0_0.PartialBlur])
	else
		slot2_0(slot7_0[slot0_0.OptimizedBlur])
		slot3_0(slot7_0[slot0_0.PartialBlur])
	end

	slot7_0[slot0_0.PartialBlur].maskCam = slot0.overlayCamera:GetComponent("Camera")

	slot0:UpdateOtherPBList(slot2_1.pbList)
	slot0:UpdatePBEnable(true, slot7_0)
end

slot0_0.TempUnOverlayPanelPB = function(slot0, slot1, slot2)
	slot0:UpdateOtherPBList({})
	slot0:UpdatePBEnable(false, slot7_0)

	slot7_0 = nil

	slot0:UnOverlayPanel(slot1, slot2)
end

slot8_0 = {}

slot0_0.UpdateOtherPBList = function(slot0, slot1)
	local slot2, slot3, slot7
	for slot5, slot6 in pairs(slot8_0) do
		slot5.material = slot6
	end

	slot8_0 = {}
	slot2 = ipairs
	slot3 = slot1 or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = slot6:GetComponent(typeof(Image))

		assert(slot7, "mask should be an image.")

		slot8_0[slot7] = slot7.material
		slot7.material = slot0.partialBlurMaterial
	end
end

slot0_0.BlurCamera = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot0.camLockStatus then
		return
	end

	slot4 = slot0.cameraBlurs[slot1][slot0_0.OptimizedBlur]

	if not slot2 and slot4.enabled and slot4.staticBlur then
		slot4.enabled = false
	end

	slot4.enabled = true
	slot4.staticBlur = tobool(slot2)
end

slot0_0.UnblurCamera = function(slot0, slot1, slot2)
	if slot0.camLockStatus then
		return
	end

	slot0.cameraBlurs[slot1][slot0_0.OptimizedBlur].enabled = false
end

slot0_0.SetCameraBlurLock = function(slot0, slot1)
	slot0.camLockStatus = slot1
end

slot0_0.SetMainCamBlurTexture = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	slot2 = slot0.mainCamera:GetComponent(typeof(Camera))
	slot4 = typeof("UnityEngine.RenderTexture")
	slot3 = ReflectionHelp.RefCallStaticMethod(slot4, "GetTemporary", {
		typeof("System.Int32"),
		typeof("System.Int32"),
		typeof("System.Int32")
	}, {
		Screen.width,
		Screen.height,
		0
	})
	slot2.targetTexture = slot3

	slot2:Render()

	slot4 = slot1_0.ShaderMgr.GetInstance():BlurTexture(slot3)
	slot2.targetTexture = nil
	slot6 = typeof("UnityEngine.RenderTexture")

	ReflectionHelp.RefCallStaticMethod(slot6, "ReleaseTemporary", {
		typeof("UnityEngine.RenderTexture")
	}, {
		slot3
	})

	slot1.uvRect = slot2.rect
	slot1.texture = slot4

	return slot4
end

slot0_0.GetMainCamera = function(slot0)
	return slot0.mainCamera
end
