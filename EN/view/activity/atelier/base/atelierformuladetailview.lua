local slot0, slot1_0
slot0 = class("AtelierFormulaDetailView", import("view.base.BasePanel"))

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2
	slot0.bundleName = slot2.bundleName
	slot0.commonBundleName = slot2.commonBundleName

	slot0:attach(slot2)
	slot0:Init()
	slot0:InitStr()

	slot0.layerFormulaDescriptionPanel = slot0._tf:Find("Overlay/Description")

	slot0:InitCustom()
end

slot0.InitCustom = function(slot0)
	slot0.atelierFormulaOverlayView = AtelierFormulaOverlayView.New(slot0.layerFormulaDescriptionPanel, slot0._parentClass)
end

slot0.Init = function(slot0)
	slot0.viewContent = slot0._parentClass.scrollView:Find("Content")

	setActive(slot0._go, false)
end

slot0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1

	slot0.atelierFormulaOverlayView:SetContextData(slot1)
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0.atelierFormulaOverlayView:SetActivity(slot1)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("Composite"), function ()
		slot0_1:OnClickComposite()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("AutoFill"), function ()
		slot0_1:OnClickAutoFill()
	end, SFX_PANEL)
	slot0_1.atelierFormulaOverlayView:didEnter()
end

slot0.Show = function(slot0_1, slot1)
	local slot4, slot2_1
	setActive(slot0_1._go, true)
	slot0_1.atelierFormulaOverlayView:RefreshFormulaInfo(slot1)

	slot0_1.unLockLayerIndex = 1

	if not slot0_1.nodePools then
		slot4 = slot0_1._tf
		slot4 = slot0_1._tf
		slot4 = slot0_1._tf
		slot4 = slot0_1._tf
		slot0_1.nodePools = {
			circle = PoolUtil.New(slot4:Find("CircleNode").gameObject, 100),
			hexagon = PoolUtil.New(slot4:Find("HexagonNode").gameObject, 100),
			anyHexagon = PoolUtil.New(slot4:Find("AnyHexagonNode").gameObject, 100),
			doubleHexagon = PoolUtil.New(slot4:Find("DoubleHexagonNode").gameObject, 100)
		}

		table.Foreach(slot0_1.nodePools, function (slot0, slot1)
			setActive(slot1.prefab, false)
		end)
	end

	slot0_1.pluralRoot = slot0_1.pluralRoot or pg.PoolMgr.GetInstance().root
	slot0_1.nodeList = slot0_1.nodeList or {}

	_.each(slot0_1.nodeList, function (slot0)
		local slot2
		slot2 = tf(slot0.GO)

		SetComponentEnabled(slot2:Find("Item"), typeof(Image), false)
		slot0_1._parentClass._loader:RemoveInst(slot2:Find("Ring"))
		slot0_1:CleanNodeLinks(slot0)
		slot0_1._parentClass._loader:RemoveInst(slot2)

		if not slot0_1.nodePools[slot0_1.poolNames[slot0.Data:GetType()]]:Enqueue(go(slot0.GO)) then
			setParent(go(slot0.GO), slot0_1.pluralRoot)
			setActive(go(slot0.GO), false)
		end
	end)
	table.clean(slot0_1.nodeList)
	setAnchoredPosition(slot0_1.viewContent, Vector2.zero)

	slot2_1 = 0

	_.each(slot1:GetCircleList(), function (slot0)
		local slot1, slot2
		slot1 = AtelierFormulaCircle.New({
			configId = slot0
		})
		slot2 = slot0_1.nodePools[slot0_1.poolNames[slot1:GetType()]]:Dequeue()
		slot2.name = slot0

		setActive(slot2, true)
		setParent(tf(slot2), slot0_1.viewContent)

		slot2_1 = slot2_1 + 1

		table.insert(slot0_1.nodeList, {
			Change = true,
			ID = slot2_1,
			Data = slot1,
			GO = slot2
		})
	end)
	slot0_1:InitNodeLayer()
	slot0_1:SetCirclePanel()
	slot0_1:UpdateFormulaDetail()
