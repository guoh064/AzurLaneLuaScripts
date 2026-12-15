slot0 = class("TongXinSpringLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "TongXinSpringUI"
end

slot0.init = function(slot0)
	slot0.closedFlag = false
end

slot0.didEnter = function(slot0_1)
	slot0_1.ad = findTF(slot0_1._tf, "ad")
	slot0_1.animator = GetComponent(slot0_1.ad, typeof(Animator))
	slot0_1.dftAniEvent = GetComponent(slot0_1.ad, typeof(DftAniEvent))

	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1:closeView()
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "ad/clickClose"), function ()
		if slot0_1.closedFlag then
			return
		end

		slot0_1.closedFlag = true

		slot0_1.animator:Play("anim_kinder_spring_out")
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "ad/btnBack"), function ()
		if slot0_1.closedFlag then
			return
		end

		slot0_1.closedFlag = true

		slot0_1.animator:Play("anim_kinder_spring_out")
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "ad/btnHome"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.ad)
	GetComponent(findTF(slot0_1.ad, "bg/img"), typeof(Image)):SetNativeSize()
	GetComponent(findTF(slot0_1.ad, "title/img"), typeof(Image)):SetNativeSize()
end

slot0.createUI = function(slot0_1)
	local slot1, slot7
	slot0_1.iconTpl = findTF(slot0_1._tf, "ad/list/iconTpl")

	setActive(slot0_1.iconTpl, false)

	slot0_1.iconContent = findTF(slot0_1._tf, "ad/list")
	slot1 = slot0_1.activity:GetTotalSlotCount()
	slot0_1.iconTfs = {}

	for slot5 = 1, slot1 do
		local slot6_1
		slot6_1 = slot5
		slot7 = tf(instantiate(slot0_1.iconTpl))

		setActive(slot7, true)
		SetParent(slot7, slot0_1.iconContent)
		onButton(slot0_1, slot7, function ()
			slot0_1:clickIcon(slot6_1)
		end)
		table.insert(slot0_1.iconTfs, slot7)
	end
end

slot0.updateUI = function(slot0)
	local slot1, slot3, slot9, slot10, slot11, slot12
	slot1 = slot0.activity:GetShipIds()
	slot2 = slot0.activity:GetSlotCount()
	slot3 = slot0.activity:GetTotalSlotCount()

	for slot7 = 1, slot3 do
		slot8 = slot0.iconTfs[slot7]
		slot9 = findTF(slot8, "add")
		slot10 = findTF(slot8, "lock")
		slot11 = findTF(slot8, "char")

		setActive(slot9, false)
		setActive(slot10, false)
		setActive(slot11, false)

		if slot7 <= slot2 then
			if slot1[slot7] and slot1[slot7] ~= 0 then
				slot12 = getProxy(BayProxy):RawGetShipById(slot1[slot7])

				if slot12 then
					setImageSprite(findTF(slot11, "mask/icon"), LoadSprite("qicon/" .. slot12:getPainting()))
					setActive(slot11, true)
				else
					setActive(slot9, true)
				end
			else
				setActive(slot9, true)
			end
		else
			setActive(slot10, true)
		end
	end
end

slot0.clickIcon = function(slot0, slot1)
	local slot4, slot5
	if slot1 <= slot0.activity:GetSlotCount() then
		slot4 = slot0.activity:GetShipIds()[slot1]
		slot5 = slot4 > 0 and getProxy(BayProxy):RawGetShipById(slot4)

		slot0:emit(TongXinSpringMediator.OPEN_CHUANWU, slot1, slot5 and slot5 or nil)
	else
		slot0:emit(TongXinSpringMediator.UNLOCK_SLOT, slot0.activity.id)
	end

	print("点击了第" .. slot1 .. "个")
end

slot0.InitActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0:createUI()
	slot0:updateUI()
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0:updateUI()
end

slot0.willExit = function(slot0)
	slot0.dftAniEvent:SetEndEvent(nil)

	slot0.closedFlag = true

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.ad, slot0._tf)
end

slot0.onBackPressed = function(slot0)
	if slot0.closedFlag then
		return
	end

	slot0.closedFlag = true

	slot0.animator:Play("anim_kinder_spring_out")
end

return slot0
