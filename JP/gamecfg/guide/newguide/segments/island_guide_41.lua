return {
	id = "ISLAND_GUIDE_41",
	events = {
		{
			alpha = 0,
			doFunc = function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = pg.gametip.island_trade_help_1.tip
				})
			end
		}
	}
}
