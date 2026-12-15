slot0 = class("IdolTrainUI", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "IdolTrainUI"
end

slot0.OnInit = function(slot0)
	slot0:InitUI()
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.OnDestroy = function(slot0)
	slot0.onTrain = nil

	pg.UIMgr.GetInstance():UnblurPanel(slot0._tf, slot0._parentTF)
end

slot0.InitUI = function(slot0_1)
	slot0_1.trainBtn = slot0_1:findTF("panel/train_btn")
	slot0_1.skills = slot0_1:findTF("panel/skills")
	slot0_1.info = slot0_1:findTF("panel/info")
	slot0_1.skillBtns = {}

	eachChild(slot0_1.skills, function (slot0)
		table.insert(slot0_1.skillBtns, slot0)
	end)

	slot0_1.curBuff = slot0_1:findTF("preview/current", slot0_1.info)
	slot0_1.nextBuff = slot0_1:findTF("preview/next", slot0_1.info)
	slot0_1.currentBuffLv = slot0_1:findTF("title/lv/current", slot0_1.info)
	slot0_1.nextBuffLv = slot0_1:findTF("title/lv/next", slot0_1.info)
end

slot0.setCBFunc = function(slot0, slot1)
	slot0.onTrain = slot1
end

slot0.set = function(slot0_1, slot1, slot2)
	slot0_1.buffInfos = slot1
	slot0_1.targetIndex = slot2
	slot0_1.selectIndex = nil
	slot0_1.selectBuffId = nil
	slot0_1.selectBuffLv = nil
	slot0_1.selectNewBuffId = nil

	for slot6_1, slot7 in ipairs(slot0_1.skillBtns) do
		onButton(slot0_1, slot7, function ()
			for slot3, slot4 in ipairs(slot0_1.buffInfos) do
				if slot6_1 == slot4.group then
					if slot4.next then
						slot0_1.selectIndex = slot6_1
						slot0_1.selectBuffId = slot4.id
						slot0_1.selectNewBuffId = slot4.next
						slot0_1.selectBuffLv = slot4.lv
					else
						slot0_1.selectIndex = nil
						slot0_1.selectBuffId = nil
						slot0_1.selectNewBuffId = nil
						slot0_1.selectBuffLv = nil
					end
				end
			end

			slot0_1:flush()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.trainBtn, function ()
		local slot1
		if slot0_1.onTrain and slot0_1.selectBuffId then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = "是否要对" .. pg.benefit_buff_template[slot0_1.selectBuffId].name .. "进行训练" .. slot0_1.selectBuffId,
				onYes = function ()
					slot0_1.onTrain(slot0_1.targetIndex, slot0_1.selectNewBuffId, slot0_1.selectBuffId)
					slot0_1:Destroy()
				end
			})
		end
	end, SFX_PANEL)
	slot0_1:flush()
end

slot0.flush = function(slot0)
	if slot0.buffInfos then
		for slot4, slot5 in ipairs(slot0.buffInfos) do
			if slot5.next then
				setText(slot0:findTF("lv", slot0.skillBtns[slot5.group]), "Lv." .. slot5.lv)
			else
				setText(slot0:findTF("lv", slot0.skillBtns[slot5.group]), "MAX")
			end
		end
	end

	for slot4, slot5 in ipairs(slot0.skillBtns) do
		if slot4 == slot0.selectIndex then
			setActive(slot0:findTF("selected", slot5), true)
		else
			setActive(slot0:findTF("selected", slot5), false)
		end
	end

	if slot0.selectIndex then
		setActive(slot0.info, true)
		setActive(slot0.trainBtn, true)
		setText(slot0.curBuff, pg.benefit_buff_template[slot0.selectBuffId].desc)
		setText(slot0.nextBuff, pg.benefit_buff_template[slot0.selectNewBuffId].desc)
		setText(slot0.nextBuffLv, "Lv." .. slot0.selectBuffLv + 1)
		setText(slot0.currentBuffLv, "Lv." .. slot0.selectBuffLv)
	else
		setActive(slot0.info, false)
		setActive(slot0.trainBtn, false)
	end
end

return slot0
