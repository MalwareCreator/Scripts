local v0 = string.char;
local v1 = string.byte;
local v2 = string.sub;
local v3 = bit32 or bit;
local v4 = v3.bxor;
local v5 = table.concat;
local v6 = table.insert;
local function v7(v26, v27)
	local v28 = {};
	for v87 = 1, #v26 do
		v6(v28, v0(v4(v1(v2(v26, v87, v87 + 1)), v1(v2(v27, 1 + (v87 % #v27), 1 + (v87 % #v27) + 1))) % 256));
	end
	return v5(v28);
end
local v8 = game:GetService(v7("\225\207\218\60\227\169\212", "\126\177\163\187\69\134\219\167"));
local v9 = game:GetService(v7("\17\216\36\246\249\49\219\35\198\249", "\156\67\173\74\165"));
local v10 = game:GetService(v7("\7\163\72\4\168\35\84\19\162\64", "\38\84\215\41\118\220\70"));
local v11 = v8.LocalPlayer;
local v12 = false;
local v13 = 1990 - (1443 - (17 + 86));
local v14, v15, v16 = false, false, false;
local v17, v18 = false, false;
local function v19(v29)
	v10:SetCore(v7("\99\19\44\22\208\95\2\43\20\247\83\23\54\27\241\94", "\158\48\118\66\114"), {[v7("\159\45\4\58\118", "\155\203\68\112\86\19\197")]=v7("\106\232\24\221\0\80\208\218", "\152\38\189\86\156\32\24\133"),[v7("\200\82\191\82", "\38\156\55\199")]=v29,[v7("\140\104\110\41\7\125\245\77", "\35\200\29\28\72\115\20\154")]=(3 + 0)});
end
task.spawn(function()
	while task.wait(0.5 + (0 - 0)) do
		if v16 then
			for v128, v129 in pairs(game:GetDescendants()) do
				if v129:IsA(v7("\41\173\222\199\132\33\61\13\166\225\205\130\33\36\13", "\84\121\223\177\191\237\76")) then
					v129.HoldDuration = 0;
				end
			end
		end
	end
end);
local function v20()
	local v30 = 0 + (0 - 0);
	local v31;
	while true do
		if (v30 == 0) then
			local v120 = 0;
			while true do
				if ((166 - (122 + 44)) == v120) then
					v12 = false;
					v31 = v11.Character;
					v120 = 1 - 0;
				end
				if (v120 == 1) then
					v30 = 2 - 1;
					break;
				end
			end
		end
		if (v30 == 1) then
			local v121 = 0 - 0;
			while true do
				if (v121 == (1 + 0)) then
					v30 = 1 + 1;
					break;
				end
				if (v121 == (0 - 0)) then
					if v31 then
						local v162 = 65 - (30 + 35);
						local v163;
						while true do
							if (v162 == 0) then
								v163 = v31:FindFirstChild(v7("\147\67\196\161\52\95\57\197\137\89\198\180\10\81\34\213", "\161\219\54\169\192\90\48\80"));
								if v163 then
									v163.Velocity = Vector3.new((0 + 0) - (1257 - (1043 + 214)), (0 - 0) - (1212 - (323 + 889)), (0 - 0) + (580 - (361 + 219)));
								end
								break;
							end
						end
					end
					if (v17 and v11.Character:FindFirstChild(v7("\97\87\13\36\71\77\9\33", "\69\41\34\96"))) then
						v11.Character.Humanoid.Health = (320 - (53 + 267)) + 0 + 0;
					end
					v121 = 414 - (15 + 398);
				end
			end
		end
		if (v30 == (984 - (18 + 964))) then
			if v18 then
				v11:Kick("LUNA HUB: Destino alcanÃ§ado (Auto-Kick Ativo)");
			end
			break;
		end
	end
end
local function v21(v32, v33)
	local v34 = 0 - 0;
	local v35;
	local v36;
	local v37;
	local v38;
	local v39;
	local v40;
	while true do
		if (v34 == (3 + 1)) then
			while v40.Connected do
				task.wait();
			end
			break;
		end
		if (v34 == 3) then
			v40 = nil;
			v40 = v9.Heartbeat:Connect(function()
				local v130 = tick() - v39;
				local v131 = math.min(v130 / v38, (559 + 327) - ((1111 - (20 + 830)) + 488 + 136));
				if (not v12 or not v35 or not v35.Parent) then
					v40:Disconnect();
					return;
				end
				v35.Velocity = Vector3.new(0, 0, (126 - (116 + 10)) - (0 + 0));
				v35.CFrame = CFrame.new(v36:Lerp(v32, v131));
				if (v131 >= (1081 - (1020 + 60))) then
					v40:Disconnect();
				end
			end);
			v34 = 742 - (542 + 196);
		end
		if (v34 == (3 - 1)) then
			v38 = v37 / v33;
			v39 = tick();
			v34 = 1 + 2;
		end
		if (v34 == (0 + 0)) then
			v35 = v11.Character and v11.Character:FindFirstChild(v7("\148\214\218\11\12\36\181\199\229\5\13\63\140\194\197\30", "\75\220\163\183\106\98"));
			if (not v35 or not v12) then
				return;
			end
			v34 = 1 + 0;
		end
		if (v34 == (2 - 1)) then
			local v122 = 0 - 0;
			while true do
				if (v122 == (1551 - (1126 + 425))) then
					v36 = v35.Position;
					v37 = (v36 - v32).Magnitude;
					v122 = 406 - (118 + 287);
				end
				if (1 == v122) then
					v34 = 7 - 5;
					break;
				end
			end
		end
	end
end
local function v22(v41)
	local v42 = (2544 - (118 + 1003)) - (630 + (2320 - 1527));
	local v43;
	while true do
		local v88 = 377 - (142 + 235);
		local v89;
		while true do
			if (v88 == (0 - 0)) then
				v89 = 0 + 0;
				while true do
					if (v89 == 0) then
						if (v42 == (0 - (977 - (553 + 424)))) then
							local v165 = 0;
							while true do
								if (v165 == (1 - 0)) then
									v42 = 1748 - (760 + 870 + 117);
									break;
								end
								if (v165 == (0 + 0)) then
									v43 = v41.Position.Z;
									if (((v43 >= -(269 - 212)) and (v43 <= 65)) or (v43 < (3 + 1 + 2 + 2))) then
										local v187 = 0 + 0;
										local v188;
										while true do
											if (v187 == (0 - 0)) then
												v188 = 0 - 0;
												while true do
													if (v188 == (0 - 0)) then
														local v193 = 0 + 0;
														local v194;
														while true do
															if (v193 == (0 - 0)) then
																v194 = (753 - (239 + 514)) - 0;
																while true do
																	if (v194 == (0 + 0)) then
																		local v195 = 1329 - (797 + 532);
																		while true do
																			if ((0 + 0) == v195) then
																				v19(v7("\39\136\185\24\131\66\150\138\51\214\66\191\152\38\204\7\168\143\56\153\13\175\203\13\214\12\187\203\7\203\13\179\137\62\221\3\250\143\50\205\7\185\159\54\221\3\251", "\185\98\218\235\87"));
																				return false;
																			end
																		end
																	end
																end
																break;
															end
														end
													end
												end
												break;
											end
										end
									end
									v165 = 1 + 0;
								end
							end
						end
						if (v42 == ((4500 - 2586) - (1789 + 124))) then
							return true;
						end
						break;
					end
				end
				break;
			end
		end
	end
end
local function v23()
	local v44 = 1202 - (373 + 829);
	local v45;
	local v46;
	local v47;
	local v48;
	while true do
		if (v44 == 0) then
			local v123 = 731 - (476 + 255);
			while true do
				if (v123 == (1130 - (369 + 761))) then
					v45 = 0 + 0;
					v46 = nil;
					v123 = 1;
				end
				if (v123 == (1 - 0)) then
					v44 = 1 - 0;
					break;
				end
			end
		end
		if (v44 == 1) then
			v47 = nil;
			v48 = nil;
			v44 = 240 - (64 + 174);
		end
		if (v44 == 2) then
			while true do
				if (v45 == (766 - (107 + 638 + (30 - 9)))) then
					local v151 = 336 - (144 + 192);
					local v152;
					while true do
						if (v151 == (216 - (42 + 174))) then
							v152 = 0 + 0;
							while true do
								if (v152 == (0 + 0)) then
									v46 = 0 + 0 + 0;
									v47 = nil;
									v152 = 1505 - (363 + 1141);
								end
								if (v152 == (1581 - (1183 + 397))) then
									v45 = (5 - 3) - (1 + 0);
									break;
								end
							end
							break;
						end
					end
				end
				if (v45 == ((3 + 0) - 2)) then
					v48 = nil;
					while true do
						if (v46 == ((1976 - (1913 + 62)) + 2)) then
							local v166 = 0 + 0;
							local v167;
							while true do
								if (v166 == (0 - 0)) then
									v167 = 1933 - (565 + 1368);
									while true do
										if ((0 - 0) == v167) then
											v21(Vector3.new(v47.Position.X, (1681 - (1477 + 184)) + 5, 183.6 - 48), v13);
											v21(Vector3.new((1124.2 + 82) - ((943 - (564 + 292)) + 968), 42 - 17, 135.6), v13);
											v167 = 2 - 1;
										end
										if (v167 == 1) then
											v46 = (321 - (244 + 60)) - (10 + 3);
											break;
										end
									end
									break;
								end
							end
						end
						if (v46 == ((478 - (41 + 435)) + 0)) then
							local v168 = 0;
							local v169;
							while true do
								if (v168 == (1001 - (938 + 63))) then
									v169 = 0 + 0;
									while true do
										if (v169 == (1126 - (936 + 189))) then
											v46 = (467 + 949) - (447 + (2579 - (1565 + 48)));
											break;
										end
										if (v169 == (0 + 0)) then
											v48 = v47.Position.Z;
											v21(Vector3.new(v47.Position.X, (1194 - (782 + 356)) - (298 - (176 + 91)), v48), v13);
											v169 = 1;
										end
									end
									break;
								end
							end
						end
						if (v46 == (0 - 0)) then
							local v170 = 0 - 0;
							while true do
								if ((1093 - (975 + 117)) == v170) then
									v46 = 1876 - (157 + 1718);
									break;
								end
								if (v170 == 0) then
									if v12 then
										return;
									end
									v47 = v11.Character and v11.Character:FindFirstChild(v7("\227\41\42\231\208\165\194\56\21\233\209\190\251\61\53\242", "\202\171\92\71\134\190"));
									v170 = 1;
								end
							end
						end
						if ((10 - (5 + 1)) == v46) then
							v21(Vector3.new(1968 - (1703 + 114), (2577 - 1851) - ((1285 - 909) + (1343 - (697 + 321))), 373 - 236), v13);
							v20();
							break;
						end
						if (v46 == ((1 - 0) - 0)) then
							if (not v47 or not v22(v47)) then
								return;
							end
							v12 = true;
							v46 = 5 - 3;
						end
					end
					break;
				end
			end
			break;
		end
	end
end
local function v24()
	local v49 = 0 - 0;
	local v50;
	local v51;
	while true do
		if (v49 == 4) then
			v21(Vector3.new(1016 + 1592, -((3.8 - 1) + (0 - 0)), 25), v13);
			v20();
			break;
		end
		if (v49 == (1227 - (322 + 905))) then
			if v12 then
				return;
			end
			v50 = v11.Character and v11.Character:FindFirstChild(v7("\1\212\33\137\39\206\37\140\27\206\35\156\25\192\62\156", "\232\73\161\76"));
			v49 = 1;
		end
		if (v49 == 2) then
			v51 = v50.Position.Z;
			v21(Vector3.new((655.2 - (602 + 9)) + (1296 - (449 + 740)), 54 - 29, 135.6), v13);
			v49 = 3;
		end
		if (v49 == (873 - (826 + 46))) then
			if (not v50 or not v22(v50)) then
				return;
			end
			v12 = true;
			v49 = 2;
		end
		if (v49 == (950 - (245 + 702))) then
			v21(Vector3.new(2608, 78 - 53, (48.599999999999994 + 101) - (9 + 5)), v13);
			v21(Vector3.new((4882 - (260 + 1638)) - ((525 - (382 + 58)) + (933 - 642)), -((1053.8 + 214) - ((501 - 258) + (3037 - 2015))), (1718.6 - (902 + 303)) - (829 - 451)), v13);
			v49 = 9 - 5;
		end
	end
end
v9.Stepped:Connect(function()
	if ((v14 or v12) and v11.Character) then
		for v125, v126 in pairs(v11.Character:GetDescendants()) do
			if v126:IsA(v7("\153\216\81\88\46\186\203\86", "\126\219\185\34\61")) then
				v126.CanCollide = false;
			end
		end
	end
	if (v15 and v11.Character) then
		local v117 = 0 + 0;
		local v118;
		local v119;
		while true do
			if (v117 == (1690 - (1121 + 569))) then
				v118 = 0;
				v119 = nil;
				v117 = 1;
			end
			if ((215 - (22 + 192)) == v117) then
				while true do
					if (v118 == (683 - (483 + 200))) then
						v119 = v11.Character:FindFirstChild(v7("\36\219\83\115\112\120\250\227\62\193\81\102\78\118\225\243", "\135\108\174\62\18\30\23\147"));
						if v119 then
							v119.CFrame = v119.CFrame * CFrame.Angles(1180 - ((2586 - (1404 + 59)) + 57), math.rad(82 + 18), (695 - 441) - ((218 - 55) + (856 - (468 + 297))));
						end
						break;
					end
				end
				break;
			end
		end
	end
end);
local function v25()
	local v52 = Instance.new(v7("\133\234\56\206\29\160\20\210\191", "\167\214\137\74\171\120\206\83"), game:GetService(v7("\168\255\32\88\223\178\130", "\199\235\144\82\61\152")));
	local v53 = Instance.new(v7("\51\19\161\63\37\3\173\63\8\24", "\75\103\118\217"), v52);
	v53.Size = UDim2.new((2492 - (334 + 228)) - ((6303 - 4434) + (141 - 80)), 90 - 40, 0 + 0, (250 - (141 + 95)) + 36 + 0);
	v53.Position = UDim2.new(0.05 - (0 - 0), 0 - 0, 0.2 - 0, 0 + 0 + 0);
	v53.BackgroundColor3 = Color3.new((0 - 0) - (0 + 0), 0 + 0 + (0 - 0), 0);
	v53.Text = v7("\235\97\94\53", "\126\167\52\16\116\217");
	v53.TextColor3 = Color3.new((871 + 604) - (1329 + (308 - (92 + 71))), (481 + 491) - (140 + (1396 - 565)), 1);
	v53.Font = v7("\239\33\52\136\181\20\222\199\34\36", "\156\168\78\64\224\212\121");
	v53.Visible = false;
	v53.Draggable = true;
	v53.Active = true;
	Instance.new(v7("\50\199\134\193\21\224\160\220", "\174\103\142\197"), v53).CornerRadius = UDim.new((2616 - (574 + 191)) - (1409 + 441), (593 + 125) - ((37 - 22) + 360 + 343));
	local function v64(v90, v91, v92)
		local v93 = 849 - (254 + 595);
		local v94;
		local v95;
		while true do
			if (v93 == (127 - (55 + 71))) then
				while true do
					if (v94 == 1) then
						local v153 = 0 - 0;
						while true do
							if (v153 == (1791 - (573 + 1217))) then
								v94 = (22 - 14) - 6;
								break;
							end
							if (v153 == 0) then
								v95.Position = UDim2.new(0.92, 0 + 0, 0.45 - 0, v91);
								v95.BackgroundColor3 = Color3.new(438 - ((1201 - (714 + 225)) + 176), (5029 - 3308) - (345 + (1917 - 541)), (75 + 613) - ((286 - 88) + (1296 - (118 + 688))));
								v153 = 49 - (25 + 23);
							end
						end
					end
					if (v94 == ((2 + 7) - (1891 - (927 + 959)))) then
						v95.MouseButton1Click:Connect(v92);
						break;
					end
					if (v94 == ((4075 - 2866) - ((1428 - (16 + 716)) + (984 - 474)))) then
						local v154 = 97 - (11 + 86);
						while true do
							if (v154 == 1) then
								v94 = 1 + 3;
								break;
							end
							if (v154 == (0 - 0)) then
								v95.Font = v7("\113\39\75\48\36\83\218\89\36\91", "\152\54\72\63\88\69\62");
								Instance.new(v7("\225\237\205\83\198\202\235\78", "\60\180\164\142"), v95).CornerRadius = UDim.new((286 - (175 + 110)) - 0, 1262 - ((2754 - 1663) + (843 - 672)));
								v154 = 1797 - (503 + 1293);
							end
						end
					end
					if (v94 == (6 - (11 - 7))) then
						local v155 = 0;
						while true do
							if ((1 + 0) == v155) then
								v94 = 701 - ((1269 - (810 + 251)) + 341 + 149);
								break;
							end
							if (v155 == (0 + 0)) then
								v95.Text = v90;
								v95.TextColor3 = Color3.new(3 - (2 + 0), 375 - ((656 - (43 + 490)) + (984 - (711 + 22))), (15 - 11) - 3);
								v155 = 1;
							end
						end
					end
					if (v94 == ((859 - (240 + 619)) + 0 + 0)) then
						local v156 = 0 - 0;
						local v157;
						while true do
							if (v156 == (0 + 0)) then
								v157 = (1744 - (1344 + 400)) + 0;
								while true do
									if (v157 == ((1242 - (255 + 150)) - (520 + 140 + 176))) then
										v94 = 1 + 0;
										break;
									end
									if (v157 == ((0 - 0) + (0 - 0))) then
										v95 = Instance.new(v7("\108\91\29\61\5\248\6\76\81\11", "\114\56\62\101\73\71\141"), v52);
										v95.Size = UDim2.new(0, (1996 - (404 + 1335)) - (14 + 188), (1081 - (183 + 223)) - ((649 - 115) + 94 + 47), 20 + 35);
										v157 = (338 - (10 + 327)) + 0;
									end
								end
								break;
							end
						end
					end
				end
				break;
			end
			if (0 == v93) then
				v94 = 0 + 0 + 0;
				v95 = nil;
				v93 = 339 - (118 + 220);
			end
		end
	end
	v64(v7("\154\208", "\164\216\137\187"), 0 + 0 + (449 - (108 + 341)), v23);
	v64(v7("\243\202\5", "\107\178\134\81\210\198\158"), 29 + 34 + (8 - 6), v24);
	local v65 = Instance.new(v7("\30\28\131\203\175", "\202\88\110\226\166"), v52);
	v65.Size = UDim2.new(1493 - (711 + 782), (864 - 413) - (705 - (270 + 199)), (0 + 0) - (1819 - (580 + 1239)), (3166 - 2101) - (655 + 30));
	v65.Position = UDim2.new(0.05 + 0 + 0 + 0, (0 - 0) + 0 + 0, 396.2 - (115 + (1448 - (645 + 522))), (1790 - (1010 + 780)) - (0 + 0));
	v65.BackgroundColor3 = Color3.fromRGB((42 - 33) + 1, (70 - 46) - (1850 - (1045 + 791)), 36 - (65 - 39));
	v65.Draggable = true;
	v65.Active = true;
	Instance.new(v7("\246\38\161\248\216\205\10\144", "\170\163\111\226\151"), v65);
	local v71 = Instance.new(v7("\37\53\170\44\108\34\61\5\63\188", "\73\113\80\210\88\46\87"), v65);
	v71.Size = UDim2.new(867 - (550 + (483 - 166)), (548 - (351 + 154)) - 13, (1574 - (1281 + 293)) - (266 - (28 + 238)), 67 - 37);
	v71.Position = UDim2.new(0.82 - 0, (1844 - (1381 + 178)) - (126 + 8 + 151), (1343.02 + 322) - (414 + 556 + (2395 - 1700)), 0);
	v71.BackgroundColor3 = Color3.fromRGB((20 + 18) - (488 - (381 + 89)), 2010 - (517 + 65 + 953 + 455), (117 - 48) - 49);
	v71.Text = "X";
	v71.TextColor3 = Color3.fromRGB((1476 - (1074 + 82)) - 65, 188 - (302 - 164), 1874 - ((2979 - (214 + 1570)) + 629));
	v71.Font = v7("\166\35\217\26\230\140\14\194\30\227", "\135\225\76\173\114");
	Instance.new(v7("\47\196\155\191\190\179\162\8", "\199\122\141\216\208\204\221"), v71);
	v71.MouseButton1Click:Connect(function()
		local v96 = 1455 - (990 + 465);
		local v97;
		while true do
			if (v96 == 0) then
				v97 = 0;
				while true do
					if (v97 == (1 - (0 + 0))) then
						v53.Visible = true;
						break;
					end
					if (v97 == (0 + 0)) then
						local v159 = 0 + 0;
						while true do
							if (v159 == (3 - 2)) then
								v97 = 242 - (187 + 54);
								break;
							end
							if (v159 == (1726 - (1668 + 58))) then
								v65.Visible = false;
								v53.Position = v65.Position;
								v159 = 627 - (512 + 114);
							end
						end
					end
				end
				break;
			end
		end
	end);
	v53.MouseButton1Click:Connect(function()
		v65.Visible = true;
		v65.Position = v53.Position;
		v53.Visible = false;
	end);
	local v78 = Instance.new(v7("\158\222\2\255\116\250\164\211\23\214\106\247\160\216", "\150\205\189\112\144\24"), v65);
	v78.Size = UDim2.new((2036 - 1255) - ((334 - 172) + (2150 - 1532)), 0 + 0 + 0, 0.82 + 0 + 0, (0 + 0) - (0 - 0));
	v78.Position = UDim2.new((1994 - (109 + 1885)) - (1469 - (1269 + 200)), (0 - 0) + 0, (2451.15 - (98 + 717)) - ((2199 - (802 + 24)) + 263), 1000 - ((777 - 326) + (692 - 143)));
	v78.BackgroundTransparency = 1;
	v78.CanvasSize = UDim2.new(0 + 0 + 0 + 0, 0 - (0 + 0), 1.5, (0 + 0) - (0 - 0));
	Instance.new(v7("\16\173\147\69\23\156\61\17\60\139\170\88", "\112\69\228\223\44\100\232\113"), v78).Padding = UDim.new((4615 - 3231) - (267 + 479 + 260 + 378), 5 + 0);
	v78.UIListLayout.HorizontalAlignment = v7("\247\26\9\199\179\110", "\230\180\127\103\179\214\28");
	local function v85(v102, v103)
		local v104 = 0 + 0;
		local v105;
		local v106;
		while true do
			if (v104 == ((0 + 0) - (0 + 0))) then
				local v134 = 1433 - (797 + 636);
				local v135;
				while true do
					if (v134 == 0) then
						v135 = 0 - 0;
						while true do
							if ((1619 - (1427 + 192)) == v135) then
								v105 = Instance.new(v7("\184\0\71\82\198\84\244\152\10\81", "\128\236\101\63\38\132\33"), v78);
								v105.Size = UDim2.new((119.89999999999998 + 222) - ((505 - 287) + 111 + 12), (717 + 864) - (1535 + (372 - (192 + 134))), (1276 - (316 + 960)) + 0, 17 + 13);
								v135 = 1 + 0;
							end
							if ((1 + 0) == v135) then
								v104 = (3 - 2) + (551 - (83 + 468));
								break;
							end
						end
						break;
					end
				end
			end
			if (v104 == (1809 - (1202 + 604))) then
				Instance.new(v7("\153\128\50\75\164\229\202\190", "\175\204\201\113\36\214\139"), v105);
				v106 = false;
				v104 = 564 - ((1428 - 1122) + (422 - 168));
			end
			if (v104 == (1 + 1)) then
				v105.TextColor3 = Color3.new((0.7 - 0) - (325 - (45 + 280)), 0.7 + 0, 1467.7 - (786 + 113 + 208 + 360));
				v105.Font = v7("\96\195\33\212\5\74", "\100\39\172\85\188");
				v104 = 3;
			end
			if (v104 == (2 + 1 + 1)) then
				v105.MouseButton1Click:Connect(function()
					local v145 = 0 + 0;
					local v146;
					while true do
						if ((0 - 0) == v145) then
							v146 = (1911 - (340 + 1571)) - (0 + 0);
							while true do
								if (v146 == (604 - (268 + (2107 - (1733 + 39))))) then
									local v182 = 0 - 0;
									while true do
										if ((1034 - (125 + 909)) == v182) then
											v105.BackgroundColor3 = (v106 and Color3.fromRGB(1993 - (1096 + 852), (151 + 184) - ((85 - 25) + 230), (599 + 18) - (426 + (658 - (409 + 103))))) or Color3.fromRGB(20, (239 - (46 + 190)) + (112 - (51 + 44)), (417 + 1059) - ((1599 - (1114 + 203)) + (1900 - (228 + 498))));
											v105.TextColor3 = (v106 and Color3.new((176 + 636) - (315 + 254 + (905 - (174 + 489))), (5 - 3) - 1, 1906 - (830 + 1075))) or Color3.new(0.7 + (524 - (303 + 221)), 1024.7 - ((1975 - (231 + 1038)) + 265 + 53), (2413.7 - (171 + 991)) - (721 + (2184 - 1654)));
											v182 = 2 - 1;
										end
										if (v182 == (2 - 1)) then
											v146 = 1273 - (757 + 188 + (1142 - 816));
											break;
										end
									end
								end
								if (v146 == ((11 - 7) - (2 - 0))) then
									v103(v106);
									break;
								end
								if (v146 == ((0 - 0) + (1248 - (111 + 1137)))) then
									local v183 = 158 - (91 + 67);
									while true do
										if (v183 == 0) then
											v106 = not v106;
											v105.Text = v102 .. ((v106 and v7("\247\56\150\174", "\83\205\24\217\224")) or v7("\188\133\226\27\192", "\93\134\165\173"));
											v183 = 2 - 1;
										end
										if (v183 == (1 + 0)) then
											v146 = (1224 - (423 + 100)) - (2 + 269 + (1187 - 758));
											break;
										end
									end
								end
							end
							break;
						end
					end
				end);
				break;
			end
			if (v104 == (1 + 0 + (771 - (326 + 445)))) then
				v105.BackgroundColor3 = Color3.fromRGB((6633 - 5113) - (1408 + (204 - 112)), 1106 - ((1075 - 614) + (1336 - (530 + 181))), (2189 - (614 + 267)) - ((1025 - (19 + 13)) + (479 - 184)));
				v105.Text = v102 .. v7("\228\178\238\228\28", "\30\222\146\161\162\90\174\210");
				v104 = 4 - 2;
			end
		end
	end
	v85(v7("\204\96\67\62\196\96\68\74\209\111\91\47", "\106\133\46\16"), function(v107)
		v16 = v107;
	end);
	v85(v7("\118\15\80\208\115\112", "\32\56\64\19\156\58"), function(v108)
		v14 = v108;
	end);
	v85(v7("\105\248\204\120\26\208\175\110", "\224\58\168\133\54\58\146"), function(v109)
		v15 = v109;
	end);
	v85(v7("\116\121\121\207\80\180\199\42\118\22\104\213\80\161\166\57", "\107\57\54\43\157\21\230\231"), function(v110)
		v17 = v110;
	end);
	v85(v7("\240\162\50\222\249\253\224\155\168\57\208\158\253\253", "\175\187\235\113\149\217\188"), function(v111)
		v18 = v111;
	end);
	local function v86(v112, v113, v114)
		local v115 = 0 + (0 - 0);
		local v116;
		while true do
			if (((305 + 867) - ((734 - 316) + (1561 - 808))) == v115) then
				v116.Text = v112;
				v116.BackgroundColor3 = v113;
				v115 = (1813 - (1293 + 519)) + (1 - 0);
			end
			if (v115 == (4 - 2)) then
				local v142 = 0;
				while true do
					if (v142 == (1 - 0)) then
						v115 = (2293 - 1761) - ((956 - 550) + 66 + 57);
						break;
					end
					if (v142 == 0) then
						v116.TextColor3 = Color3.new(1 + 0 + 0, (2 - 1) + 0 + 0, 1 + 0 + 0);
						v116.Font = v7("\27\160\149\68\226\116\90\51\163\133", "\24\92\207\225\44\131\25");
						v142 = 1 + 0;
					end
				end
			end
			if (v115 == (1772 - (1749 + 20))) then
				Instance.new(v7("\126\250\155\67\9\115\78\193", "\29\43\179\216\44\123"), v116);
				v116.MouseButton1Click:Connect(v114);
				break;
			end
			if (0 == v115) then
				v116 = Instance.new(v7("\137\220\56\88\159\204\52\88\178\215", "\44\221\185\64"), v78);
				v116.Size = UDim2.new(0.9, (1096 - (709 + 387)) + (1858 - (673 + 1185)), (3833 - 2511) - ((4010 - 2761) + (119 - 46)), 22 + 8);
				v115 = 1 + 0;
			end
		end
	end
	v86(v7("\44\200\122\109\86\51\167\105\120\92\51\198", "\19\97\135\40\63"), Color3.fromRGB((72 - 18) + 24 + 72, (2283 - 1138) - ((914 - 448) + 679), 1880 - (446 + 1434)), function()
		if v11.Character:FindFirstChild(v7("\134\73\62\58\33\62\167\88", "\81\206\60\83\91\79")) then
			v11.Character.Humanoid.Health = 1283 - (1040 + 243);
		end
	end);
	v86(v7("\106\138\226\50\4\234\110\143", "\196\46\203\176\18\79\163\45"), Color3.fromRGB((429 - 285) - 84, (2018 - (559 + 1288)) - (2042 - (609 + 1322)), 514 - (13 + 441)), function()
		v11:Kick(v7("\148\55\112\31\100\211\250\186\120\62\53\45\248\228\248\15\127\16\49\250\227", "\143\216\66\30\126\68\155"));
	end);
end
v25();
