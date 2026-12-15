local slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot0_0.LayerWeightMgr = singletonClass("LayerWeightMgr")
slot1_0 = slot0_0.LayerWeightMgr
slot1_0.DEBUG = false
slot1_0.ADAPT_TAG = "(Adapt)"
slot1_0.RECYCLE_ADAPT_TAG = "recycleAdapt"

slot1_0.Init = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.baseParent = tf(GameObject.Find("UICamera/Canvas"))
	slot0_1.uiMain = slot0_1.baseParent:Find("UIMain")
	slot0_1.uiOrigin = tf(instantiate(slot0_1.uiMain, slot0_1.baseParent, false))
	slot0_1.uiOrigin.name = "UIOrigin"
	slot2 = GetOrAddComponent(slot0_1.uiOrigin, typeof(Canvas))
	slot2.overrideSorting = true
	slot2.sortingOrder = 200

	GetOrAddComponent(slot0_1.uiOrigin, typeof(GraphicRaycaster))

	slot0_1.lvCamera = GetOrAddComponent(GameObject.Find("LevelCamera"), typeof(Camera))
	slot0_1.lvParent = tf(slot0_1.lvCamera):Find("Canvas")
	slot0_1.lvOrigin = tf(instantiate(slot0_1.uiOrigin, slot0_1.lvParent, false))
	slot0_1.lvOrigin.name = "LevelOrigin"
	GetOrAddComponent(slot0_1.lvOrigin, typeof(Canvas)).sortingOrder = 5000
	slot0_1.adaptPool = {}
	slot3 = rtf(GameObject.Find("OverlayCamera/Overlay"))
	slot0_1.OverlayMain = slot3:Find("UIMain")
	slot0_1.OverlayAdapt = slot3:Find("UIAdapt")
	slot0_1.OverlayTop = slot3:Find("UIOverlay")
	slot0_1.groupWeightDic = setmetatable({}, {
		__index = function (slot0, slot1)
			if slot1 == LayerWeightConst.GROUP_TOP then
				return slot0[slot0_1.groupStack[#slot0_1.groupStack]] + 1
			else
				return 0
			end
		end
	})
	slot0_1.groupStack = {}
	slot0_1.storeUIs = {}

	existCall(slot1)
end

slot1_0.RegisterGroupWeight = function(slot0, slot1)
	if slot0.groupWeightDic[slot1] > 0 then
		return
	end

	slot0.groupWeightDic[slot1] = slot0.groupWeightDic[LayerWeightConst.GROUP_TOP]

	table.insert(slot0.groupStack, slot1)
end

slot1_0.RemoveGroupWeight = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.storeUIs) do
		if slot6.groupName == slot1 then
			return
		end
	end

	slot0.groupWeightDic[slot1] = nil

	table.removebyvalue(slot0.groupStack, slot1)
end

slot1_0.CreateRefreshHandler = function(slot0)
	if not slot0.luHandle then
		slot0:Log("CreateRefreshHandler")

		slot0.luHandle = LateUpdateBeat:CreateListener(slot0.Refresh, slot0)

		LateUpdateBeat:AddListener(slot0.luHandle)
	end
end

slot1_0.ClearRefreshHandler = function(slot0)
	if slot0.luHandle then
		LateUpdateBeat:RemoveListener(slot0.luHandle)

		slot0.luHandle = nil
	end
end

slot1_0.Refresh = function(slot0)
	slot0:LayerSortHandler()
	slot0:ClearRefreshHandler()
end

slot1_0.Add2Overlay = function(slot0, slot1, slot2)
	local slot3, slot4
	slot2.ui = slot1
	slot2.type = slot2.type
	slot2.pbList = slot2.pbList or {}
	slot2.overlayType = slot2.overlayType or LayerWeightConst.OVERLAY_UI_MAIN
	slot2.groupName = slot2.groupName or LayerWeightConst.GROUP_TOP
	slot2.groupDelta = slot2.groupDelta or 0

	if not slot2.blurCamList then
		if slot2.globalBlur or #slot2.pbList > 0 then
			slot2.blurCamList = {
				slot0_0.UIMgr.CameraLevel,
				slot0_0.UIMgr.CameraUI
			}
		else
			slot2.blurCamList = {}
		end
	end

	slot3 = slot2.type

	assert(slot3 and LayerWeightConst.TYPE_DIC[slot3])
	slot0:Log("ui：" .. slot1.gameObject.name .. " 加入了ui层级管理, groupName:" .. slot2.groupName)

	slot4 = slot0:DelList(slot1)

	table.insert(slot0.storeUIs, slot2)
	slot0:CreateRefreshHandler()

	if slot2.force then
		slot0:Refresh()
	end
end

slot1_0.DelFromOverlay = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0:Log("ui：" .. slot1.gameObject.name .. " 去除了ui层级管理")

	slot3 = slot0:DelList(slot1)

	if slot3 ~= nil then
		slot4 = slot3.ui
		slot5 = slot0:GetAdaptObjFromUI(slot4) or slot4

		slot0:CheckRecycleAdaptObj(slot4, slot2)
	end

	slot0:CreateRefreshHandler()
end

slot1_0.DelList = function(slot0, slot1)
	slot2 = nil

	for slot6 = #slot0.storeUIs, 1, -1 do
		if slot0.storeUIs[slot6].ui == slot1 then
			slot2 = slot0.storeUIs[slot6]

			table.remove(slot0.storeUIs, slot6)

			break
		end
	end

	return slot2
end

slot1_0.SortStoreUIs = function(slot0_1)
	slot0_1:Log("-----------------------------------------")
	mergeSort(slot0_1.storeUIs, CompareFuncs({
		function (slot0)
			return slot0_1.groupWeightDic[slot0.groupName]
		end,
		function (slot0)
			return slot0.groupDelta
		end
	}, true))

	for slot4, slot5 in ipairs(slot0_1.storeUIs) do
		slot0_1:Log(slot5.ui.gameObject.name .. "   globalBlur:" .. tostring(slot5.globalBlur))
	end

	slot0_1:Log("-----------------------------------------")
end

slot1_0.LayerSortHandler = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot12, slot13, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot26
	slot0_1:SortStoreUIs()

	slot0_1.indexDic = {}
	slot1, slot2 = nil
	slot3 = {}
	slot4 = false
	slot5 = false
	slot6 = false
	slot7 = {}

	for slot11 = #slot0_1.storeUIs, 1, -1 do
		local slot14_1, slot24_1, slot25_1
		slot12 = slot0_1.storeUIs[slot11]
		slot13 = slot12.ui
		slot14_1 = slot12.parent
		slot15 = slot12.type
		slot16 = slot12.overlayType
		slot17 = slot12.groupName
		slot18 = slot12.globalBlur
		slot19 = slot12.lockGlobalBlur
		slot20 = slot12.staticBlur
		slot21 = slot12.blurCamList
		slot22 = slot12.pbList
		slot23 = slot12.stopTop
		slot2 = slot2 or slot17

		if not slot1 then
			if slot17 ~= slot2 then
				slot1 = slot11 + 1
			elseif slot18 or slot23 or slot2 == LayerWeightConst.GROUP_TOP then
				slot1 = slot11
			end
		end

		slot24_1 = not slot1 or slot1 <= slot11
		slot5 = slot5 or slot19

		if slot24_1 then
			slot4 = slot4 or slot18
			slot6 = slot6 or slot20

			table.insertto(slot7, slot21)

			if #slot22 > 0 then
				table.insertto(slot3, slot22)
			end
		end

		slot25_1 = slot13

		if slot16 == LayerWeightConst.OVERLAY_UI_ADAPT then
			slot25_1 = slot0_1:GetAdaptObjFromUI(slot13) or slot0_1:GetAdaptObj(slot13)
		end

		slot26 = switch(slot15, {
			[LayerWeightConst.UI_TYPE_SUB] = function ()
				if slot24_1 then
					if slot14_1 then
						slot0_1:SetSpecificParent(slot25_1, slot14_1)
					else
						return slot0_1.OverlayMain
					end
				else
					return slot0_1.lvCamera.enabled and slot0_1.lvOrigin or slot0_1.uiOrigin
				end
			end,
			[LayerWeightConst.UI_TYPE_SYSTEM] = function ()
				return slot0_1.uiMain
			end
		}, function ()
			assert(false)
		end)

		if slot26 then
			slot0_1:SetSpecificParent(slot25_1, slot26, 0)
		end
	end

	slot0_1:SequentizationUIIndex()

	if not slot5 then
		slot0_0.UIMgr.GetInstance():SetCameraBlurLock(slot5)
	end

	if not slot4 and #slot3 > 0 then
		slot0_0.UIMgr.GetInstance():PartialBlurTfs(slot3)
	else
		slot0_0.UIMgr.GetInstance():ShutdownPartialBlur()
	end

	for slot11, slot12 in ipairs({
		slot0_0.UIMgr.CameraUI,
		slot0_0.UIMgr.CameraLevel
	}) do
		if slot4 and table.contains(slot7, slot12) then
			slot0_0.UIMgr.GetInstance():BlurCamera(slot12, slot6)
		else
			slot0_0.UIMgr.GetInstance():UnblurCamera(slot12)
		end
	end

	if slot5 then
		slot0_0.UIMgr.GetInstance():SetCameraBlurLock(slot5)
	end
end

slot1_0.SetSpecificParent = function(slot0, slot1, slot2, slot3)
	if slot3 then
		slot0.indexDic[slot2] = slot0.indexDic[slot2] or {}

		table.insert(slot0.indexDic[slot2], slot1)
	else
		slot0:ChangeOriginSortingOrder(slot1, slot2)
		SetParent(slot1, slot2, false)
	end
end

slot1_0.SequentizationUIIndex = function(slot0)
	for slot4, slot5 in pairs(slot0.indexDic) do
		for slot9, slot10 in ipairs(underscore.reverse(slot5)) do
			slot0:ChangeOriginSortingOrder(slot10, slot4)
			SetParent(slot10, slot4, false)

			if slot10:GetSiblingIndex() ~= slot9 - 1 then
				slot10:SetSiblingIndex(slot9 - 1)
			end
		end
	end

	slot0.indexDic = nil
end

slot1_0.GetAdaptObj = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetAdatpObjName(slot1)
	slot3 = nil

	if #slot0.adaptPool > 0 then
		slot3 = table.remove(slot0.adaptPool, #slot0.adaptPool)
		slot3.name = slot2
	else
		slot3 = GameObject.New(slot2, typeof(RectTransform), typeof(NotchAdapt)).transform
	end

	slot3.anchorMin = Vector2.zero
	slot3.anchorMax = Vector2.one
	slot3.pivot = Vector2(0.5, 0.5)
	slot3.offsetMax = Vector2.zero
	slot3.offsetMin = Vector2.zero
	slot3.localPosition = Vector3.zero

	SetActive(slot3, true)
	SetParent(slot1, slot3, false)

	return slot3
end

slot1_0.CheckRecycleAdaptObj = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetAdaptObjFromUI(slot1)

	if slot2 ~= nil then
		slot0:ChangeOriginSortingOrder(slot1, slot2)
		SetParent(slot1, slot2, false)
	end

	if slot3 ~= nil then
		if #slot0.adaptPool < 4 then
			table.insert(slot0.adaptPool, slot3)
			SetParent(slot3, slot0.OverlayAdapt, false)

			slot3.name = slot1_0.RECYCLE_ADAPT_TAG

			SetActive(slot3, false)
		else
			Destroy(slot3)
		end
	end
end

slot1_0.GetAdaptObjFromUI = function(slot0, slot1)
	if slot1.parent ~= nil and slot1.parent.name == slot0:GetAdatpObjName(slot1) then
		return slot1.parent
	end

	return nil
end

slot1_0.GetAdatpObjName = function(slot0, slot1)
	return slot1.name .. slot1_0.ADAPT_TAG
end

slot1_0.GetOriginSortingOrder = function(slot0, slot1)
	return switch(slot1, {
		[slot0.uiOrigin] = function ()
			return 200
		end,
		[slot0.lvOrigin] = function ()
			return 5000
		end
	}, function ()
		return 0
	end)
end

slot1_0.ChangeOriginSortingOrder = function(slot0, slot1, slot2)
	local slot3
	if IsNil(slot1) or slot1.parent == slot2 then
		return
	end

	slot3 = 0 - slot0:GetOriginSortingOrder(slot1.parent)

	if slot2 then
		slot3 = slot3 + slot0:GetOriginSortingOrder(slot2)
	end

	if slot3 ~= 0 then
		WorldConst.ArrayEffectOrder(slot1, slot3)
	end
end

slot1_0.Log = function(slot0, slot1)
	if not slot1_0.DEBUG then
		return
	end

	originalPrint(slot1)
end
