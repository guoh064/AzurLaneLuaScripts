pg = pg or {}
pg.SceneAnimMgr = singletonClass("SceneAnimMgr")
slot0 = pg.SceneAnimMgr

slot0.Ctor = function(slot0)
	slot0.loadingList = {}
	slot0.dormCallbackList = {}
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Init = function(slot0_1, slot1_1)
	print("initializing sceneanim manager...")
	LoadAnyAsync("ui/SceneAnimUI", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1._tf = slot0_1._go.transform

		slot0_1._tf:SetParent(pg.UIMgr.GetInstance().OverlayToast, false)

		slot0_1.container = slot0_1._tf:Find("container")

		if slot1_1 then
			slot1_1()
		end
	end, true, true)
end

slot0.SixthAnniversaryJPCoverGoScene = function(slot0_1, slot1_1)
	local slot3_1
	slot0_1.playing = true

	setActive(slot0_1._tf, true)

	slot3_1 = nil
	slot3_1 = slot0_1:GetLoader():GetPrefab("ui/" .. "SixthAnniversaryJPCoverUI", "", true, function (slot0)
		local slot2, slot1_2
		slot1_2 = slot0.transform

		setParent(slot1_2, slot0_1.container, false)
		setActive(slot1_2, true)

		slot2 = slot1_2:Find("houshanyunwu"):GetComponent(typeof(SpineAnimUI))

		slot2:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				if slot3_1 then
					slot0_1:GetLoader():CancelRequest(slot3_1)

					slot3_1 = nil
				end

				slot0_1.playing = nil

				setActive(slot1_2, false)
				setActive(slot0_1._tf, false)
			elseif slot0 == "action" then
				pg.m02:sendNotification(GAME.GO_SCENE, slot1_1)
			end
		end)
		slot2:SetAction("action", 0)
	end)
end

slot0.OtherWorldCoverGoScene = function(slot0_1, slot1_1, slot2_1)
	local slot4_1
	slot0_1.playing = true

	setActive(slot0_1._tf, true)

	slot4_1 = nil
	slot4_1 = slot0_1:GetLoader():GetPrefab("ui/" .. "OtherworldCoverUI", "", true, function (slot0)
		local slot2, slot1_2
		slot1_2 = slot0.transform

		setParent(slot1_2, slot0_1.container, false)
		setActive(slot1_2, true)

		slot2 = slot1_2:Find("yuncaizhuanchang"):GetComponent(typeof(SpineAnimUI))

		slot2:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				if slot4_1 then
					slot0_1:GetLoader():CancelRequest(slot4_1)

					slot4_1 = nil
				end

				slot0_1.playing = nil

				setActive(slot1_2, false)
				setActive(slot0_1._tf, false)
			elseif slot0 == "action" then
				pg.m02:sendNotification(GAME.GO_SCENE, slot1_1, slot2_1)
			end
		end)
		slot2:SetAction("action", 0)
	end)
end

slot0.CommonSceneChange = function(slot0, slot1, slot2)
	table.insert(slot0.loadingList, {
		slot1,
		slot2
	})

	if not slot0.playing then
		slot0:DoSceneChange()
	end
end

