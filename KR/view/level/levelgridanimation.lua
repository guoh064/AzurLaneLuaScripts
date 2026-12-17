local slot0, slot1_0, slot2_0
slot0 = import(".LevelGrid")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

slot1_0 = Vector2(-60, 84.8)
slot2_0 = Vector2(-50, 20)

slot0.PlaySubAnimation = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	if not slot1_1 then
		slot3_1()

		return
	end

	slot4 = slot1_1:GetSpineRole()

	if not slot4 then
		slot3_1()

		return
	end

	slot4:SetAction(slot2_1 and ChapterConst.ShipSwimAction or ChapterConst.ShipIdleAction)
	slot1_1:PlayShuiHua()
	slot0_1:frozen()
	slot4:TweenShining(slot0_1.contextData.chapterVO:GetQuickPlayFlag() and 0.1 or 0.3, nil, slot2_1 and 1 or 0, slot2_1 and 0 or 1, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, function (slot0)
		if not IsNil(slot1_1.tfAmmo) then
			slot1_1.tfAmmo.anchoredPosition = Vector2.Lerp(slot2_0, slot1_0, slot0)
		end
	end, function ()
		if slot0_1.exited then
			return
		end

		slot0_1:unfrozen()
		slot1_1:SetActiveModel(not slot2_1)

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0.TeleportCellByPortalWithCameraMove = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4)
	local slot5_1
	slot5_1 = nil

	parallelAsync({
		function (slot0)
			slot5_1 = slot0
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1

			slot1:TeleportFleetByPortal(slot2_1, slot3_1, function ()
				slot0_1:focusOnCell(slot1_1.line, slot5_1)
			end, slot0)
		end
	}, slot4)
end

slot0.TeleportFleetByPortal = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5, slot7, slot8_1, slot9_1
	slot5 = slot0_1.contextData.chapterVO
	slot7 = slot2[2]

	if not slot2[1] or not slot7 then
		slot4_1()

		return
	end

	slot8_1 = slot1_1:GetSpineRole()

	if not slot8_1 then
		slot4_1()

		return
	end

	slot0_1:frozen()

	slot9_1 = slot5:GetQuickPlayFlag() and 0.1 or 0.3

	slot8_1:TweenShining(slot9_1, nil, 1, 0, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, nil, function ()
		if slot0_1.exited then
			return
		end

		if slot3_1 then
			slot3_1()
		end

		slot0_1:updateFleet(table.indexof(slot0_1.cellFleets, slot1_1))
		slot8_1:TweenShining(slot9_1, nil, 0, 1, Color.New(1, 1, 1, 0), Color.New(1, 1, 1, 1), false, false, nil, function ()
			if slot0_1.exited then
				return
			end

			slot0_1:unfrozen()
			existCall(slot4_1)
		end)
	end)
end

slot0.adjustCameraFocus = function(slot0, slot1)
	local slot4
	slot2 = slot0.contextData.chapterVO
	slot4 = slot0.cellFleets[slot2.fleets[slot2.findex].id]

	if slot4 then
		slot0:cameraFocus(slot4.tf.position, slot1)
	else
		existCall(slot1)
	end
end

slot0.focusOnCell = function(slot0, slot1, slot2)
	slot0:cameraFocus(slot0.cellRoot:Find(ChapterCell.Line2Name(slot1.row, slot1.column)).position, slot2)
end

