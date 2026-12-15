slot0 = class("TeaTimePuzzlePage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.total = 15
	slot0.Text = slot0._tf:Find("AD/Text"):GetComponent(typeof(Text))
	slot0.container = slot0._tf:Find("AD/container")
	slot0.GOBtn = slot0._tf:Find("AD/go")
	slot0.got = slot0._tf:Find("AD/got")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot2, slot3, slot6, slot8, slot4_1, slot5_1
	slot2 = {}
	slot3 = ipairs
	slot4_1 = slot0_1.activity:getData1List() or {}

	for slot6, slot7 in slot3(slot4_1) do
		slot8 = slot7 - 59800

		assert(slot8 > 0, "puzzlaIndex should more than zero" .. slot7)
		table.insert(slot2, slot8)
	end

	slot3 = {}

	if slot0_1.activity:left4Day() then
		for slot7 = 1, slot0_1.total do
			table.insert(slot3, pg.gametip["activity_puzzle_get" .. slot7].tip)
		end
	end

	slot4_1 = getProxy(TaskProxy)
	slot5_1 = getProxy(ActivityProxy)

	onButton(slot0_1, slot0_1.GOBtn, function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot4_1:getTasks()
		slot1 = slot5_1:getActivityById(ActivityConst.TEATIME_TW)

		if not slot1 or slot1:isEnd() then
			return
		end

		slot2 = slot1:getConfig("config_data")
		slot3 = false

		for slot7, slot8_2 in pairs(slot0) do
			if _.any(_.flatten(slot2), function (slot0)
				return slot0 == slot8_2.id
			end) then
				slot3 = true

				break
			end
		end

		if slot3 then
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
				page = "activity"
			})
		else
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.NAVALACADEMYSCENE)
		end
	end, SFX_PANEL)

	slot6 = slot4_1:getTasks()
	slot8 = slot5_1:getActivityById(ActivityConst.TEATIME_TW):isEnd()

	setActive(slot0_1.GOBtn, not slot8)
	setActive(slot0_1.got, slot8)

	slot0_1.Text.text = "<color=#A9F548FF>" .. #slot2 .. "</color>/" .. slot0_1.total
	slot0_1.puzzlaView = PuzzlaView.New({
		bg = "bg_1",
		go = slot0_1.container,
		list = slot2,
		descs = slot3,
		fetch = slot0_1.activity.data1 == 1
	}, nil)

	slot0_1.puzzlaView.onFinish = function()
		if slot0_1.activity.data1 ~= 1 then
			slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.activity.id
			})
		end
	end
end

slot0.OnDestroy = function(slot0)
	clearImageSprite(slot0.bg)

	if slot0.puzzlaView then
		slot0.puzzlaView:dispose()
	end
end

return slot0