slot0.DoSceneChange = function(slot0_1)
	local slot5, slot1_1, slot2_1, slot3_1, slot4_1
	slot0_1.playing = true

	setActive(slot0_1._tf, true)
	pg.UIMgr.GetInstance():LoadingOn(false)

	slot1_1, slot2_1 = unpack(table.remove(slot0_1.loadingList, 1))
	slot3_1 = slot0_1.container:Find(slot1_1)
	slot4_1 = nil
	slot5 = {}

	if not slot3_1 then
		table.insert(slot5, function (slot0_2)
			slot4_1 = slot0_1:GetLoader():GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
				slot3_1 = slot0.transform

				setParent(slot3_1, slot0_1.container, false)
				slot0_2()
			end)
		end)
	end

	table.insert(slot5, function (slot0)
		slot0_1:StartLoading(slot1_1, slot3_1, slot0)
	end)
	table.insert(slot5, function (slot0_2)
		local slot1_2
		slot1_2 = nil

		slot1_2 = function()
			if #slot0_1.loadingList > 0 and slot0_1.loadingList[1][1] == slot1_1 then
				slot1_1, slot2_1 = unpack(table.remove(slot0_1.loadingList, 1))

				slot2_1(slot1_2)
			else
				slot0_2()
			end
		end

		slot2_1(slot1_2)
		slot0_1:LoopLoading(slot1_1, slot3_1)
	end)
	table.insert(slot5, function (slot0)
		slot0_1:EndLoading(slot1_1, slot3_1, slot0)
	end)
	seriesAsync(slot5, function ()
		if slot4_1 then
			slot0_1:GetLoader():CancelRequest(slot4_1)

			slot4_1 = nil
		end

		pg.UIMgr.GetInstance():LoadingOff()

		if #slot0_1.loadingList > 0 then
			slot0_1:DoSceneChange()
		else
			slot0_1.playing = nil

			setActive(slot0_1._tf, false)
		end
	end)
end

slot0.StartLoading = function(slot0, slot1, slot2_1, slot3_1)
	switch(slot1, {
		Dorm3DLoading = function ()
			local slot0_2
			GetComponent(slot2_1, typeof(Animator)):SetBool("Finish", false)

			slot0_2 = slot2_1:Find("bg"):GetComponent(typeof(Image)).material

			slot0_2:SetInt("_DissolveTexFlip", 1)
			LeanTween.value(1, 0, 0.6):setOnUpdate(System.Action_float(function (slot0)
				slot0_2:SetFloat("_Dissolve", slot0)
			end)):setEase(LeanTweenType.easeOutCubic)
			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimator(slot2_1, "anim_dorm3d_loading_in")
		end,
		IslandplaneLoading = function ()
			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimation(slot2_1, "anim_planeLoading_in")
			slot2_1:Find("load"):GetComponent("SkeletonAnimation").AnimationState:SetAnimation(0, "cut_in", false)
		end,
		IslandcarLoading = function ()
			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimation(slot2_1, "anim_planeLoading_in")
			slot2_1:Find("load"):GetComponent("SkeletonAnimation").AnimationState:SetAnimation(0, "cut_in", false)
		end,
		jufengyuziyouqundao = function ()
			slot2_1 = slot2_1:Find("scale")

			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimator(slot2_1, "jufeng")
		end,
		jufengyuziyouqundao_fullscreen = function ()
			slot2_1 = slot2_1:Find("scale")

			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimator(slot2_1, "jufeng")
		end,
		jiarihangxianshanyaohaibin = function ()
			slot2_1 = slot2_1:Find("scale")

			slot2_1:GetComponent("DftAniEvent"):SetTriggerEvent(slot3_1)
			quickPlayAnimator(slot2_1, "manyou")
		end
	}, function ()
	end)
end

slot0.LoopLoading = function(slot0, slot1, slot2_1)
	warning("loop loading style = " .. tostring(slot1))
	switch(slot1, {
		Dorm3DLoading = function ()
			pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_loading_loop")
		end,
		IslandplaneLoading = function ()
			slot2_1:Find("load"):GetComponent("SkeletonAnimation").AnimationState:SetAnimation(0, "normal", true)
		end,
		IslandcarLoading = function ()
			slot2_1:Find("load"):GetComponent("SkeletonAnimation").AnimationState:SetAnimation(0, "normal", true)
		end
	}, function ()
	end)
end