end

slot0.OnClickComposite = function(slot0)
	if not _.all(slot0.nodeList, function (slot0)
		return slot0.Instance
	end) then
		slot0._parentClass:ShowMaterialsPreview()

		return
	end

	if not slot0.activity:GetFormulas()[slot0.contextData.formulaId]:IsAvaliable() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

		return
	end

	slot0._parentClass:ShowCompositeConfirmWindow(slot0.nodeList)
end

slot0.OnClickAutoFill = function(slot0_1)
	local slot1_1
	slot0_1.temps = {}
	slot1_1 = {}

	_.each(slot0_1.nodeList, function (slot0)
		local slot1
		slot1 = slot0.Instance

		if slot1 then
			slot0_1:UseMat(slot1)
		else
			table.insert(slot1_1, slot0)
		end
	end)

	if #slot1_1 <= 0 then
		return
	end

	slot0_1:AutoFillAllNode(slot1_1)
end

slot0.UseMat = function(slot0, slot1)
	local slot2
	slot2 = slot0.temps[slot1:GetConfigID()]
	slot2 = slot2 or Clone(slot0.activity:GetItems()[slot1:GetConfigID()])
	slot2.count = slot2.count - 1
	slot0.temps[slot1:GetConfigID()] = slot2
end

slot0.FillNode = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5, slot4_1
	slot3 = {}

	table.insert(slot3, function (slot0)
		slot0_1:FillNodeAndPlayAnim(slot1_1, AtelierMaterial.New({
			count = 1,
			configId = slot2_1:GetConfigID()
		}), slot0, true)
	end)

	slot4_1 = slot0_1.unLockLayerIndex
	slot5 = _.select(slot0_1.nodeLayer[slot4_1], function (slot0)
		return slot0_1.nodeList[slot0].Instance == nil
	end)

	if slot4_1 < #slot0_1.nodeLayer and #slot5 == 1 and slot5[1] == slot1_1.ID then
		table.insert(slot3, function (slot0)
			slot0_1:DisPlayUnlockEffect(slot4_1 + 1, slot0)
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1:UpdateFormulaDetail()
		slot0()
	end)
	seriesAsync(slot3)
end