slot0.cameraFocus = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot7
	slot5 = slot0_1._tf
	slot5 = slot5:Find(ChapterConst.PlaneName)

	assert(slot5, "plane not exist.")
	LeanTween.cancel(slot0_1._tf.gameObject, true)

	slot6 = slot0_1._tf.parent
	slot6 = slot6:InverseTransformVector(slot1 - slot5.position)
	slot6.x = slot6.x + slot5.localPosition.x
	slot6.y = slot6.y + slot5.localPosition.y - slot5.localPosition.z * math.tan(math.pi / 180 * slot0_1.contextData.chapterVO.theme.angle)
	slot6.x = math.clamp(-slot6.x, slot0_1.leftBound, slot0_1.rightBound)
	slot6.y = math.clamp(-slot6.y, slot0_1.bottomBound, slot0_1.topBound)
	slot6.z = 0
	slot0_1.dragTrigger.enabled = false
	slot7 = LeanTween.moveLocal(slot0_1._tf.gameObject, slot6, 0.4)
	slot7 = slot7:setEase(LeanTweenType.easeInOutSine)

	slot7:setOnComplete(System.Action(function ()
		if slot0_1.exited then
			return
		end

		slot0_1.dragTrigger.enabled = true

		existCall(slot2_1)
	end))
end

slot0.PlayChampionSubmarineAnimation = function(slot0, slot1, slot2, slot3)
	local slot5, slot6
	slot5 = slot0.contextData.chapterVO:getChampionIndex(slot1.row, slot1.column)

	if not slot5 or slot5 <= 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot6 = slot0.cellChampions[slot5]

	if not slot6 then
		if slot3 then
			slot3()
		end

		return
	end

	slot0:PlaySubAnimation(slot6, slot2, slot3)
end

slot0.shakeCell = function(slot0, slot1, slot2_1)
	local slot3, slot5, slot6, slot8, slot4_1, slot7_1
	slot3 = slot0.contextData.chapterVO
	slot4_1 = nil
	slot5 = slot3:getChampion(slot1.row, slot1.column)
	slot6 = slot3:getChapterCell(slot1.row, slot1.column)

	if slot5 and slot5.flag == ChapterConst.CellFlagActive then
		slot4_1 = slot0.cellChampions[slot3:getChampionIndex(slot1.row, slot1.column)].tf
	elseif ChapterConst.IsEnemyAttach(slot6.attachment) then
		slot4_1 = slot0.attachmentCells[ChapterCell.Line2Name(slot1.row, slot1.column)].tf
	else
		existCall(slot2_1)

		return
	end

	slot7_1 = slot4_1.localPosition.x
	slot8 = slot4_1.localPosition
	slot8.x = slot7_1 + 10
	slot4_1.localPosition = slot8

	LeanTween.moveX(slot4_1, slot7_1 - 10, 0.05):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(3):setOnComplete(System.Action(function ()
		local slot0
		slot0 = slot4_1.localPosition
		slot0.x = slot7_1
		slot4_1.localPosition = slot0

		if slot2_1 then
			slot2_1()
		end
	end))
	slot0:PlayAttachmentEffect(slot1.row, slot1.column, "huoqiubaozha", Vector2.zero)

	return slot4_1
end

slot0.PlayShellFx = function(slot0_1, slot1, slot2_1)
	local slot4, slot5_1, slot6_1, slot7_1, slot8_1
	slot4 = slot0_1.cellRoot
	slot4 = slot4:Find(ChapterCell.Line2Name(slot1.row, slot1.column))
	slot5_1 = slot4:Find(ChapterConst.ChildAttachment)
	slot6_1 = slot1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityUpperEffect
	slot7_1, slot8_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetLoader()
			slot8_1 = slot1:GetPrefab("effect/ATdun_full_SLG", "ATdun_full_SLG", true, function (slot0)
				setParent(slot0, slot5_1)
				pg.ViewUtils.SetSortingOrder(slot0, slot6_1)

				slot7_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			Timer.New(slot0, 1, nil, true):Start()
		end,
		function (slot0)
			if slot0_1.exited then
				return
			end

			if slot8_1 then
				slot0_1:GetLoader():CancelRequest(slot8_1)

				slot8_1 = nil
			end

			existCall(slot2_1)
		end
	})
end

