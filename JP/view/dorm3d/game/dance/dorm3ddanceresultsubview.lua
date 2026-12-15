local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("Dorm3dDanceResultSubView", import("..Dorm3dGameBaseSubView"))
slot1_0 = "S"
slot2_0 = "A"
slot3_0 = "B"
slot4_0 = "C"

slot5_0 = function(slot0)
	for slot4, slot5 in pairs(Dorm3dDanceConst.SCORE_RANGE) do
		if slot5[1] <= slot0 and slot0 <= slot5[2] then
			return slot4
		end
	end

	return slot4_0
end

slot0.Init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.resultCucoloris = slot1:Find("top/cucoloris")
	slot1 = slot0_1._tf
	slot0_1.resultScoreText = slot1:Find("top/score")
	slot1 = slot0_1.resultScoreText
	slot0_1.scoreAnim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.btnAgain = slot1:Find("btn_again")
	slot1 = slot0_1._tf
	slot0_1.btnExit = slot1:Find("btn_exit")
	slot1 = slot0_1._tf
	slot0_1.photoContainer = slot1:Find("top/photos")
	slot1 = slot0_1._tf
	slot0_1.photoTpl = slot1:Find("tpl")
	slot1 = slot0_1._tf
	slot0_1.rank = slot1:Find("top/rank")
	slot2 = slot0_1.btnAgain

	setText(slot2:Find("Text"), i18n("dorm3d_cafe_minigame4"))

	slot2 = slot0_1.btnExit

	setText(slot2:Find("Text"), i18n("dorm3d_cafe_minigame5"))
	onButton(slot0_1, slot0_1.btnAgain, function ()
		slot0_1.contextData.onAgain()
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1.btnExit, function ()
		slot0_1.contextData.onExit()
	end, SFX_DORM_BACK)

	slot0_1.LTList = {}
end