slot0.AutoFillAllNode = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot16, slot18, slot24
	slot2 = {}
	slot3 = false

	for slot7_1, slot8 in ipairs(slot0_1.nodeLayer) do
		slot9 = {}

		for slot13, slot14 in ipairs(slot8) do
			local slot15_1
			slot15_1 = slot0_1.nodeList[slot14]

			if not slot15_1 or slot15_1.Instance == nil then
				table.insert(slot9, slot15_1)
			end
		end

		if #slot9 > 0 then
			local slot10_1
			slot10_1 = false

			if slot7_1 == 1 then
				for slot14, slot15_1 in ipairs(slot9) do
					local slot17_1
					slot16 = slot15_1.Data
					slot17_1 = slot16:GetLimitItemID()

					if slot17_1 ~= 0 then
						slot18 = slot0_1.temps[slot17_1]
						slot18 = slot18 or slot0_1.activity:GetItems()[slot17_1]

						if slot18 and slot18.count > 0 then
							slot0_1:UseMat(slot18)
							table.insert(slot2, function (slot0)
								slot0_1:FillNodeAndPlayAnim(slot15_1, AtelierMaterial.New({
									count = 1,
									configId = slot17_1
								}), slot0, true)
							end)
						else
							slot10_1 = true
						end
					else
						slot18 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]

						for slot22, slot23 in ipairs(slot0_1.circleTypeList) do
							if slot16:GetType() == slot23 then
								slot24 = false

								for slot28, slot29 in ipairs(pg.activity_ryza_item.all) do
									local slot30_1
									slot30_1 = slot0_1.temps[slot29]
									slot30_1 = slot30_1 or slot0_1.activity:GetItems()[slot29]

									if slot30_1 and slot30_1.count > 0 and slot30_1:IsNormal() and slot16:CanUseMaterial(slot30_1, slot18, slot0_1.contextData.versionIndex) then
										slot0_1:UseMat(slot30_1)
										table.insert(slot2, function (slot0)
											slot0_1:FillNodeAndPlayAnim(slot15_1, AtelierMaterial.New({
												count = 1,
												configId = slot30_1:GetConfigID()
											}), slot0, true)
										end)

										slot24 = true

										break
									end
								end

								if not slot24 then
									slot10_1 = true
								end
							end
						end
					end
				end
			else
				local slot11_1, slot12_1
				table.insert(slot2, function (slot0)
					slot0_1._parentClass:PlaySoundEffect(slot0_1._parentClass.soundStr.formulaDetail)
					slot0()
				end)

				slot11_1 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
				slot12_1 = {}

				for slot16, slot17_1 in ipairs(slot0_1.circleTypeList) do
					_.each(slot9, function (slot0_2)
						local slot1, slot2, slot9
						slot1 = slot0_2.Data

						if slot1:GetType() == slot17_1 then
							slot2 = false

							for slot6, slot7 in ipairs(pg.activity_ryza_item.all) do
								local slot8_2
								slot8_2 = slot0_1.temps[slot7]
								slot8_2 = slot8_2 or slot0_1.activity:GetItems()[slot7]

								if slot8_2 and slot8_2.count > 0 and slot8_2:IsNormal() and slot1:CanUseMaterial(slot8_2, slot11_1, slot0_1.contextData.versionIndex) then
									slot9 = slot0_1

									slot9:UseMat(slot8_2)
									table.insert(slot12_1, function ()
										slot0_1:FillNodeAndPlayAnim(slot0_2, AtelierMaterial.New({
											count = 1,
											configId = slot8_2:GetConfigID()
										}), true)
									end)

									slot2 = true

									break
								end
							end

							if not slot2 then
								slot10_1 = true
							end
						end
					end)
				end

				if #slot12_1 > 0 then
					table.insert(slot2, function (slot0_2)
						local slot1
						for slot4, slot5 in ipairs(slot12_1) do
							slot5()
						end

						slot1 = slot0_1._parentClass

						slot1:managedTween(LeanTween.delayedCall, function ()
							slot0_2()
						end, 0.7, nil)
					end)
				end
			end

			if slot10_1 then
				slot3 = true

				table.insert(slot2, function (slot0)
					pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_material_not_enough"))
					slot0()
				end)

				break
			end

			if slot7_1 < #slot0_1.nodeLayer then
				table.insert(slot2, function (slot0)
					slot0_1:DisPlayUnlockEffect(slot7_1 + 1, slot0)
				end)
			end
		end
	end

	if #slot2 > 0 and (#slot2 ~= 1 or not slot3) then
		table.insert(slot2, 1, function (slot0)
			slot0_1._parentClass:DispalyChat(slot0_1._parentClass.chatText.selectMaterial)
			slot0()
		end)
	end

	seriesAsync(slot2)
end