slot0.PlayMissileExplodAnim = function(slot0_1, slot1, slot2_1)
	local slot4, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot4 = slot0_1.cellRoot
	slot4 = slot4:Find(ChapterCell.Line2Name(slot1.row, slot1.column))
	slot5_1 = slot4:Find(ChapterConst.ChildAttachment)
	slot6_1 = slot1.row * ChapterConst.PriorityPerRow + ChapterConst.CellPriorityAttachment
	slot7_1, slot8_1, slot9_1 = nil

	parallelAsync({
		function (slot0_2)
			local slot2
			slot2 = slot0_1
			slot2 = slot2:GetLoader()
			slot0_1.requestEffectMissile = slot2:GetPrefab("effect/dexiv4_SLG_missile", "dexiv4_SLG_missile", true, function (slot0)
				setParent(slot0, slot5_1)
				setActive(slot0, false)
				pg.ViewUtils.SetSortingOrder(slot0, slot6_1)

				slot7_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot2
			slot2 = slot0_1
			slot2 = slot2:GetLoader()
			slot0_1.requestEffectHitFx = slot2:GetPrefab("effect/ShellHitBlue", "ShellHitBlue", true, function (slot0)
				setParent(slot0, slot5_1)
				setActive(slot0, false)
				pg.ViewUtils.SetSortingOrder(slot0, slot6_1)

				slot8_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = Vector3(150, 600)

				setLocalPosition(slot7_1, slot1)

				tf(slot7_1).localRotation = Quaternion.FromToRotation(Vector3.right, -slot1)

				setActive(slot7_1, true)

				slot9_1 = LeanTween.moveLocal(go(slot7_1), Vector3.zero, 0.7):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot0)).id
				slot0_1.tweens[slot9_1] = true
			end,
			function (slot0)
				local slot1_3
				slot0_1.tweens[slot9_1] = nil

				if slot0_1.requestEffectMissile then
					slot0_1:GetLoader():CancelRequest(slot0_1.requestEffectMissile)

					slot0_1.requestEffectMissile = nil
				end

				slot7_1 = nil

				setActive(slot8_1, true)
				setLocalScale(slot8_1, Vector3.one)

				slot1_3 = go(slot8_1)
				slot1_3 = slot1_3:GetComponent(typeof(ParticleSystemEvent))

				slot1_3:SetEndEvent(function (slot0)
					slot1_3:SetEndEvent(nil)

					if slot0_1.requestEffectHitFx then
						slot0_1:GetLoader():CancelRequest(slot0_1.requestEffectHitFx)

						slot0_1.requestEffectHitFx = nil
					end

					slot8_1 = nil
				end)
				slot0()
			end,
			slot2_1
		})
	end)
end

slot0.PlaySonarDetectAnim = function(slot0, slot1, slot2)
	existCall(slot2)
end

slot0.PlayAttachmentEffect = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot7
	slot7 = slot0.cellRoot:Find(ChapterCell.Line2Name(slot1, slot2))

	if not slot7 then
		existCall(slot5)

		return
	end

	slot0:PlayParticleSystem(slot3, slot7:Find(ChapterConst.ChildAttachment), slot4, slot5)
end

slot0.PlayParticleSystem = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot6, slot5_1
	slot5_1 = nil
	slot6 = slot0_1:GetLoader()
	slot5_1 = slot6:GetPrefab("effect/" .. slot1, "", true, function (slot0)
		local slot1
		setParent(slot0, slot2_1)

		if slot3_1 then
			tf(slot0).localPosition = slot3_1
		end

		slot0:GetComponent(typeof(ParticleSystem)):Play()

		slot1 = slot0:GetComponent(typeof(ParticleSystemEvent))

		if not IsNil(slot1) then
			slot1:SetEndEvent(function (slot0)
				if slot0_1.exited then
					return
				end

				if slot5_1 then
					slot0_1:GetLoader():CancelRequest(slot5_1)

					slot5_1 = nil
				end

				existCall(slot4_1)
			end)
		end
	end)
end
