slot0 = class("BeatMonsterPage", import("....base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot2, slot3
	slot0_1:Show()

	slot2 = slot0_1:PacketData(slot0_1.activity)

	if not slot0_1.controller then
		slot0_1.controller = BeatMonsterController.New()
		slot3 = slot0_1.controller.mediator

		slot3:SetUI(slot0_1._go)

		slot3 = slot0_1.controller

		slot3:SetUp(slot2, function (slot0)
			slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, slot0)
		end)
	else
		slot0_1.controller:NetData(slot2)
	end
end

slot0.PacketData = function(slot0, slot1)
	local slot4, slot5
	slot2 = slot1:GetDataConfig("hp")
	slot4 = slot1:GetCountForHitMonster()
	slot5 = slot1:GetDataConfig("story")

	return {
		hp = math.max(slot2 - slot1.data3, 0),
		maxHp = slot2,
		leftCount = slot4,
		storys = slot5
	}
end

slot0.OnDestroy = function(slot0)
	slot0.controller:Dispose()
end

return slot0