slot0.FillNodeAndPlayAnim = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5_1, slot6_1
	slot0_1._parentClass:LoadingOn()

	slot1_1.ChangeInstance = slot1_1.ChangeInstance or tobool(slot1_1.Instance) ~= tobool(slot2)
	slot1_1.Instance = slot2
	slot1_1.Change = true
	slot5_1 = {}
	slot6_1 = {}

	seriesAsync({
		function (slot0)
			table.ParallelIpairsAsync({
				"ui/laisha_ui_wupinzhiru",
				"ui/laisha_ui_baoshi"
			}, function (slot0_3, slot1, slot2_3)
				slot5_1[slot0_3] = slot0_1._parentClass._loader:GetPrefab(slot1, "", true, function (slot0)
					setParent(slot0, tf(slot1_1.GO))
					setAnchoredPosition(slot0, Vector2.zero)

					slot6_1[slot0_3] = slot0

					setActive(slot0, false)
					slot2_3()
				end)
			end, slot0)
		end,
		function (slot0_2)
			setActive(slot6_1[1], true)
			slot0_1._parentClass:managedTween(LeanTween.delayedCall, function ()
				if not slot4_1 then
					for slot3, slot4 in ipairs(slot0_1.nodeLayer[slot0_1.unLockLayerIndex]) do
						slot0_1:UpdateNodeView(slot0_1.nodeList[slot4])
					end
				else
					slot0_1:UpdateNodeView(slot1_1)
				end

				slot0_1._parentClass:PlaySoundEffect(slot0_1._parentClass.soundStr.formulaDetailFill)
				slot0_2()
			end, 0.2, nil)
		end,
		function (slot0_2)
			setActive(slot6_1[2], true)
			slot0_1._parentClass:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.5, nil)
		end,
		function (slot0)
			slot0_1._parentClass._loader:CancelRequest(slot5_1[1])
			slot0_1._parentClass._loader:CancelRequest(slot5_1[2])
			slot0_1._parentClass:LoadingOff()
			slot0_1:RefreshBtn()
			existCall(slot3_1)
		end
	})
end

slot0.DisPlayUnlockEffect = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot10, slot3_1
	slot0_1._parentClass:LoadingOn()

	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0_1.nodeLayer[slot1_1]) do
		local slot9_1
		slot9_1 = slot0_1.nodeList[slot8]
		slot10 = slot0_1._parentClass._loader

		table.insert(slot3_1, slot10:GetPrefab("ui/" .. slot0_1.unlockEffect, "", true, function (slot0)
			setParent(slot0, tf(slot9_1.GO))
			setAnchoredPosition(slot0, Vector2.zero)
		end))
	end

	slot4 = slot0_1._parentClass

	slot4:managedTween(LeanTween.delayedCall, function ()
		slot0_1._parentClass:PlaySoundEffect(slot0_1._parentClass.soundStr.formulaDetailUnlock)
	end, 0.7, nil)

	slot4 = slot0_1._parentClass

	slot4:managedTween(LeanTween.delayedCall, function ()
		for slot3, slot4 in ipairs(slot3_1) do
			slot0_1._parentClass._loader:CancelRequest(slot4)
		end

		slot0_1._parentClass:LoadingOff()

		slot0_1.unLockLayerIndex = slot1_1

		existCall(slot2_1)
	end, 1.7, nil)
end

slot0.UpdateFormulaDetail = function(slot0_1)
	_.each(slot0_1.nodeList, function (slot0)
		slot0_1:UpdateNodeView(slot0)
	end)
	slot0_1:RefreshBtn()
end

slot0.RefreshBtn = function(slot0)
	slot1 = #slot0.nodeList
	slot2 = #_.select(slot0.nodeList, function (slot0)
		return slot0.Instance ~= nil
	end)

	setText(slot0._tf:Find("Bar/Text"), i18n("ryza_tip_put_materials", slot2, slot1))
	setGray(slot0._tf:Find("AutoFill"), not slot0.activity:GetFormulas()[slot0.contextData.formulaId]:IsAvaliable())
	setActive(slot0._tf:Find("Composite/Disabled"), slot2 < slot1)
end

