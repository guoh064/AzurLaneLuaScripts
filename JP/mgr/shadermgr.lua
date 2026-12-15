local slot0, slot1_0
pg = pg or {}
slot0 = pg
slot0.ShaderMgr = singletonClass("ShaderMgr")
slot1_0 = slot0.ShaderMgr

slot0.ShaderMgr.Init = function(slot0, slot1_1)
	local slot7_1
	print("initializing shader manager...")
	Shader.DisableKeyword("LOW_DEVICE_PERFORMANCE")

	slot7_1 = {
		function (slot0)
			ResourceMgr.Inst:LoadShaderAndCached("shader", slot0, false, false)
		end,
		function (slot0)
			ResourceMgr.Inst:LoadShaderAndCached("l2dshader", slot0, false, false)
		end,
		function (slot0)
			ResourceMgr.Inst:LoadShaderAndCached("spineshader", slot0, false, false)
		end,
		function (slot0)
			slot0()
		end
	}

	(function (slot0)
		if not EDITOR_TOOL then
			seriesAsync({
				function (slot0)
					ResourceMgr.Inst:unloadUnusedAssetBundles()
					onDelayTick(slot0, 0.0001)
				end,
				function (slot0_3)
					ResourceMgr.Inst:loadAssetBundleAsync("custom_builtin", function (slot0)
						slot0:Unload(false)
						onDelayTick(slot0_3, 0.0001)
					end)
				end,
				function (slot0)
					slot1_0.cacheCustomBuiltin = UnityEngine.AssetBundle.LoadFromFile(PathMgr.getAssetBundle("custom_builtin"))

					slot0()
				end
			}, slot0)
		else
			ResourceMgr.Inst:LoadShaderAndCached("custom_builtin", slot0, false, false)
		end
	end)(function ()
		parallelAsync(slot7_1, function ()
			slot1_1()
		end)
	end)
end

slot1_0.GetShader = function(slot0, slot1)
	return ResourceMgr.Inst:GetShader(slot1)
end

slot1_0.GetBlurMaterialSync = function(slot0)
	if slot0.blurMaterial ~= nil then
		return slot0.blurMaterial
	else
		slot0.blurMaterial = Material.New(slot0:GetShader("Hidden/MobileBlur"))

		slot0.blurMaterial:SetVector("_Parameter", Vector4.New(1, -1, 0, 0))

		return slot0.blurMaterial
	end
end

slot1_0.BlurTexture = function(slot0, slot1)
	local slot2, slot3, slot4, slot6, slot10
	slot3 = typeof("UnityEngine.RenderTexture")
	slot2 = ReflectionHelp.RefCallStaticMethod(slot3, "GetTemporary", {
		typeof("System.Int32"),
		typeof("System.Int32"),
		typeof("System.Int32")
	}, {
		Screen.width * 0.25,
		Screen.height * 0.25,
		0
	})
	slot4 = typeof("UnityEngine.RenderTexture")
	slot3 = ReflectionHelp.RefCallStaticMethod(slot4, "GetTemporary", {
		typeof("System.Int32"),
		typeof("System.Int32"),
		typeof("System.Int32")
	}, {
		Screen.width * 0.25,
		Screen.height * 0.25,
		0
	})
	slot2.filterMode = ReflectionHelp.RefGetField(typeof("UnityEngine.FilterMode"), "Bilinear")
	slot4 = slot0:GetBlurMaterialSync()
	slot6 = typeof("UnityEngine.Graphics")
	slot8 = {
		typeof("UnityEngine.RenderTexture"),
		typeof("UnityEngine.RenderTexture"),
		typeof("UnityEngine.Material"),
		typeof("System.Int32")
	}

	ReflectionHelp.RefCallStaticMethod(slot6, "Blit", slot8, {
		slot1,
		slot2,
		slot4,
		0
	})

	for slot8 = 0, 1 do
		slot4:SetVector("_Parameter", Vector4.New(1 + slot8, -1 - slot8, 0, 0))

		slot10 = typeof("UnityEngine.Graphics")

		ReflectionHelp.RefCallStaticMethod(slot10, "Blit", {
			typeof("UnityEngine.RenderTexture"),
			typeof("UnityEngine.RenderTexture"),
			typeof("UnityEngine.Material"),
			typeof("System.Int32")
		}, {
			slot2,
			slot3,
			slot4,
			1
		})

		slot10 = typeof("UnityEngine.Graphics")

		ReflectionHelp.RefCallStaticMethod(slot10, "Blit", {
			typeof("UnityEngine.RenderTexture"),
			typeof("UnityEngine.RenderTexture"),
			typeof("UnityEngine.Material"),
			typeof("System.Int32")
		}, {
			slot3,
			slot2,
			slot4,
			2
		})
	end

	slot6 = typeof("UnityEngine.RenderTexture")

	ReflectionHelp.RefCallStaticMethod(slot6, "ReleaseTemporary", {
		typeof("UnityEngine.RenderTexture")
	}, {
		slot3
	})

	return slot2
end

slot1_0.SetSpineUIOutline = function(slot0, slot1, slot2)
	local slot4
	slot4 = GetComponent(slot1, "SkeletonGraphic")
	slot5 = Material.New(slot0:GetShader("M02/Unlit Colored_Alpha_UI_Outline"))

	slot5:SetColor("_OutlineColor", slot2)
	slot5:SetFloat("_OutlineWidth", 5.75)
	slot5:SetFloat("_ThresholdEnd", 0.2)

	slot4.material = slot5
end

slot1_0.DelSpineUIOutline = function(slot0, slot1)
	GetComponent(slot1, "SkeletonGraphic").material = nil
end
