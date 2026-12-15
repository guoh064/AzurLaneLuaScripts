local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0, slot7_0
slot0_0 = class("SenrankaguraPtPage", import(".TemplatePage.PtTemplatePage"))
slot1_0 = {
	1,
	9,
	19
}
slot2_0 = {
	"normal1",
	"normal2",
	"normal3"
}
slot3_0 = {
	"action1",
	"action2"
}
slot4_0 = {
	"hudongye_leijiPT_yin",
	"hudongye_leijiPT_jin"
}
slot5 = "ui/activityuipage/senrankaguraptpage_atlas"
slot6_0 = "ui-faguang2"
slot7_0 = 0.2

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.maskNode = slot0.bg:Find("mask")
	slot0.bgImgTf = slot0.bg:Find("bg_img")
	slot0.titleImgTf = slot0.bg:Find("title_img")
	slot0.role = slot0.maskNode:Find("role")
	slot0.title = slot0.maskNode:Find("title")
	slot0.spineAnim = GetComponent(slot0.role, "SpineAnimUI")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot4
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1 = slot0_1.ptData
	slot2 = slot0_1:GetBeiBeiStage(slot1:GetLevelProgress())

	slot0_1:SetBgImage(slot2)

	slot4 = slot0_1.spineAnim

	slot4:SetAction(slot2_0[slot2], 0)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot1.type,
				slot1.id,
				slot1.count
			}
		})

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		table.insert(slot0, function (slot0)
			slot0_1:PlayAnim(slot0)
		end)
		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
		end)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.spineAnim then
		slot0.spineAnim:SetActionCallBack(nil)

		slot0.spineAnim = nil
	end
end

slot0_0.GetBeiBeiStage = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot1_0) do
		if slot7 <= slot1 then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.PlayAnim = function(slot0_1, slot1_1)
	local slot2, slot5, slot6
	if slot0_1.spineAnim then
		local slot3_1, slot4_1
		slot2 = slot0_1.ptData:GetLevelProgress()
		slot3_1 = slot0_1:GetBeiBeiStage(slot2)
		slot4_1 = slot2_0[slot3_1]

		if slot0_1.playing then
			return
		end

		slot5 = table.indexof(slot1_0, slot2)

		if slot5 and slot5 > 1 then
			slot6 = slot0_1.spineAnim

			slot6:SetAction(slot3_0[slot5 - 1], 0)

			slot6 = pg.CriMgr.GetInstance()

			slot6:PlaySoundEffect_V3(slot6_0)

			slot6 = slot0_1.spineAnim

			slot6:SetActionCallBack(function (slot0)
				if slot0 == "action" then
					slot0_1.playing = true
				end

				if slot0 == "finish" then
					slot0_1.spineAnim:SetActionCallBack(nil)
					slot0_1.spineAnim:SetAction(slot4_1, 0)

					slot0_1.playing = false

					slot0_1:SetBgImage(slot3_1, slot7_0, slot1_1)
				end
			end)
		else
			slot1_1()
		end
	end
end

slot0_0.SetBgImage = function(slot0, slot1, slot2, slot3)
	local slot9, slot10
	slot2 = slot2 or 0

	for slot7 = 1, 3 do
		slot9 = findTF(slot0.titleImgTf, "img" .. slot7)
		slot10 = slot7 == slot1 and 1 or 0

		LeanTween.alpha(findTF(slot0.bgImgTf, "img" .. slot7), slot10, slot2):setEase(LeanTweenType.easeOutQuad)
		LeanTween.alpha(slot9, slot10, slot2):setEase(LeanTweenType.easeOutQuad)

		if slot2 > 0 and slot1 > 1 then
			setActive(slot0.bg:Find(slot4_0[slot1 - 1]), true)

			if slot3 then
				LeanTween.delayedCall(1, System.Action(slot3))
			end
		end
	end
end

return slot0_0