slot0.UpdateNodeView = function(slot0_1, slot1_1)
	local slot3, slot4, slot6, slot9, slot10, slot12, slot2_1, slot5_1, slot7_1, slot8_1
	slot0_1:RefreshNodeLinks(slot1_1)

	slot2_1 = tf(slot1_1.GO)
	slot3 = slot1_1.Data
	slot4 = slot3:GetElementName()
	slot5_1 = slot0_1:IsLockNode(slot1_1)

	setActive(slot2_1:Find("Lock"), slot5_1)

	if slot5_1 then
		if slot3:GetType() ~= AtelierFormulaCircle.TYPE.ANY then
			slot0_1._parentClass._loader:GetImageSrpte(slot0_1.commonBundleName, "element_" .. slot4, slot2_1:Find("Lock/Require/Icon"))
		end

		setText(slot2_1:Find("Lock/Require/Text"), "X" .. slot3:GetLevel())
	end

	for slot9 = 3, slot3:GetLevel() + 1, -1 do
		slot0_1._parentClass._loader:GetImageSrpte(slot0_1.bundleName, "slot_BLOCKED", slot2_1:Find("Slots"):GetChild(slot9 - 1):Find("Image"))
	end

	slot6 = slot1_1.Instance
	slot7_1 = slot2_1:Find("Item")

	if not slot6 then
		if slot3:GetType() == AtelierFormulaCircle.TYPE.ANY then
			setActive(slot2_1:Find("All"), true)
		else
			setActive(slot2_1:Find("Icon"), true)
			slot0_1._parentClass._loader:GetImageSrpte(slot0_1.bundleName, "icon_" .. slot4, slot2_1:Find("Icon"), true)
		end

		setActive(slot7_1, false)

		if slot3:GetType() == AtelierFormulaCircle.TYPE.BASE or slot3:GetType() == AtelierFormulaCircle.TYPE.SAIREN then
			slot8_1 = AtelierMaterial.New({
				configId = slot3:GetLimitItemID()
			})

			setActive(slot2_1:Find("Name"), true)
			setScrollText(slot2_1:Find("Name/Rect/Text"), slot8_1:GetName())
		else
			setActive(slot2_1:Find("Name"), false)
		end

		for slot11 = 1, slot3:GetLevel() do
			slot0_1._parentClass._loader:GetImageSrpte(slot0_1.bundleName, "slot_NULL", slot2_1:Find("Slots"):GetChild(slot11 - 1):Find("Image"))
		end
	else
		slot9 = AtelierFormulaCircle.ELEMENT_NAME[slot3:GetRingElement(slot6)]

		if slot3:GetType() == AtelierFormulaCircle.TYPE.ANY then
			setActive(slot2_1:Find("All"), false)
		else
			setActive(slot2_1:Find("Icon"), false)
		end

		setActive(slot7_1, true)

		slot10 = nil
		slot10 = (slot3:GetType() ~= AtelierFormulaCircle.TYPE.BASE and slot3:GetType() ~= AtelierFormulaCircle.TYPE.SAIREN or slot6:GetBaseCircleTransform()) and slot6:GetNormalCircleTransform()

		setLocalScale(slot7_1, Vector3.New(unpack(slot10, 1, 3)))
		setAnchoredPosition(slot7_1, Vector2.New(unpack(slot10, 4, 5)))
		slot0_1._parentClass._loader:GetImageSrpte(slot6:GetIconPath(), "", slot7_1, true)
		setActive(slot2_1:Find("Name"), true)
		setScrollText(slot2_1:Find("Name/Rect/Text"), slot6:GetName())

		for slot14 = 1, slot3:GetLevel() do
			slot0_1._parentClass._loader:GetImageSrpte(slot0_1.bundleName, "slot_" .. slot9, slot2_1:Find("Slots"):GetChild(slot14 - 1):Find("Image"))
		end
	end

	slot8_1 = slot2_1:Find("Ring")

	setImageColor(slot8_1, slot3:GetElementRingColor(slot6))

	if slot1_1.Change then
		slot9 = slot1_1.Data:GetRingElement(slot6)

		if slot5_1 then
			slot9 = nil
		end

		slot0_1._parentClass._loader:RemoveInst(slot8_1)

		if slot0_1.ringEffect[slot9] then
			slot0_1._parentClass._loader:RegisterInst(slot8_1, slot0_1._parentClass._loader:GetPrefab("ui/" .. slot0_1.ringEffect[slot9] .. (slot1_1.Data:GetType() == AtelierFormulaCircle.TYPE.BASE and "_o" or "_6"), "", true, function (slot0)
				setParent(slot0, slot8_1)
				setAnchoredPosition(slot0, Vector2.zero)
			end))
		end

		slot0_1:RefreshNodeLinkEffects(slot2_1, slot1_1, slot5_1)

		slot1_1.Change = nil
	end

	if slot1_1.ChangeInstance then
		slot0_1._parentClass._loader:RemoveInst(slot2_1)

		if slot6 then
			slot9 = slot0_1._parentClass._loader
			slot12 = slot0_1._parentClass._loader

			slot9:RegisterInst(slot2_1, slot12:GetPrefab("ui/" .. slot0_1.deployEffect, "", true, function (slot0)
				setParent(slot0, slot7_1)
				setAnchoredPosition(slot0, Vector2.zero)
			end))
		end

		slot1_1.ChangeInstance = nil
	end

	onButton(slot0_1, slot2_1, function ()
		if slot5_1 then
			return
		end

		slot0_1._parentClass:ShowMaterialSelectWindow(slot2_1, slot1_1, slot0_1.nodeList)
	end, SFX_PANEL)