slot0.Flush = function(slot0_1)
	local slot1, slot8, slot9, slot10, slot2_1, slot7_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot0_1:ClearLeanTween()
	setActive(slot0_1.btnExit, false)
	setActive(slot0_1.btnAgain, false)

	slot0_1.photoTfs = {}
	slot1 = 0
	slot2_1 = {}

	for slot6_1 = 1, #slot0_1.contextData.cucoloris do
		slot9, slot10 = slot0_1.contextData.cucoloris[slot6_1]:CalcScore(slot0_1.contextData.photoData[slot0_1.contextData.match[slot6_1]])
		slot1 = slot1 + slot9

		table.insert(slot2_1, {
			score = slot1,
			rank = slot5_0(slot1),
			match = slot10
		})
	end

	for slot6_1 = 1, #slot0_1.contextData.cucoloris do
		slot7_1 = slot0_1.resultCucoloris:GetChild(slot6_1 - 1)

		LoadImageSpriteAtlasAsync(slot0_1.contextData.cucoloris[slot6_1]:GetIcon(), "", slot7_1:Find("Image"), true)
		LoadImageSpriteAtlasAsync(slot0_1.contextData.cucoloris[slot6_1]:GetOutline(), "", slot7_1:Find("outline"), true)
		setText(slot7_1:Find("match"), i18n("dorm3d_cafe_minigame6", slot2_1[slot6_1].match))
		setActive(slot7_1:Find("match"), false)
		setImageAlpha(slot7_1:Find("Image"), 1)
	end

	for slot6_1 = 1, #slot0_1.contextData.photoData do
		slot8 = slot0_1.photoContainer:GetChild(slot6_1 - 1):Find("photo")
		slot0_1.photoTfs[slot6_1] = slot8
		slot10 = math.random(Dorm3dDanceConst.RESULT_RANDOM_RANGE_ANGLE[1], Dorm3dDanceConst.RESULT_RANDOM_RANGE_ANGLE[2])
		slot8.localPosition = Vector3(randx, math.random(Dorm3dDanceConst.RESULT_RANDOM_RANGE_POSY[1], Dorm3dDanceConst.RESULT_RANDOM_RANGE_POSY[2]), 0)
		slot8.localEulerAngles = Vector3(0, 0, slot10)
		slot8.localScale = Vector3.one

		slot0_1.contextData.onShowRealImage(slot6_1, slot8:Find("mask/Image"), slot8:Find("mask"))
	end

	setText(slot0_1.resultScoreText, 0)
	slot0_1:ShowRank(slot4_0)

	slot3_1 = {}
	slot4_1 = 0
	slot5_1 = #slot0_1.contextData.cucoloris

	slot6_1 = function(slot0, slot1)
		slot3_1[slot0 + slot4_1 * slot5_1] = slot1
		slot4_1 = slot4_1 + 1
	end

	slot7_1 = function()
		for slot3_2 = 1, #slot0_1.contextData.cucoloris do
			local slot5_2, slot6_2
			slot5_2 = slot0_1.resultCucoloris
			slot5_2 = slot5_2:GetChild(slot3_2 - 1)
			slot6_2 = slot0_1.photoTfs[slot0_1.contextData.match[slot3_2]]
			slot4_1 = 0

			slot6_1(slot3_2, function (slot0)
				table.insert(slot0_1.LTList, LeanTween.move(slot6_2, slot6_2.parent:InverseTransformPoint(slot5_2.position), Dorm3dDanceConst.PHOTO_MOVE_TIME):setOnComplete(System.Action(slot0)).uniqueId)
				table.insert(slot0_1.LTList, LeanTween.rotateZ(go(slot6_2), 0, Dorm3dDanceConst.PHOTO_MOVE_TIME).uniqueId)
				table.insert(slot0_1.LTList, LeanTween.scale(slot6_2, Dorm3dDanceConst.PHOTO_SCALE, Dorm3dDanceConst.PHOTO_MOVE_TIME).uniqueId)
			end)
			slot6_1(slot3_2, function (slot0_3)
				local slot4, slot5
				slot5 = slot5_2
				slot4 = LeanTween.alpha(slot5:Find("Image"), 0.5, Dorm3dDanceConst.CUCOLORIS_FADE_100_50)

				table.insert(slot0_1.LTList, slot4:setOnComplete(System.Action(function ()
					slot0_3()
					table.insert(slot0_1.LTList, LeanTween.alpha(slot5_2:Find("Image"), 0, Dorm3dDanceConst.CUCOLORIS_FADE_50_0).uniqueId)
				end)).uniqueId)
			end)
			slot6_1(slot3_2, function (slot0_3)
				local slot4, slot1_3
				slot1_3 = function()
					setText(slot0_1.resultScoreText, slot2_1[slot3_2].score)
					slot0_1:ShowRank(slot2_1[slot3_2].rank)
					table.insert(slot0_1.LTList, LeanTween.delayedCall(Dorm3dDanceConst.RANK_ANIM_TIME, System.Action(slot0_3)).uniqueId)
				end

				slot4 = slot5_2

				setActive(slot4:Find("match"), true)
				table.insert(slot0_1.LTList, LeanTween.delayedCall(Dorm3dDanceConst.MATCH_ANIM_TIME, System.Action(function ()
					slot0_1.scoreAnim:Play("anim_score_enter")
					table.insert(slot0_1.LTList, LeanTween.delayedCall(Dorm3dDanceConst.SCORE_ANIM_TIME, System.Action(slot1_3)).uniqueId)
				end)).uniqueId)
			end)
		end

		seriesAsync(slot3_1, function ()
			setActive(slot0_1.btnAgain, true)
			setActive(slot0_1.btnExit, true)
		end)
	end

	slot8 = slot0_1._tf
	slot8 = slot8:GetComponent(typeof(DftAniEvent))

	slot8:SetEndEvent(function ()
		slot7_1()
	end)
end

slot0.ShowRank = function(slot0, slot1)
	setActive(slot0.rank:Find("S"), slot1 == slot1_0)
	setActive(slot0.rank:Find("A"), slot1 == slot2_0)
	setActive(slot0.rank:Find("B"), slot1 == slot3_0)
	setActive(slot0.rank:Find("C"), slot1 == slot4_0)
end

slot0.ClearLeanTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.LTList) do
		LeanTween.cancel(slot5)
	end

	slot0.LTList = {}
end

slot0.Dispose = function(slot0)
	slot0:ClearLeanTween()
end

return slot0