slot0.EndLoading = function(slot0, slot1, slot2_1, slot3_1)
	switch(slot1, {
		Dorm3DLoading = function ()
			local slot0_2
			slot0_2 = slot2_1:Find("bg"):GetComponent(typeof(Image)).material

			slot0_2:SetInt("_DissolveTexFlip", 0)
			LeanTween.value(0, 1, 0.6):setOnUpdate(System.Action_float(function (slot0)
				slot0_2:SetFloat("_Dissolve", slot0)
			end)):setEase(LeanTweenType.easeInOutCubic)
			slot2_1:GetComponent("DftAniEvent"):SetEndEvent(slot3_1)
			GetComponent(slot2_1, typeof(Animator)):SetBool("Finish", true)
		end,
		IslandplaneLoading = function ()
			slot2_1:GetComponent("DftAniEvent"):SetEndEvent(slot3_1)
			quickPlayAnimation(slot2_1, "anim_planeLoading_out")
		end,
		IslandcarLoading = function ()
			slot2_1:GetComponent("DftAniEvent"):SetEndEvent(slot3_1)
			quickPlayAnimation(slot2_1, "anim_planeLoading_out")
		end,
		jufengyuziyouqundao = function ()
			slot3_1()
		end,
		jufengyuziyouqundao_fullscreen = function ()
			slot3_1()
		end,
		jiarihangxianshanyaohaibin = function ()
			slot3_1()
		end
	}, function ()
	end)
end

slot0.RegisterDormNextCall = function(slot0_1, slot1_1)
	slot0_1.dormNextCall = function()
		slot0_1.dormNextCall = nil

		return slot1_1()
	end
end

slot0.Dorm3DSceneChange = function(slot0, slot1)
	table.insert(slot0.dormCallbackList, slot1)

	if not slot0.playing then
		pg.UIMgr.GetInstance():LoadingOn(false)
		slot0:DoDorm3DSceneChange()
	end

	existCall(slot0.dormNextCall)
end

slot0.DoDorm3DSceneChange = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot0_1.playing = true

	setActive(slot0_1._tf, true)

	slot2_1 = "Dorm3DLoading"
	slot3_1 = nil
	slot4 = {}

	if not slot1_1 then
		table.insert(slot4, function (slot0_2)
			slot3_1 = slot0_1:GetLoader():GetPrefab("ui/" .. slot2_1, "", true, function (slot0)
				slot1_1 = slot0.transform

				setParent(slot1_1, slot0_1.container, false)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, function ()
		local slot1, slot0_2
		slot0_2 = slot1_1:Find("bg"):GetComponent(typeof(Image)).material
		slot1 = slot1_1:GetComponent("DftAniEvent")

		slot1:SetTriggerEvent(function (slot0)
			local slot1_3
			slot1_3 = nil

			slot1_3 = function()
				if #slot0_1.dormCallbackList > 0 then
					table.remove(slot0_1.dormCallbackList, 1)(slot1_3)
				else
					GetComponent(slot1_1, typeof(Animator)):SetBool("Finish", true)
					slot0_2:SetInt("_DissolveTexFlip", 0)
					LeanTween.value(0, 1, 0.6):setOnUpdate(System.Action_float(function (slot0)
						slot0_2:SetFloat("_Dissolve", slot0)
					end)):setEase(LeanTweenType.easeInOutCubic)
				end
			end

			slot1_3()
			pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_loading_loop")
		end)
		slot1:SetEndEvent(function (slot0)
			if #slot0_1.dormCallbackList > 0 then
				quickPlayAnimator(slot1_1, "anim_dorm3d_loading_in")
				slot0_1:DoDorm3DSceneChange(slot1_1)
			else
				if slot3_1 then
					slot0_1:GetLoader():CancelRequest(slot3_1)

					slot3_1 = nil
				end

				slot0_1.playing = nil

				setActive(slot0_1._tf, false)
				pg.UIMgr.GetInstance():LoadingOff()
			end
		end)
		GetComponent(slot1_1, typeof(Animator)):SetBool("Finish", false)
		slot0_2:SetInt("_DissolveTexFlip", 1)
		LeanTween.value(1, 0, 0.6):setOnUpdate(System.Action_float(function (slot0)
			slot0_2:SetFloat("_Dissolve", slot0)
		end)):setEase(LeanTweenType.easeOutCubic)
	end)
end

slot0.IsPlaying = function(slot0)
	return slot0.playing
end

slot0.Dispose = function(slot0)
	setActive(slot0._tf, false)

	slot0.playing = nil
end