end

slot0.IsLockNode = function(slot0_1, slot1_1)
	local slot2
	slot2 = 1

	for slot6, slot7 in ipairs(slot0_1.nodeLayer) do
		if _.detect(slot7, function (slot0)
			return slot0_1.nodeList[slot0] == slot1_1
		end) ~= ni then
			slot2 = slot6

			break
		end
	end

	if slot0_1.unLockLayerIndex < slot2 then
		return true
	end

	return false
end

slot0.willExit = function(slot0)
	slot0.atelierFormulaOverlayView:willExit()

	slot0.atelierFormulaOverlayView = nil

	slot0:detach()
end

slot0.InitStr = function(slot0)
	slot0.poolNames = {
		[AtelierFormulaCircle.TYPE.BASE] = "circle",
		[AtelierFormulaCircle.TYPE.NORMAL] = "hexagon",
		[AtelierFormulaCircle.TYPE.SAIREN] = "doubleHexagon",
		[AtelierFormulaCircle.TYPE.ANY] = "anyHexagon",
		[AtelierFormulaCircle.TYPE.NONE] = "circle",
		[AtelierFormulaCircle.TYPE.ELEMENT] = "hexagon",
		[AtelierFormulaCircle.TYPE.CATEGORY] = "doubleHexagon",
		[AtelierFormulaCircle.TYPE.ELEMENT_CATEGORY] = "doubleHexagon"
	}
	slot0.lineEffect = {
		"laisha_ui_lianjie01",
		"laisha_ui_lianjie02",
		"laisha_ui_lianjie_qiehuan"
	}
	slot0.ringEffect = {
		[AtelierFormulaCircle.ELEMENT_TYPE.PYRO] = "laisha_ui_huo",
		[AtelierFormulaCircle.ELEMENT_TYPE.CRYO] = "laisha_ui_bing",
		[AtelierFormulaCircle.ELEMENT_TYPE.ELECTRO] = "laisha_ui_lei",
		[AtelierFormulaCircle.ELEMENT_TYPE.ANEMO] = "laisha_ui_feng",
		[AtelierFormulaCircle.ELEMENT_TYPE.SAIREN] = "laisha_ui_sairen"
	}
	slot0.deployEffect = "laisha_ui_wupinshanguang"
	slot0.unlockEffect = "laisha_ui_jiesuo"
	slot0.circleTypeList = {
		AtelierFormulaCircle.TYPE.BASE,
		AtelierFormulaCircle.TYPE.NORMAL,
		AtelierFormulaCircle.TYPE.SAIREN,
		AtelierFormulaCircle.TYPE.ANY
	}
end

slot0.InitNodeLayer = function(slot0)
	local slot7
	slot0.nodeLayer = {
		{}
	}

	for slot4, slot5 in pairs(slot0.nodeList) do
		slot7 = slot5.Data:GetType()

		if slot7 == AtelierFormulaCircle.TYPE.BASE or slot7 == AtelierFormulaCircle.TYPE.SAIREN then
			slot0.nodeLayer[1] = slot0.nodeLayer[1] or {}

			table.insert(slot0.nodeLayer[1], slot4)
		else
			slot0.nodeLayer[2] = slot0.nodeLayer[2] or {}

			table.insert(slot0.nodeLayer[2], slot4)
		end
	end

	for slot4 = #slot0.nodeLayer, 1, -1 do
		if #slot0.nodeLayer[slot4] == 0 then
			table.remove(slot0.nodeLayer, slot4)
		end
	end
