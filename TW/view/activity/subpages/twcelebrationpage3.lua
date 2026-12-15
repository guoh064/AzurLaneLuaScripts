slot0 = class("TWCelebrationPage3", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.getBtn = slot0._tf:Find("AD/get")
	slot0.gotBtn = slot0._tf:Find("AD/got")
	slot0.share = slot0._tf:Find("AD/share")
	slot0.mask = slot0._tf:Find("AD/mask")
	slot0.finished = slot0._tf:Find("AD/finished")
	slot0.unfinished = slot0._tf:Find("AD/unfinished")
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot8, slot3_1, slot4_1, slot5_1
	slot1 = slot0_1.activity:getConfig("config_data")[1]
	slot2 = getProxy(TaskProxy)
	slot3_1 = slot2:getTaskById(slot1)

	if not slot3_1 then
		slot3_1 = slot2:getFinishTaskById(slot1)
		slot3_1 = slot3_1 or Task.New({
			id = slot1
		})
	end

	slot4_1 = slot3_1:isFinish()
	slot5_1 = slot3_1:isReceive()

	setActive(slot0_1.getBtn, slot3_1 and slot4_1 and not slot5_1)
	setActive(slot0_1.gotBtn, false)

	slot8 = slot3_1 and slot5_1

	setActive(slot0_1.mask, slot8)

	slot8 = slot3_1 and (not slot4_1 or slot5_1)

	setActive(slot0_1.shareBtn, slot8)

	slot8 = slot3_1 and slot4_1

	setActive(slot0_1.finished, slot8)
	setActive(slot0_1.unfinished, slot3_1 and not slot4_1)
	onButton(slot0_1, slot0_1.shareBtn, function ()
		slot0_1:share(slot4_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot3_1 and slot4_1 and not slot5_1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot3_1)
		end
	end, SFX_PANEL)
end

slot0.share = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot8, slot9, slot10, slot12, slot14
	slot2 = LoadAny("ui/TWCelebrationShare", "", typeof(GameObject))

	SetParent(slot2, GameObject.Find("UICamera"):GetComponent(typeof(Camera)).transform:GetChild(0), false)

	slot0_1.shareGo = slot2
	slot5 = slot0_1:findTF("name", slot2)
	slot6 = slot0_1:findTF("info/defeated", slot2)
	slot8 = slot0_1:findTF("desc", slot2)
	slot9 = slot0_1:findTF("ssr", slot2)
	slot10 = slot0_1:findTF("paint", slot2)
	slot12 = getProxy(PlayerProxy):getData()

	setText(slot0_1:findTF("info/got", slot2), slot12.shipCount)
	setText(slot6, slot12.attackCount)

	slot14 = getProxy(BayProxy):getShipById(slot12.character)

	setText(slot5, slot14:getName())
	setText(slot8, "ָ\\x93]\\xb9\\xd9" .. slot12.name .. "\\xba\\xcd\n\\xc3ؕ\\xf8Ş" .. slot14:getName() .. "\\xd4ڴ\\xf3\\xba\\xa3\\xd6Њ^\\x91\\xf0")
	setActive(slot9, slot14:getRarity() == 5)
	setPaintingPrefabAsync(slot10, slot14:getPainting(), "kanban", function ()
		local slot0
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeTWCelebrationShare)

		slot0 = slot0_1.activity:getConfig("config_data")[1]

		if not slot1_1 then
			slot0_1:emit(ActivityMediator.SHARE_TASK_DONE, slot0)
		end
	end)
end

slot0.OnDestroy = function(slot0)
	if slot0.shareGo then
		PoolMgr.GetInstance():ReturnUI("TWCelebrationShare", slot0.shareGo)
	end
end

return slot0
