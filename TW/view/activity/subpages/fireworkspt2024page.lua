local slot0_0
slot0_0 = class("FireworksPt2024Page", import(".FireworksPtPage"))
slot0_0.ANIM_SHOW = {
	{
		70166,
		70167,
		70165,
		70168,
		70169
	},
	{
		70170,
		70172,
		70171,
		70173,
		70174
	},
	{
		70175,
		70176,
		70177,
		70178
	}
}

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.fireBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SPRING_FESTIVAL_BACKHILL_2024, {
			openFireworkLayer = true
		})
	end, SFX_PANEL)
end

slot0_0.UpdateFrieworkPanel = function(slot0_1, slot1)
	local slot2, slot4_1, slot5_1
	slot0_1.fireworkAct = getProxy(ActivityProxy):getActivityById(slot0_1.fireworkActID)

	assert(slot0_1.fireworkAct and not slot0_1.fireworkAct:isEnd(), "烟花活动(type92)已结束")

	slot0_1.unlockCount = slot0_1.fireworkAct:getData1()
	slot0_1.unlockIds = slot0_1.fireworkAct:getData1List()
	slot2 = #slot0_1.fireworkPages

	if slot1 > slot2 or slot1 < 1 then
		return
	end

	slot0_1.pageIndex = slot1

	for slot6, slot7 in ipairs(slot0_1.fireworkPages) do
		setActive(slot7, tonumber(slot7.name) == slot1)
	end

	for slot6, slot7 in ipairs(slot0_1.dots) do
		setActive(slot7, tonumber(slot7.name) == slot1)
	end

	setButtonEnabled(slot0_1.nextPageBtn, slot1 ~= slot2)
	setButtonEnabled(slot0_1.lastPageBtn, slot1 ~= 1)
	setText(slot0_1.fireworkNumText, #slot0_1.unlockIds .. "/" .. #slot0_1.fireworkIds)

	slot0_1.ptNum = getProxy(PlayerProxy):getRawData():getResource(slot0_1.ptID)

	setText(slot0_1.ptText, slot0_1.ptNum)

	slot4_1 = slot0_1:getAnimId()
	slot5_1 = slot0_1.unlockCount > 0 and slot0_1.ptConsume <= slot0_1.ptNum

	for slot9 = #slot0_1.fireworkPages, 1, -1 do
		eachChild(slot0_1.fireworkPages[slot9], function (slot0)
			local slot1_2
			slot1_2 = tonumber(slot0.name)

			if table.contains(slot0_1.unlockIds, slot1_2) then
				setActive(slot0, false)
			else
				setActive(slot0, true)

				if slot5_1 and slot4_1 and slot1_2 == slot4_1 then
					slot0_1:playSwingAnim(slot0)
				else
					slot0_1:stopSwingAnim(slot0)
				end

				onButton(slot0_1, slot0, function ()
					slot0_1:OnUnlockClick(slot1_2)
				end, SFX_PANEL)
			end
		end)
	end
end

slot0_0.getAnimId = function(slot0)
	for slot4, slot5 in ipairs(slot0_0.ANIM_SHOW[slot0.pageIndex]) do
		if not table.contains(slot0.unlockIds, slot5) then
			return slot5
		end
	end

	return nil
end

slot0_0.playSwingAnim = function(slot0, slot1)
	slot1:Find("pos/Image"):GetComponent(typeof(Animation)):Play("swing")
end

slot0_0.stopSwingAnim = function(slot0, slot1)
	slot1:Find("pos/Image"):GetComponent(typeof(Animation)):Stop()
end

return slot0_0