end

slot0.SetCirclePanel = function(slot0)
	slot1 = 280
	slot2 = math.deg2Rad * 30
	slot0.axisY = slot1 * Vector2(0, 1)
	slot0.axisX = slot1 * Vector2.New(math.cos(slot2), math.sin(slot2))
	slot0.viewMax = Vector2.zero

	slot0:SetCirclePosition(slot0.nodeList[1], Vector2.zero)
	setSizeDelta(slot0.viewContent, (slot0.viewMax + Vector2.New(slot1, slot1)) * 2)
end

slot1_0 = {
	{
		0,
		1
	},
	{
		-1,
		1
	},
	{
		-1,
		0
	},
	{
		0,
		-1
	},
	{
		1,
		-1
	},
	{
		1,
		0
	}
}

slot0.SetCirclePosition = function(slot0_1, slot1_1, slot2_1)
	local slot3
	setAnchoredPosition(slot1_1.GO, slot2_1)

	slot3 = slot1_1.Data
	slot3 = slot3:GetNeighbors()
	slot1_1.links = {}

	_.each(slot3, function (slot0)
		local slot1, slot3, slot5, slot6, slot2_2
		slot1 = slot0[1]
		slot2_2 = slot0[2]
		slot3 = slot1_0[slot1]
		slot5 = _.detect(slot0_1.nodeList, function (slot0)
			return slot0.Data:GetConfigID() == slot2_2
		end)
		slot5.prevLink = {
			(slot1 + 2) % 5 + 1,
			slot1_1
		}
		slot1_1.links[slot1] = slot5
		slot6 = slot2_1 + slot3[1] * slot0_1.axisX + slot3[2] * slot0_1.axisY

		slot0_1:SetCirclePosition(slot5, slot6)

		slot0_1.viewMax = Vector2.Max(slot0_1.viewMax, -slot6)
		slot0_1.viewMax = Vector2.Max(slot0_1.viewMax, slot6)
	end)
end

slot0.RefreshNodeLinks = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = tf(slot1.GO)

	for slot6 = 1, 6 do
		setActive(slot2_1:Find("Links"):GetChild(slot6 - 1), false)
	end

	slot3 = slot1.Data

	_.each(slot3:GetNeighbors(), function (slot0)
		setActive(slot2_1:Find("Links"):GetChild(slot0[1] - 1), true)
	end)
end

slot0.RefreshNodeLinkEffects = function(slot0_1, slot1_1, slot2, slot3_1)
	table.Foreach(slot2.links, function (slot0, slot1)
		local slot3, slot4, slot7, slot2_2
		slot2_2 = slot1_1:Find("Links/" .. slot0)
		slot3 = slot0_1.lineEffect[3]

		if slot1.Lock and slot3_1 then
			slot3 = slot0_1.lineEffect[1]
		elseif not slot1.Lock and not slot3_1 then
			slot3 = slot0_1.lineEffect[2]
		end

		slot4 = slot0_1._parentClass._loader

		slot4:RemoveInst(slot2_2)

		slot4 = slot0_1._parentClass._loader
		slot7 = slot0_1._parentClass._loader

		slot4:RegisterInst(slot2_2, slot7:GetPrefab("ui/" .. slot3, "", true, function (slot0)
			setParent(slot0, slot2_2:Find("Link"))
			setAnchoredPosition(slot0, Vector2.New(0, -15))
		end))
	end)
end

slot0.CleanNodeLinks = function(slot0_1, slot1)
	table.Foreach(slot1.links, function (slot0)
		slot0_1._parentClass._loader:RemoveInst(nodeTF:Find("Links/" .. slot0))
	end)
end

return slot0
