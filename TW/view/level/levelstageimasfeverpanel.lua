local slot0, slot1_0, slot2_0
slot0 = class("LevelStageIMasFeverPanel", import("view.base.BaseSubPanel"))

slot0.getUIName = function(slot0)
	return "LevelStageIMasFeverPanel"
end

slot0.OnInit = function(slot0)
	slot0.fillImg = slot0._tf:Find("Fill")
	slot0.banner = slot0._tf:Find("Banner")

	setActive(slot0.banner, false)
end

slot1_0 = {
	[0] = 0,
	0.38,
	0.5471839,
	0.7228736,
	1
}
slot2_0 = {
	"Yellow",
	"Red",
	"Blue"
}

slot0.UpdateView = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = getProxy(ChapterProxy)
	slot3_1 = slot3_1:GetLastDefeatedEnemy(slot1_1.id)
	slot4_1 = slot1_1.defeatEnemies
	slot5_1 = pg.gameset.doa_fever_count.key_value
	slot6_1 = slot1_0[Mathf.Min(slot5_1, slot4_1)]

	seriesAsync({
		function (slot0)
			local slot2_2, slot3_2
			LeanTween.cancel(go(slot0_1.fillImg))

			if not slot3_1 or slot5_1 < slot4_1 then
				slot0()

				return
			end

			slot2_2 = slot0_1.fillImg:GetComponent(typeof(Image))
			slot3_2 = slot1_0[math.max(slot4_1 - 1, 0)]

			LeanTween.value(go(slot0_1.fillImg), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
				slot2_2.fillAmount = Mathf.Lerp(slot3_2, slot6_1, slot0)
			end)):setOnComplete(System.Action(slot0))
		end,
		function (slot0)
			slot0_1.fillImg:GetComponent(typeof(Image)).fillAmount = slot6_1

			if slot3_1 and slot4_1 == slot5_1 then
				slot0_1:ShowPanel(slot1_1)
			end

			existCall(slot2_1)
		end
	})
end

slot0.ShowPanel = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot8
	slot0_1.viewParent:emit(LevelUIConst.FROZEN)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.banner)

	slot2 = slot2_0[1]
	slot3 = slot1:GetBuffOfLinkAct()

	if slot3 then
		slot2 = slot2_0[table.indexof(pg.gameset.doa_fever_buff.description, slot3)]
	end

	slot4 = slot0_1.banner:Find(slot2)
	slot5 = slot4:Find("Character")
	slot6 = slot5:GetComponent(typeof(Image))

	setImageSprite(slot5, LoadSprite("ui/LevelStageIMasFeverPanel_atlas", "character" .. tostring(math.random(1, 7))))
	setActive(slot0_1.banner, true)
	setActive(slot4, true)

	slot6.enabled = true

	slot8 = function()
		slot0_1:ClosePanel()
	end

	slot4:GetComponent(typeof(DftAniEvent)):SetEndEvent(slot8)
	onButton(slot0_1, slot0_1.banner, slot8)

	slot0_1.showingPanel = true
end

slot0.ClosePanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.banner, slot0._tf)
	setActive(slot0.banner, false)
	slot0.viewParent:emit(LevelUIConst.UN_FROZEN)

	slot0.showingPanel = nil
end

slot0.OnDestroy = function(slot0)
	if slot0.showingPanel then
		slot0:ClosePanel()
	end
end

return slot0
