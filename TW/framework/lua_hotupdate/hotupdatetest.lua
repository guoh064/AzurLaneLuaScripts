local slot0_0, slot1_0
slot0_0 = 0

HUT_Var1 = function()
	slot0_0 = slot0_0 + 2

	print("x = ", slot0_0)
end

HUT_Var3 = function()
	slot0_0 = slot0_0 + 10

	print("x = ", slot0_0)
end

slot1_0 = HUT_Var1

HUT_Func = function()
	slot1_0()
end

HUT_FUNC2 = function()
	print("y = 4")
end
