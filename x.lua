-- Menu Ilha Bela
-- LocalScript: coloque em StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local AssetService = game:GetService("AssetService")

local jogador = Players.LocalPlayer
local UI = {}
local CONFIG = {sons=true,volume=1,avisos=true,animacoes=true}
local KeyBinds = {
 Menu=Enum.KeyCode.H, ESP=Enum.KeyCode.P,
 Frente=Enum.KeyCode.W, Tras=Enum.KeyCode.S, Esquerda=Enum.KeyCode.A,
 Direita=Enum.KeyCode.D, Subir=Enum.KeyCode.R, Descer=Enum.KeyCode.F,
 Boost=Enum.KeyCode.LeftControl,
}
local capturandoTecla = false
local capturaConexao
local ligacoes = {}
local function conectar(sinal, f) local c=sinal:Connect(f);table.insert(ligacoes,c);return c end

local rgb = Color3.fromRGB
local COR = {
	menu = rgb(12, 12, 12), lateral = rgb(16, 16, 16), secao = rgb(19, 19, 19),
	linha = rgb(34, 34, 34), ativo = rgb(31, 31, 31), controle = rgb(45, 45, 45),
	texto = rgb(235, 235, 235), suave = rgb(145, 145, 145), branco = rgb(255, 255, 255),
	verde = rgb(0, 255, 76),
}

local sequencia = 0
local function novo(classe, props, pai)
	local o = Instance.new(classe)
	if o:IsA("GuiObject") then
		sequencia += 1
		o.LayoutOrder = sequencia
	end
	for k, v in props do
		o[k] = v
	end
	o.Parent = pai
	return o
end

local function animar(o, tempo, props, estilo)
	if tempo == 0 then
		for propriedade, valor in props do
			o[propriedade] = valor
		end
		return nil
	end
	local t = TweenService:Create(o, TweenInfo.new(CONFIG.animacoes and tempo or 0, estilo or Enum.EasingStyle.Quad), props)
	t:Play()
	return t
end

local function canto(o, r)
	novo("UICorner", { CornerRadius = UDim.new(0, r or 6) }, o)
end

local function texto(pai, str, props)
	local t = novo("TextLabel", {
		BackgroundTransparency = 1, Text = str, TextColor3 = COR.suave,
		Font = Enum.Font.BuilderSansMedium, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromScale(1, 1),
	}, pai)
	for k, v in props or {} do
		t[k] = v
	end
	return t
end

local function botao(pai, props)
	local b = novo("TextButton", {
		AutoButtonColor = false, BorderSizePixel = 0, Text = "",
		BackgroundColor3 = COR.ativo, BackgroundTransparency = 1,
		Font = Enum.Font.BuilderSansMedium, TextSize = 14, TextColor3 = COR.suave,
	}, pai)
	for k, v in props or {} do
		b[k] = v
	end
	canto(b)
	return b
end

local function lista(pai, espaco, horizontal)
	return novo("UIListLayout", {
		Padding = UDim.new(0, espaco),
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
	}, pai)
end

local function margem(pai, x, y)
	novo("UIPadding", {
		PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x),
		PaddingTop = UDim.new(0, y), PaddingBottom = UDim.new(0, y),
	}, pai)
end

-- Ícones e logo gerados por código (EditableImage), iguais aos do artifact
-- Cada caractere é a opacidade de um pixel (0 a f).

local MASCARAS = {
	estrela = { 32, "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066000000000000000000000000000000cc000000000000000000000000000003ff300000000000000000000000000009ff90000000000000000000000000002effe2000000000000000000000000007ffff700000000000000000000000000dffffd00000000000000000000000005ffffff5000000000000000001123467dffffffd765432100000001addeffffffffffffffffffeeda1000002cffffffffffffffffffffffc200000001affffffffffffffffffffb100000000009ffffffffffffffffff900000000000007ffffffffffffffff70000000000000006ffffffffffffff6000000000000000004ffffffffffff50000000000000000003ffffffffffff30000000000000000007ffffffffffff7000000000000000000affffffffffffa000000000000000001dffffffffffffd100000000000000003fffffd55dfffff300000000000000006ffff810018ffff60000000000000000affb30000003bffa0000000000000000ed500000000005de000000000000000281000000000000182000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	user = { 32, "0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001100000000000000000000000000017ceec71000000000000000000000002cffffffc20000000000000000000001cffffffffc1000000000000000000007ffffffffff700000000000000000000cffffffffffc00000000000000000001effffffffffe10000000000000000001effffffffffe10000000000000000000cffffffffffc000000000000000000007ffffffffff7000000000000000000001cffffffffc10000000000000000000002cffffffc20000000000000000000000017ceec7100000000000000000000000000011000000000000000000000000000000000000000000000000000000000001345543100000000000000000000037beffffffeb7300000000000000006cffffffffffffffc60000000000003cffffffffffffffffffc30000000003effffffffffffffffffffe300000000bffffffffffffffffffffffb00000001effffffffffffffffffffffe10000001effffffffffffffffffffffe10000001effffffffffffffffffffffe10000001deeeeeeeeeeeeeeeeeeeeeed100000001111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	mochila = { 32, "000000000000000000000000000000000000000000000000000000000000000000000000035552000025553000000000000000000bfff500005fffb0000000000000000009fef400004fef9000000000000000003cfffcaaaacfffc30000000000000008ffffffffffffffff900000000000009ffffffffffffffffff9000000000003ffffffffffffffffffff300000000008ffffffffffffffffffff80000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affeeeeeeeeeeeeeeeeffa0000000000afe2111111111111112efa0000000000afe0000000000000001efa0000000000afe6555555555555201efa0000000000afffffffffffffff601efa0000000000afffffffffffffff500efa0000000000afffffffffffffffcaaefa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa0000000000affffffffffffffffffffa00000000008ffffffffffffffffffff800000000001cffffffffffffffffffc100000000000045555555555555555400000000000000000000000000000000000000000000000000000000000000000000000" },
	carro = { 32, "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015555555555555555100000000000001dffffffffffffffffc10000000000006fdaaaaaaaaaaaaaadf6000000000000bf6000000000000006fb000000000002fe2000000000000001ef200000000006fb0000000000000000bf60000000000bf600000000000000006fb0000000002fe100000000000000001ef2000000007fc555555555555555555cf700000000cffffffffffffffffffffffc00000001effffffffffffffffffffffe10000001effb58ffffffffffff85bffe10000001efc0008ffffffffff8000cfe10000001efa0105ffffffffff5010afe10000001efe300bffffffffffb003efe10000001effeadffffffffffffdaeffe10000001effffffffffffffffffffffe10000001effffffffffffffffffffffe10000001effffffffffffffffffffffe10000001effe6555555555555556effe10000001fffe0000000000000000ffff100000009ee900000000000000009ee9000000000110000000000000000001100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	users = { 32, "0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003540000000045300000000000000001afffc300003cfffa100000000000000afffffe2002efffffa00000000000003fffffff7007fffffff30000000000005fffffffa00afffffff50000000000004fffffff9009fffffff40000000000001dffffff3003ffffffd000000000000003effff700007ffffe300000000000000017a9300000039a710000000000000000000000000000000000000000000000000000000000000000000000000000002479a9852000005a974200000000005beffffffffc71001bfffeb50000003cfffffffffffffe6001dfffffc30003effffffffffffffff6008ffffffe2009fffffffffffffffffe105fffffff900afffffffffffffffffe105fffffffa00afffffffffffffffffe105fffffffa00affffffffffffffffff105fffffffa003555555555555555555002555555530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	chave = { 32, "00000000000000000000000000000000000000136886300000000000000000000000005ffffffb40000000000000000000000007fffffff80000000000000000000000007fffffff90000000000000000000000007fffffff50000000000000001500000007ffffffd0000000000000005f600000007ffffff4000000000000009ff70000007ffffff800000000000000afff700008fffffffa00000000000000affff7008ffffffffa000000000000009fffff77fffffffff9000000000000005ffffffffffffffff5000000000000001efffffffffffffff70000000000000006ffffffffffffffff7000000000000000affffffffffffffff7000000000000000affffffffffffffff70000000000000006dfffffffffffffff7000000000000000158aa958fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff700000000000000000000008fffffffff600000000000000000000008ffffffff9000000000000000000000008ffffffc10000000000000000000000008ffffb1000000000000000000000000008ffc10000000000000000000000000000791000000000000000000000000000000000000" },
	ajustes = { 32, "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011110000000000000000000000000005eee90000000000000000000000000005fffa0000000000000000055555555558fffa00355555500000001ffffffffffffffa00affffff10000001ffffffffffffffa00affffff1000000055555555558fffa0035555550000000000000000005fffa0000000000000000000001111005eee9000000000000000000001deed1001111000000000000000000000effe1000000000000000000000005556effe102555555555555500000001fffffffe105fffffffffffff10000001fffffffe105fffffffffffff100000005556effe1025555555555555000000000000effe1000000000000000000000000001deed10000111110000000000000000001111000009eee5000000000000000000000000000afff5000000000000005555555555555cfff501555500000001fffffffffffffffff501ffff10000001fffffffffffffffff501ffff100000005555555555555cfff5015555000000000000000000000afff50000000000000000000000000009eee5000000000000000000000000000111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	grade = { 32, "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111001111111111100000001deeeeeeeee9009eeeeeeeeed10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001ffffffffffb00bffffffffff100000019aaaaaaaaa7007aaaaaaaaa91000000000000000000000000000000000000000000000000000000000000000000000019aaaaaaaaa7007aaaaaaaaa910000001ffffffffffb00bffffffffff10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001efffffffffa00afffffffffe10000001deeeeeeeee9009eeeeeeeeed100000001111111111100111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	camisa = { 32, "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000001000000000000000000005ce10000001ec500000000000000002afff50000005fffa200000000000017effffc100001cffffe710000000005dfffffffc5115cfffffffd500000000cffffffffffeeffffffffffc000000006ffffffffffffffffffffff6000000001effffffffffffffffffffe10000000009ffffffffffffffffffff900000000003ffffffffffffffffffff300000000000cffffffffffffffffffc000000000000483affffffffffffa374000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa000000000000000000affffffffffffa0000000000000000009eeeeeeeeeeee900000000000000000011111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	check = { 32, "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000008eb20000000000000000000000000009fff9000000000000000000000000009ffff900000000000000000000000009ffffd20000000000000000000000009ffffd20000000000000000000000009ffffd20000000000000000000000009ffffd20000000000010000000000009ffffd200000000002be800000000009ffffd2000000000009fff9000000009ffffd20000000000009ffff90000009ffffd200000000000002dffff900009ffffd20000000000000002dffffa009ffffd2000000000000000002dffff99ffffd200000000000000000002dffffffffd20000000000000000000002dffffffd2000000000000000000000002dffffd200000000000000000000000002dffd2000000000000000000000000000299200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	seta = { 32, "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000188100000000000018810000000000009ffc100000000001cff90000000000009fefc1000000001cfef90000000000001cfffc10000001cfffc100000000000001cfffc100001cfffc10000000000000001cfffc1001cfffc1000000000000000001cfffc11cfffc100000000000000000001cfffbbfffc10000000000000000000001cffffffc1000000000000000000000001cffffc100000000000000000000000001cffc100000000000000000000000000018810000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000" },
	logo = { 96, "000000000000000000000000710000000000000000000000000000000000000000000000710000000000000000000000000000000000000000000008fb1000000000000000000000000000000000000000000009fb100000000000000000000000000000000000000000008fffc1000000000000000000000000000000000000000000afffb0000000000000000000000000000000000000000008fffffc10000000000000000000000000000000000000000afffffa00000000000000000000000000000000000000008fffffffc100000000000000000000000000000000000001bfffffffa000000000000000000000000000000000000008fffffffffc1000000000000000000000000000000000001cfffffffff90000000000000000000000000000000000008fffffffffffc10000000000000000000000000000000001cfffffffffff800000000000000000000000000000000008fffffffffffffc100000000000000000000000000000002dfffffffffffff7000000000000000000000000000000008fffffffffffffffc1000000000000000000000000000002dfffffffffffffff70000000000000000000000000000008fffffffffffffffffc20000000000000000000000000003efffffffffffffffff600000000000000000000000000008fffffffffffffffffffd200000000000000000000000004efffffffffffffffffff5000000000000000000000000008fffffffffffffffffffffd2000000000000000000000004efffffffffffffffffffff50000000000000000000000008fffffffffffffffffffffffd20000000000000000000005ffffffffffffffffffffffff400000000000000000000008fffffffffffffffffffffffffd200000000000000000005fffffffffffffffffffffffffe4000000000000000000008fffffffffffffffffffffffffffd2000000000000000006fffffffffffffffffffffffffffe30000000000000000008fffffffffffffffffffffffffffffd20000000000000007fffffffffffffffffffffffffffffe200000000000000008fffffffffffffff9dffffffffffffffd200000000000007fffffffffffffffc9ffffffffffffffd2000000000000008fffffffffffffff703effffffffffffffd2000000000008fffffffffffffffd20affffffffffffffd20000000000008fffffffffffffff70003effffffffffffffd20000000009fffffffffffffffc1000affffffffffffffc100000000008fffffffffffffff7000003effffffffffffffd200000009fffffffffffffffb100000bffffffffffffffc1000000008fffffffffffffff700000003effffffffffffffd200000afffffffffffffffb10000001bffffffffffffffb00000008fffffffffffffff70000000003effffffffffffffd3001bfffffffffffffffa0000000001cffffffffffffffb000008fffffffffffffff7000000000003dffffffffffffffd20bfffffffffffffffa000000000001cffffffffffffffa0008fffffffffffffff700000000000002dffffffffffffffdcfffffffffffffff900000000000002cffffffffffffff905fffffffffffffffc0000000000000002dfffffffffffffffffffffffffffff80000000000000007fffffffffffffff607fffffffffffffffa0000000000000002dfffffffffffffffffffffffffff80000000000000006fffffffffffffff91007fffffffffffffffa0000000000000002dfffffffffffffffffffffffff70000000000000006fffffffffffffffa000007fffffffffffffffa0000000000000002dfffffffffffffffffffffff60000000000000006fffffffffffffffa00000007fffffffffffffffa0000000000000002dfffffffffffffffffffff60000000000000006fffffffffffffffa0000000007fffffffffffffffa0000000000000002dfffffffffffffffffff50000000000000006fffffffffffffffa000000000006fffffffffffffffb0000000000000002cffffffffffffffffe40000000000000006fffffffffffffffa00000000000006fffffffffffffffb0000000000000004ffffffffffffffff60000000000000006fffffffffffffffa0000000000000006fffffffffffffffb10000000000002dffffffffffffffffd300000000000006fffffffffffffffa000000000000000006fffffffffffffffb100000000002dffffffffffffffffffd2000000000006fffffffffffffffa00000000000000000006fffffffffffffffb0000000002dffffffffffffffffffffd20000000006fffffffffffffffa0000000000000000000006ffffffffffffff7000000002dffffffffffffffffffffffd2000000003dfffffffffffffa000000000000000000000005ffffffffffff7000000002dffffffffffffffffffffffffd2000000002dfffffffffffa00000000000000000000000005ffffffffff7000000001cffffffffffffffffffffffffffd2000000002dfffffffffa0000000000000000000000000005ffffffff7000000001cffffffffffffffffffffffffffffd2000000002dfffffffa000000000000000000000000000005ffffff7000000001cffffffffffffffddffffffffffffffd2000000002dfffffa00000000000000000000000000000005ffff7000000001cffffffffffffffd21dffffffffffffffd2000000002dfffa0000000000000000000000000000000004ff8000000001cffffffffffffffd2002dffffffffffffffd2000000002df90000000000000000000000000000000000058000000001cffffffffffffffe200002dffffffffffffffd200000000380000000000000000000000000000000000000000000001cffffffffffffffe30000002dffffffffffffffc1000000000000000000000000000000000000000000000000000001bffffffffffffffe3000000002dffffffffffffffc10000000000000000000000000000000000000000000000000001bffffffffffffffe300000000002dffffffffffffffc100000000000000000000000000000000000000000000000000bffffffffffffffe30000000000002effffffffffffffc1000000000000000000000000000000000000000000000000bffffffffffffffe3000000000000003effffffffffffffc10000000000000000000000000000000000000000000000bffffffffffffffe300000000000000003effffffffffffffc100000000000000000000000000000000000000000000affffffffffffffe40000000000000000003effffffffffffffc1000000000000000000000000000000000000000000affffffffffffffe4000000000000000000003effffffffffffffc10000000000000000000000000000000000000000affffffffffffffe400000000000000000000003effffffffffffffc100000000000000000000000000000000000000afffffffffffffff40000000000000000000000003effffffffffffffb1000000000000000000000000000000000000afffffffffffffff4000000000000000000000000003effffffffffffffb100000000000000000000000000000000009fffffffffffffff500000000000000000000000000003effffffffffffffb1000000000000000000000000000000009fffffffffffffff50000000000000000000000000000003effffffffffffffb10000000000000000000000000000009fffffffffffffff5000000000000000000000000000000004effffffffffffffb100000000000000000000000000009fffffffffffffff500000000000000007600000000000000004effffffffffffffb0000000000000000000000000009fffffffffffffff500000000000000007ff600000000000000004effffffffffffffb00000000000000000000000009fffffffffffffff600000000000000007ffff600000000000000004effffffffffffffb000000000000000000000008fffffffffffffff600000000000000007ffffff700000000000000004effffffffffffffb0000000000000000000008fffffffffffffff600000000000000008ffffffff800000000000000004fffffffffffffffa00000000000000000008fffffffffffffff600000000000000008ffffffffff900000000000000004fffffffffffffffa000000000000000008fffffffffffffff600000000000000008ffffffffffffa00000000000000004fffffffffffffffa0000000000000007fffffffffffffff600000000000000008ffffffffffffffa00000000000000005fffffffffffffffa00000000000007fffffffffffffff700000000000000009ffffffffffffffffb10000000000000005fffffffffffffffa000000000007fffffffffffffff700000000000000009ffffffffffffffffffc10000000000000005fffffffffffffffa0000000007fffffffffffffff700000000000000009ffffffffffffffffffffc20000000000000005fffffffffffffffa00000007fffffffffffffff700000000000000009ffffffffffffffffffffffd20000000000000005fffffffffffffff9000006fffffffffffffff70000000000000000affffffffffffffffffffffffd30000000000000005fffffffffffffff90006fffffffffffffff80000000000000000affffffffffffffffffffffffffe30000000000000005fffffffffffffff913fffffffffffffffb0000000000000000affffffffffffffffffffffffffffe40000000000000007fffffffffffffff508ffffffffffffffe600000000000000afffffffffffffffffffffffffffffff500000000000001cffffffffffffff90008fffffffffffffff6000000000000afffffffffffffff64ffffffffffffffff6000000000001cffffffffffffffa000008fffffffffffffff60000000000bfffffffffffffff7004efffffffffffffff60000000000bffffffffffffffa00000008fffffffffffffff600000001bfffffffffffffff700003efffffffffffffff700000000affffffffffffffb0000000009fffffffffffffff6000001bfffffffffffffff60000003dfffffffffffffff80000009ffffffffffffffc100000000009fffffffffffffff60001bfffffffffffffff6000000002dfffffffffffffff900009ffffffffffffffd10000000000009fffffffffffffff501bfffffffffffffff600000000001cfffffffffffffffa008ffffffffffffffd2000000000000009fffffffffffffff6bfffffffffffffff60000000000001bfffffffffffffffa7ffffffffffffffe200000000000000009ffffffffffffffffffffffffffffff5000000000000001bfffffffffffffffffffffffffffffe30000000000000000009ffffffffffffffffffffffffffff500000000000000000affffffffffffffffffffffffffff400000000000000000000affffffffffffffffffffffffff500000000000000000009ffffffffffffffffffffffffff50000000000000000000000affffffffffffffffffffffff50000000000000000000008ffffffffffffffffffffffff5000000000000000000000000affffffffffffffffffffff5000000000000000000000008ffffffffffffffffffffff600000000000000000000000000affffffffffffffffffff400000000000000000000000007ffffffffffffffffffff70000000000000000000000000000afffffffffffffffffe40000000000000000000000000006ffffffffffffffffff8000000000000000000000000000000afffffffffffffffe4000000000000000000000000000005ffffffffffffffff900000000000000000000000000000000bfffffffffffffe400000000000000000000000000000004ffffffffffffffa0000000000000000000000000000000000bfffffffffffe40000000000000000000000000000000004efffffffffffa000000000000000000000000000000000000bfffffffffe3000000000000000000000000000000000003efffffffffb00000000000000000000000000000000000000bfffffffe300000000000000000000000000000000000003dfffffffc1000000000000000000000000000000000000001bfffffe30000000000000000000000000000000000000002dfffffd100000000000000000000000000000000000000001bfffe3000000000000000000000000000000000000000002cfffd20000000000000000000000000000000000000000001bfd300000000000000000000000000000000000000000001bfd2000000000000000000000000000000000000000000001a30000000000000000000000000000000000000000000001a40000000000000000000000" },
}

local prontas = {}
local function imagem(nome)
	nome = MASCARAS[nome] and nome or "grade"
	if prontas[nome] then
		return prontas[nome]
	end
	local tam, dados = MASCARAS[nome][1], MASCARAS[nome][2]
	local pixels = buffer.create(tam * tam * 4)
	buffer.fill(pixels, 0, 255)
	for i = 1, tam * tam do
		buffer.writeu8(pixels, i * 4 - 1, tonumber(string.sub(dados, i, i), 16) * 17)
	end
	local ok, resultado = pcall(function()
		local img = AssetService:CreateEditableImage({ Size = Vector2.new(tam, tam) })
		img:WritePixelsBuffer(Vector2.zero, img.Size, pixels)
		return Content.fromObject(img)
	end)
	if not ok then
		warn("Ative Allow Mesh / Image APIs nas configurações do jogo: " .. tostring(resultado))
		return nil
	end
	prontas[nome] = resultado
	return resultado
end

local function icone(pai, nome, tam, cor, pos)
	local o = novo("ImageLabel", {
		Size = UDim2.fromOffset(tam, tam), Position = pos or UDim2.new(),
		BackgroundTransparency = 1, ImageColor3 = cor,
	}, pai)
	local conteudo = imagem(nome)
	if conteudo then
		o.ImageContent = conteudo
	end
	return o
end

local function realce(b)
	if b.BackgroundTransparency < 1 then return end
	b.MouseEnter:Connect(function() animar(b, 0.15, { BackgroundTransparency = 0.6 }) end)
	b.MouseLeave:Connect(function() animar(b, 0.15, { BackgroundTransparency = 1 }) end)
end

-- Janela ---------------------------------------------------------------

local antiga = jogador:WaitForChild("PlayerGui"):FindFirstChild("MenuIlhaBela")
if antiga then antiga:Destroy() end
local gui = novo("ScreenGui", {
	Name = "MenuIlhaBela", ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, jogador:WaitForChild("PlayerGui"))

local janela = novo("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(680, 450), BackgroundTransparency = 1,
}, gui)
local menu = novo("Frame", {
	Size = UDim2.fromScale(1, 1), BackgroundColor3 = COR.menu,
	BorderSizePixel = 0, Active = true,
}, janela)
canto(menu, 11)
novo("UIStroke", { Color = COR.linha }, menu)
local escala = novo("UIScale", {}, janela)

local TAMANHO = 1.1
local mobile = UIS.TouchEnabled
local retrato = false
local redesenharMobile

local escalaBase, aberto = 1, true

local function ajustarEscala()
	local t = gui.AbsoluteSize
	if t.X > 0 then
		-- aumente ou diminua TAMANHO se quiser outro tamanho
		local anteriorRetrato = retrato
  retrato = mobile and t.Y > t.X
  local largura, altura = retrato and 480 or 680, retrato and 600 or 450
  janela.Size = UDim2.fromOffset(largura, altura)
  escalaBase = math.min(TAMANHO, t.X * 0.92 / largura, t.Y * 0.9 / altura) * (mobile and 0.78 or 1)
  if anteriorRetrato ~= retrato and redesenharMobile then task.defer(redesenharMobile) end
		escala.Scale = escalaBase
	end
end
conectar(gui:GetPropertyChangedSignal("AbsoluteSize"), ajustarEscala)
ajustarEscala()

local lateral = novo("Frame", {
	Size = UDim2.new(0, 150, 1, 0), BackgroundColor3 = COR.lateral, BorderSizePixel = 0,
}, menu)
canto(lateral, 11)
-- deixa o lado direito reto e cria a divisória
novo("Frame", {
	Position = UDim2.fromOffset(130, 0), Size = UDim2.new(0, 20, 1, 0),
	BackgroundColor3 = COR.lateral, BorderSizePixel = 0,
}, lateral)
novo("Frame", {
	Position = UDim2.fromOffset(150, 0), Size = UDim2.new(0, 1, 1, 0),
	BackgroundColor3 = COR.linha, BorderSizePixel = 0,
}, lateral)

-- Logo (também serve para arrastar)
local logo = icone(lateral, "logo", 56, COR.branco, UDim2.fromOffset(47, 8))
logo.Active = true

local nav = novo("ScrollingFrame", {
 CanvasSize=UDim2.new(), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollBarThickness=2, BorderSizePixel=0,
	Position = UDim2.fromOffset(8, 68), Size = UDim2.new(1, -16, 1, -130),
	BackgroundTransparency = 1,
}, lateral)
lista(nav, 1)

local perfil = novo("Frame", {
	Position = UDim2.new(0, 10, 1, -54), Size = UDim2.new(1, -20, 0, 44),
	BackgroundTransparency = 1,
}, lateral)
novo("Frame", {
	Position = UDim2.fromOffset(-2, -6), Size = UDim2.new(1, 4, 0, 1),
	BackgroundColor3 = COR.linha, BorderSizePixel = 0,
}, perfil)
local foto = novo("ImageLabel", {
	Position = UDim2.fromOffset(0, 4), Size = UDim2.fromOffset(36, 36),
	BackgroundColor3 = COR.controle,
	Image = `rbxthumb://type=AvatarHeadShot&id={jogador.UserId}&w=150&h=150`,
}, perfil)
canto(foto, 12)
texto(perfil, jogador.Name, {
	Position = UDim2.fromOffset(45, 5), Size = UDim2.new(1, -45, 0, 18),
	TextColor3 = COR.texto, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd,
})
texto(perfil, "FREE", {
	Position = UDim2.fromOffset(45, 24), Size = UDim2.new(1, -45, 0, 15),
	TextColor3 = COR.branco, TextSize = 13,
})

local barraAbas = novo("Frame", {
	Position = UDim2.fromOffset(162, 12), Size = UDim2.new(1,-174,0,mobile and 42 or 34),
	BackgroundColor3 = COR.secao, BorderSizePixel = 0,
}, menu)
canto(barraAbas, 8)
margem(barraAbas, 3, 3)
lista(barraAbas, 3, true)

local conteudo = novo("ScrollingFrame", {
	Position = UDim2.fromOffset(162, mobile and 62 or 54), Size = UDim2.new(1,-174,1,mobile and -72 or -64),
	BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, menu)
margem(conteudo, 1, 1)

-- Aviso ----------------------------------------------------------------

local aviso = novo("Frame", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 260, 0, 12),
	Size = UDim2.fromOffset(230, 42), BackgroundColor3 = COR.secao,
	BorderSizePixel = 0, ClipsDescendants = true,
}, gui)
canto(aviso, 9)
novo("UIStroke", { Color = COR.linha }, aviso)
local selo = novo("Frame", {
	Position = UDim2.fromOffset(14, 12), Size = UDim2.fromOffset(18, 18),
	BackgroundColor3 = COR.branco, BorderSizePixel = 0,
}, aviso)
canto(selo, 9)
icone(selo, "check", 12, COR.menu, UDim2.fromOffset(3, 3))
local mensagem = texto(aviso, "", {
	Position = UDim2.fromOffset(42, 0), Size = UDim2.new(1, -50, 1, 0), TextColor3 = COR.texto,
})
local tempo = novo("Frame", {
	Position = UDim2.new(0, 14, 1, -7), BackgroundColor3 = COR.branco, BorderSizePixel = 0,
}, aviso)

novo("UICorner", { CornerRadius = UDim.new(1, 0) }, tempo)

local numeroAviso = 0
local function avisar(msg)
	if not CONFIG.avisos or not gui.Parent then return end
	numeroAviso += 1
	local meu = numeroAviso
	mensagem.Text = msg
	tempo.Size = UDim2.new(1, -28, 0, 2)
	TweenService:Create(tempo, TweenInfo.new(2.5, Enum.EasingStyle.Linear), { Size = UDim2.fromOffset(0, 2) }):Play()
	TweenService:Create(aviso, TweenInfo.new(0.3), { Position = UDim2.new(1, -12, 0, 12) }):Play()
	task.delay(2.5, function()
		if meu == numeroAviso and aviso.Parent then
			TweenService:Create(aviso, TweenInfo.new(0.3), { Position = UDim2.new(1, 260, 0, 12) }):Play()
		end
	end)
end

-- Arrastar (janela e sliders) -----------------------------------------

local arrasto -- função chamada enquanto o mouse/dedo se move

local function apertou(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
end

conectar(UIS.InputChanged, function(input)
	if arrasto and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		arrasto(input.Position)
	end
end)
conectar(UIS.InputEnded, function(input)
	if apertou(input) then
		arrasto = nil
	end
end)

logo.InputBegan:Connect(function(input)
	if not apertou(input) then return end
	local inicio, pos = input.Position, janela.Position
	arrasto = function(p)
		janela.Position = pos + UDim2.fromOffset(p.X - inicio.X, p.Y - inicio.Y)
	end
end)

-- Controles ------------------------------------------------------------
-- Cada item aceita uma função "acao": é aqui que você liga o menu ao seu jogo.

local function linha(secao, altura)
	return novo("Frame", { Size = UDim2.new(1, 0, 0, altura), BackgroundTransparency = 1 }, secao)
end

local criar = {}

function criar.botao(secao, item)
	local b = botao(secao, {
		Size = UDim2.new(1, 0, 0, UIS.TouchEnabled and 42 or 24), Text = item.nome,
		BackgroundTransparency = 0, TextColor3 = COR.texto,
	})
	b.MouseButton1Down:Connect(function()
		animar(b, 0.08, { BackgroundColor3 = COR.branco, TextColor3 = COR.menu })
	end)
	local function soltar()
		animar(b, 0.2, { BackgroundColor3 = COR.ativo, TextColor3 = COR.texto })
	end
	b.MouseButton1Up:Connect(soltar)
	b.MouseLeave:Connect(soltar)
	b.MouseEnter:Connect(function() animar(b, 0.15, { BackgroundColor3 = COR.controle }) end)
	b.Activated:Connect(function()
		if item.acao then task.spawn(item.acao) end
	end)
end

function criar.chave(secao, item)
	local b = botao(secao, { Size = UDim2.new(1, 0, 0, UIS.TouchEnabled and 42 or 24) })
	realce(b)
	local rotulo = texto(b, item.nome, { Position = UDim2.fromOffset(7, 0), Size = UDim2.new(1, -42, 1, 0) })
	local trilho = novo("Frame", {
		Position = UDim2.new(1, -34, 0.5, -8), Size = UDim2.fromOffset(30, 16), BorderSizePixel = 0,
	}, b)
	canto(trilho, 8)
	local bola = novo("Frame", { Size = UDim2.fromOffset(12, 12), BorderSizePixel = 0 }, trilho)
	canto(bola, 6)

	local function pintar(tempo)
		animar(rotulo, tempo, { TextColor3 = item.valor and COR.branco or COR.suave })
		animar(trilho, tempo, { BackgroundColor3 = item.valor and COR.branco or COR.controle })
		animar(bola, tempo, {
			BackgroundColor3 = item.valor and COR.menu or COR.suave,
			Position = UDim2.fromOffset(item.valor and 16 or 2, 2),
		})
	end
	pintar(0)
	b.Activated:Connect(function()
		item.valor = not item.valor
		pintar(0.22)
		if item.acao then task.spawn(item.acao,item.valor) end
	end)
end

function criar.slider(secao, item)
	local f = linha(secao, 36)
	texto(f, item.nome, { Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -46, 0, 18) })
	local numero = texto(f, "", {
		Position = UDim2.new(1, -40, 0, 0), Size = UDim2.fromOffset(34, 18),
		TextColor3 = COR.branco, TextXAlignment = Enum.TextXAlignment.Right,
		Font = Enum.Font.BuilderSansBold,
	})
	local area = novo("TextButton", {
		Position = UDim2.fromOffset(6, 18), Size = UDim2.new(1, -12, 0, 18),
		BackgroundTransparency = 1, Text = "",
	}, f)
	local trilho = novo("Frame", {
		Position = UDim2.new(0, 0, 0.5, -3), Size = UDim2.new(1, 0, 0, 5),
		BackgroundColor3 = COR.controle, BorderSizePixel = 0,
	}, area)
	canto(trilho, 3)
	local cheio = novo("Frame", { BackgroundColor3 = COR.branco, BorderSizePixel = 0 }, trilho)
	canto(cheio, 3)
	local bola = novo("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = COR.branco, BorderSizePixel = 0,
	}, trilho)
	canto(bola, 6)

	local function pintar(tempo)
		local p = item.valor / 100
		numero.Text = tostring(item.valor)
		animar(cheio, tempo, { Size = UDim2.fromScale(p, 1) })
		animar(bola, tempo, { Position = UDim2.fromScale(p, 0.5) })
	end
	pintar(0)
	area.MouseEnter:Connect(function() animar(bola, 0.15, { Size = UDim2.fromOffset(15, 15) }) end)
	area.MouseLeave:Connect(function() animar(bola, 0.15, { Size = UDim2.fromOffset(12, 12) }) end)

	local function mover(pos)
		local p = math.clamp((pos.X - trilho.AbsolutePosition.X) / trilho.AbsoluteSize.X, 0, 1)
		item.valor = math.round(p * 100)
		pintar(0)
		if item.acao then task.spawn(item.acao,item.valor) end
	end
	area.InputBegan:Connect(function(input)
		if apertou(input) then
			arrasto = mover
			mover(input.Position)
		end
	end)
end

function criar.seletor(secao, item)
	texto(linha(secao, 18), item.nome, { Position = UDim2.fromOffset(6, 0) })
	local grupo = novo("Frame", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
	}, secao)
	lista(grupo, 0)
	local campo = botao(grupo, {
		Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 0, BackgroundColor3 = COR.secao,
	})
	novo("UIStroke", { Color = COR.controle, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, campo)
	local escolhido = texto(campo, item.valor or "Selecione uma opção", {
		Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -30, 1, 0),
	})
	local seta = icone(campo, "seta", 12, COR.suave, UDim2.new(1, -20, 0.5, -6))
	local opcoes = novo("Frame", {
		Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = true,
		BackgroundTransparency = 1,
	}, grupo)
	lista(opcoes, 2)
	local expandido = false
	local function expandir(v)
		expandido = v
		animar(seta, 0.2, { Rotation = v and 180 or 0 })
		animar(opcoes, 0.2, { Size = UDim2.new(1, 0, 0, v and 48 or 0) })
	end
	campo.Activated:Connect(function()
		expandir(not expandido)
	end)
	for _, nome in { "Opção 1", "Opção 2" } do
		local o = botao(opcoes, { Size = UDim2.new(1, 0, 0, 22), Text = nome })
		realce(o)
		o.Activated:Connect(function()
			item.valor = nome
			escolhido.Text = nome
			expandir(false)
			if item.acao then item.acao(nome) end
		end)
	end
end

-- Páginas --------------------------------------------------------------

local function B(nome) return { tipo = "botao", nome = nome } end
local function T(nome, v) return { tipo = "chave", nome = nome, valor = v == true } end
local function S(nome, v) return { tipo = "slider", nome = nome, valor = v } end
local function D(nome) return { tipo = "seletor", nome = nome } end

local function padrao(nome)
	return {
		{
			{ nome, { B("Botão 1"), B("Botão 2"), B("Botão 3"), B("Botão 4"), T("Opção automática"), T("Outra opção", true) } },
			{ "Preferências", { T("Função A"), T("Função B"), T("Função C") } },
		},
		{
			{ "Ajustes", { T("Ativar ajuste"), S("Intensidade", 20), S("Distância", 65), D("Modo") } },
			{ "Outros", { S("Volume", 100), S("Tamanho", 25), T("Função D"), T("Função E") } },
		},
	}
end

local grupos = { {"Menu", {"Bypass", "Carro"}}, {"Visual", {"ESP"}}, {"Misc", {"Evento"}}, {"Outros", {"Config"}} }
-- "Outros" fica sempre por ultimo, mesmo que novas secoes sejam adicionadas depois dele
for i, grupo in ipairs(grupos) do
	if grupo[1] == "Outros" then
		table.insert(grupos, table.remove(grupos, i))
		break
	end
end
local abas = {"Geral", "Slam", "KeyBinds"}
local dados = {}
local atual, aba = "Bypass", "Geral"

local function limpar(pai)
	for _, filho in pai:GetChildren() do
		if filho:IsA("GuiObject") then
			filho:Destroy()
		end
	end
end

local anterior, abaAnterior = atual, aba
local desenhar
local itensNav, itensAbas = {}, {}
local iconesMenu = { Evento="estrela", Bypass="grade", Carro="carro", ESP="user", Config="ajustes", Jogador = "user", Itens = "mochila", ["Veículos"] = "carro",
	Jogadores = "users", Ferramentas = "chave", Configs = "ajustes" }

-- fundo some/aparece suavemente, sem recriar os botões
local function item(b, rotulo, img, selecionado)
	local function pintar(tempo)
		local sel = selecionado()
		animar(b, tempo, { BackgroundTransparency = sel and 0 or 1 })
		local corTexto, corIcone = sel and b:GetAttribute("corTexto"), sel and b:GetAttribute("corIcone")
		animar(rotulo, tempo, { TextColor3 = corTexto or COR.suave })
		animar(img, tempo, { ImageColor3 = corIcone or COR.suave })
	end
	return pintar
end

for _, grupo in grupos do
	texto(nav, grupo[1], { Size = UDim2.new(1, 0, 0, 22), TextSize = 12 })
	for _, nome in grupo[2] do
		local b = botao(nav, { Size = UDim2.new(1, 0, 0, UIS.TouchEnabled and 40 or 29), BackgroundColor3 = COR.branco })
		b:SetAttribute("corTexto", COR.menu)
		b:SetAttribute("corIcone", COR.menu)
		local img = icone(b, iconesMenu[nome], 15, COR.suave, UDim2.new(0, 10, 0.5, -7))
		local rotulo = texto(b, nome, { Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -34, 1, 0) })
		table.insert(itensNav, item(b, rotulo, img, function() return atual == nome end))
		b.Activated:Connect(function()
			atual, aba = nome, "Geral"
			desenhar()
		end)
	end
end

for i, nome in abas do
	local b = botao(barraAbas, { Name = nome, Size = UDim2.new(1 / 2, -2, 1, 0) })
	b:SetAttribute("corTexto", COR.texto)
	b:SetAttribute("corIcone", COR.branco)
	local meio = novo("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, b)
	local l = lista(meio, 6, true)
	l.HorizontalAlignment = Enum.HorizontalAlignment.Center
	l.VerticalAlignment = Enum.VerticalAlignment.Center
	local img = icone(meio, ({ "grade", "carro", "chave" })[i], 14, COR.suave)
	local rotulo = texto(meio, nome, { Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X })
	table.insert(itensAbas, item(b, rotulo, img, function() return aba == nome end))
	b.Activated:Connect(function()
		aba = nome
		desenhar()
	end)
end

function desenhar(atualizacao)
	for _,b in ipairs(barraAbas:GetChildren()) do
 if b:IsA("TextButton") then b.Visible = b.Name=="Geral" or (atual=="Carro" and b.Name=="Slam") or (atual=="Config" and b.Name=="KeyBinds") end
 end
 local trocou = atual ~= anterior or aba ~= abaAnterior
	local tempo = trocou and 0.2 or 0
	for _, lista_ in { itensNav, itensAbas } do
		for _, pintar in lista_ do
			pintar(tempo)
		end
	end
	-- clicar na página que já está aberta não recria nada
	if not atualizacao and not trocou and #conteudo:GetChildren() > 1 then
		return
	end
	arrasto = nil
	limpar(conteudo)
	anterior, abaAnterior = atual, aba
	if trocou then
		-- desliza 6 px sem sair de dentro do menu
		conteudo.CanvasPosition = Vector2.zero
		conteudo.Position = UDim2.fromOffset(162, mobile and 68 or 60)
		animar(conteudo, 0.2, { Position = UDim2.fromOffset(162, mobile and 62 or 54) })
	end

	local chave = atual .. aba
	dados[chave] = dados[chave] or {{}, {}}

	local paineis = {}
	local colunas = dados[chave]
 if retrato then
  local unida={}
  for _,coluna in ipairs(colunas) do for _,bloco in ipairs(coluna) do table.insert(unida,bloco) end end
  colunas={unida}
 end
 for i, coluna in colunas do
		local col = novo("Frame", {
			Position = UDim2.new((i - 1) * 0.5, (i - 1) * 5, 0, 0), Size = retrato and UDim2.new(1,-4,0,0) or UDim2.new(0.5, -5, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		}, conteudo)
		lista(col, 10)
		for _, bloco in coluna do
			local secao = novo("Frame", {
				Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = COR.secao, BorderSizePixel = 0,
			}, col)
			canto(secao, 8)
			novo("UIStroke", { Color = COR.linha }, secao)
			margem(secao, 5, 5)
			local layoutSecao = lista(secao, 4)
			table.insert(paineis, {frame=secao, layout=layoutSecao})
			local titulo = linha(secao, 26)
			local icones = { Evento="estrela", ["Controle do Slam"]="carro", ["Carros próximos"]="carro", ["Vehicle Fly"]="carro", Resgate="chave", ["Gerenciar menu"]="ajustes", Bypass="grade", Carro="carro", Slam="carro", ESP="user", Config="ajustes", Jogador = "user", Itens = "mochila", ["Veículos"] = "carro",
				Jogadores = "users", Ferramentas = "chave", Configs = "ajustes", Roupas = "camisa",
				["Utilitários"] = "chave", ["Preferências"] = "estrela", Ajustes = "ajustes", Outros = "grade" }
			icone(titulo, icones[bloco[1]], 13, COR.branco, UDim2.new(0, 7, 0.5, -6))
			texto(titulo, bloco[1], {
				Position = UDim2.fromOffset(27, 0), Size = UDim2.new(1, -27, 1, 0),
				TextColor3 = COR.texto, Font = Enum.Font.BuilderSansBold,
			})
			for _, item in bloco[2] do
				criar[item.tipo](secao, item)
			end
		end
	end
	-- Usa a altura do conteúdo mais alto nos dois painéis.
	local function igualarAlturas()
  if retrato then return end
		local altura = 0
		for _, p in ipairs(paineis) do
			if not p.frame.Parent then return end
			altura = math.max(altura, p.layout.AbsoluteContentSize.Y / math.max(escala.Scale, 0.01) + 10)
		end
		for _, p in ipairs(paineis) do
			p.frame.AutomaticSize = Enum.AutomaticSize.None
			p.frame.Size = UDim2.new(1, 0, 0, math.ceil(altura))
		end
	end
	for _, p in ipairs(paineis) do
		local c = p.layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(igualarAlturas)
		p.frame.Destroying:Connect(function() c:Disconnect() end)
	end
	task.defer(igualarAlturas)

end

redesenharMobile = function() anterior=nil;desenhar() end

-- Abrir e fechar -------------------------------------------------------

local abrir = botao(gui, {
	AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
	Size = UDim2.fromOffset(70, 40), Text = "Menu", Visible = false,
	BackgroundTransparency = 0, BackgroundColor3 = COR.branco, TextColor3 = COR.menu,
})

local function mostrar(v)
	arrasto = nil
	aberto = v
	if v then
		janela.Visible, abrir.Visible = true, mobile
		escala.Scale = escalaBase * 0.94
		animar(escala, 0.18, { Scale = escalaBase })
	else
		local t = animar(escala, 0.12, { Scale = escalaBase * 0.94 })
		t.Completed:Connect(function(estado)
			if estado == Enum.PlaybackState.Completed and not aberto then
				janela.Visible, abrir.Visible = false, true
			end
		end)
	end
end

abrir.Activated:Connect(function()
	mostrar(not aberto)
end)
conectar(UIS.InputBegan, function(input, processado)
	if not processado and not capturandoTecla and not UIS:GetFocusedTextBox() and input.KeyCode == KeyBinds.Menu then
		mostrar(not aberto)
	end
end)

local fecharToque = botao(menu, {Position=UDim2.fromOffset(106,3),Size=UDim2.fromOffset(40,40),
 Text="×",TextSize=24,Visible=mobile,BackgroundTransparency=0,BackgroundColor3=COR.lateral,ZIndex=10})
fecharToque.Activated:Connect(function() mostrar(false) end)
-- O botão flutuante permite recuperar o painel mesmo após arrastá-lo.
mostrar(true)
-- Ponte entre a interface nova e as funções existentes.
local tela = gui
function UI:GetScreenGui() return gui end
function UI:Notify(c) avisar((c.Title or "Aviso") .. ": " .. (c.Content or "")) end
function criar.paragrafo(secao,item)
 texto(secao,item.nome,{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,TextSize=12})
end
local function paginaAPI(nome,sub)
 local pagina={titulo=sub or nome,itens={}}
 local chave=nome..(sub or "Geral")
 local function atualizar()
  local itens={}
  if pagina.info then table.insert(itens,{tipo="paragrafo",nome=pagina.info}) end
  for _,it in ipairs(pagina.itens) do
   it.acao=it.callback
   table.insert(itens,it)
  end
  local a,b={},{}
  local tituloA,tituloB=pagina.titulo,"Ações"
  if nome=="Evento" then
   tituloA,tituloB="Localizadores","Encontrados"
   for _,it in ipairs(itens) do table.insert(it.tipo=="paragrafo" and b or a,it) end
  elseif sub=="Slam" then
   tituloA,tituloB="Controle do Slam","Carros próximos"
   for _,it in ipairs(itens) do table.insert(it.dinamico and b or a,it) end
   if #b==0 then table.insert(b,{tipo="paragrafo",nome="Nenhum carro próximo disponível."}) end
  elseif nome=="Carro" then
   tituloA,tituloB="Vehicle Fly","Resgate"
   for _,it in ipairs(itens) do
    table.insert(it.tipo=="botao" and b or a,it)
   end
  elseif nome=="Config" and not sub then
   tituloA,tituloB="Preferências","Gerenciar menu"
   for _,it in ipairs(itens) do table.insert(it.tipo=="botao" and b or a,it) end
  else
   local metade=math.ceil(#itens/2)
   for i,it in ipairs(itens) do table.insert(i<=metade and a or b,it) end
  end
  dados[chave]={{{tituloA,a}},{{tituloB,b}}}
  if atual==nome and aba==(sub or "Geral") then
   local scroll=conteudo.CanvasPosition
   desenhar(true)
   task.defer(function() if conteudo.Parent then conteudo.CanvasPosition=scroll end end)
  end
 end
 local A={}
 function A:CreateParagraph(c)
  local function set(v) pagina.info=v.Content or "";atualizar() end
  set(c);return {Set=function(_,v) set(v) end}
 end
 function A:CreateButton(c)
  local it={tipo="botao",nome=c.Name,callback=c.Callback}
  table.insert(pagina.itens,it);atualizar()
  return {SetName=function(_,v) it.nome=v;atualizar() end}
 end
 function A:CreateToggle(c)
  local it={tipo="chave",nome=c.Name,valor=c.CurrentValue,callback=c.Callback}
  table.insert(pagina.itens,it);atualizar()
  return {Set=function(_,v) it.valor=v;atualizar() end}
 end
 function A:CreateSubTab(n) return paginaAPI(nome,n) end
 function A:GetPagina() return pagina end
 function A:AdicionarDinamicamente(it) table.insert(pagina.itens,it);atualizar();return it end
 function A:AtualizarItensDinamicos(ordenados)
  local novos={}
  for _,it in ipairs(pagina.itens) do if not it.dinamico then table.insert(novos,it) end end
  for _,it in ipairs(ordenados) do table.insert(novos,it) end
  pagina.itens=novos;atualizar()
 end
 function A:RemoverItem(it)
  for i,v in ipairs(pagina.itens) do if v==it then table.remove(pagina.itens,i);break end end
  if gui.Parent then atualizar() end
 end
 function A:LimparItens() pagina.itens={};atualizar() end
 return A
end
function UI:CreateWindow(c)
 local W={}
 function W:CreateTab(nome) return paginaAPI(nome) end
 function W:SetAnimacoes(v) CONFIG.animacoes=v end
 function W:SetEscala(v) escala.Scale=escalaBase*v end
 function W:ResetarPosicao() janela.Position=UDim2.fromScale(.5,.5) end
 function W:Fechar() gui:Destroy() end
 return W
end
gui.Destroying:Connect(function()
 arrasto=nil
 for _,c in ipairs(ligacoes) do c:Disconnect() end
end)

-- ═══════════════════════════════════════════
-- KLZ BYPASS (sem getreg, sem newcc, sem __namecall hook)
-- ═══════════════════════════════════════════
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")
local LocalPlayer = Players.LocalPlayer

local function D(b) return string.char(table.unpack(b)) end

local AC_NAMES = {
	D{75,76,90}, D{75,46,76,46,90}, D{75,95,76,95,90},
	D{65,110,116,105,32,67,104,101,97,116}, D{65,110,116,105,67,104,101,97,116},
	D{65,110,116,105,45,67,104,101,97,116}, D{65,110,116,105,95,67,104,101,97,116},
	D{65,110,116,105,70,108,121}, D{65,110,116,105,70,108,121,68,101,116,101,99,116},
	D{65,110,116,105,72,105,116,98,111,120}, D{79,114,112,104,101,117,115},
	D{65,67,45,66,111,120}, D{65,67,95,66,111,120},
	D{65,110,116,105,69,120,112,108,111,105,116}, D{65,110,116,105,72,97,99,107},
	D{73,108,104,97,66,101,108,97}, D{73,108,104,97,66,101,108,97,65,67},
	D{68,101,116,101,99,116,111,114}, D{86,101,114,105,102,121},
	D{77,111,110,105,116,111,114}, D{71,117,97,114,100,105,97,110},
	D{83,101,110,116,105,110,101,108}, D{87,97,116,99,104,101,114},
	D{79,98,115,101,114,118,101,114}, D{83,117,115,112,105,99,105,111,117,115},
	D{70,108,97,103}, D{82,101,112,111,114,116},
}

local BLOCKED_ATTRS = {
	D{69,109,70,108,121}, D{66,108,111,99,107,67,97,109},
	D{70,108,121}, D{70,108,121,105,110,103}, D{73,115,70,108,121,105,110,103},
	D{85,115,105,110,103,70,108,121}, D{70,108,121,68,101,116,101,99,116,101,100},
	D{72,105,116,98,111,120,68,101,116,101,99,116,101,100},
	D{83,117,115,112,105,99,105,111,117,115}, D{70,108,97,103,103,101,100},
	D{67,104,101,97,116}, D{72,97,99,107}, D{65,67},
	D{66,97,110,110,101,100}, D{75,105,99,107}, D{65,67,70,108,97,103},
	D{78,111,67,108,105,112}, D{78,111,99,108,105,112},
	D{83,112,101,101,100,72,97,99,107}, D{71,111,100,77,111,100,101},
	D{72,105,116,98,111,120},
}

local BypassState = {
	Enabled = false,
	LoopRunning = false,
	ScriptsDisabled = 0,
	RemotesBlocked = 0,
	AttrsReset = 0,
}

local OriginalPrint = print
local OriginalWarn = warn

local function IsACMessage(msg)
	if type(msg) ~= "string" then return false end
	local lower = msg:lower()
	if lower:find("anti cheat") or lower:find("anticheat")
	   or lower:find("klz") or lower:find("initiated")
	   or lower:find("initated") or lower:find("v3.5") then
		return true
	end
	return false
end

local function HookPrint()
	print = function(...)
		local msg = tostring((...))
		if IsACMessage(msg) then return end
		OriginalPrint(...)
	end
	warn = function(...)
		local msg = tostring((...))
		if IsACMessage(msg) then return end
		OriginalWarn(...)
	end
end

local function UnhookPrint()
	print = OriginalPrint
	warn = OriginalWarn
end

local function DisableACScripts(container)
	if not container then return 0 end
	local count = 0
	pcall(function()
		for _, obj in pairs(container:GetDescendants()) do
			if obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
				local nameLower = obj.Name:lower()
				for _, acName in ipairs(AC_NAMES) do
					if nameLower:find(acName:lower(), 1, true) then
						pcall(function() obj.Disabled = true end)
						count += 1
						break
					end
				end
			end
		end
	end)
	return count
end

local function BlockRemote(remote)
	if not remote then return end
	pcall(function()
		if remote:IsA("RemoteEvent") then
			remote.OnClientEvent:Connect(function() end)
		end
	end)
end

local function BlockACRemotes(container)
	if not container then return end
	pcall(function()
		for _, child in pairs(container:GetDescendants()) do
			if child:IsA("RemoteEvent") then
				local nameLower = child.Name:lower()
				for _, acName in ipairs(AC_NAMES) do
					if nameLower:find(acName:lower(), 1, true) then
						BlockRemote(child)
						break
					end
				end
			end
		end
	end)
end

local function ResetAttributes()
	local count = 0
	pcall(function()
		for _, attr in ipairs(BLOCKED_ATTRS) do
			if LocalPlayer:GetAttribute(attr) ~= false and LocalPlayer:GetAttribute(attr) ~= nil then
				LocalPlayer:SetAttribute(attr, false)
				count += 1
			end
		end
	end)
	return count
end

local function RunBypassOnce()
	local s1 = DisableACScripts(ReplicatedStorage)
	pcall(function() DisableACScripts(LocalPlayer:FindFirstChild("PlayerScripts")) end)
	local s2 = DisableACScripts(StarterPlayer)
	pcall(function() DisableACScripts(game:GetService("ServerScriptService")) end)

	BlockACRemotes(ReplicatedStorage)
	pcall(function() BlockACRemotes(LocalPlayer:FindFirstChild("PlayerGui")) end)
	BlockACRemotes(workspace)

	local a = ResetAttributes()

	BypassState.ScriptsDisabled += s1 + s2
	BypassState.RemotesBlocked += 1
	BypassState.AttrsReset += a
end

local function StartBypass()
	if BypassState.LoopRunning then return end
	BypassState.LoopRunning = true
	HookPrint()

	task.spawn(function()
		while BypassState.Enabled and BypassState.LoopRunning do
			task.wait(3)
			pcall(RunBypassOnce)
		end
	end)
end

local function StopBypass()
	BypassState.Enabled = false
	BypassState.LoopRunning = false
	UnhookPrint()
end

-- ═══════════════════════════════════════════
-- VEHICLE FLY (aba Carro)
-- ═══════════════════════════════════════════
local FlyState
local SlamState = { ativo = false, geracao = 0, alvo = nil, hrp = nil, contatos = {}, gyroPai = nil, velocidadePai = nil, forcaVelocidade = nil, ganhoVelocidade = nil, carroRaiz = nil, frente = nil, ajuste = nil, torque = nil, forcaP = nil, amortecimento = nil }

local function cancelarSlam(motivo)
	SlamState.geracao += 1
	SlamState.ativo = false
	SlamState.alvo = nil
	SlamState.hrp = nil
	for _, conexao in ipairs(SlamState.contatos) do conexao:Disconnect() end
	SlamState.contatos = {}
	if FlyState and FlyState.bv and FlyState.bv.Parent then
		FlyState.bv.Velocity = Vector3.zero
		if SlamState.velocidadePai and SlamState.velocidadePai.Parent then
			FlyState.bv.Parent = SlamState.velocidadePai
			FlyState.bv.MaxForce = SlamState.forcaVelocidade
			FlyState.bv.P = SlamState.ganhoVelocidade
		end
	end
	if FlyState and FlyState.bg and FlyState.bg.Parent and SlamState.gyroPai and SlamState.gyroPai.Parent then
		FlyState.bg.Parent = SlamState.gyroPai
		FlyState.bg.CFrame = SlamState.gyroPai.CFrame
		FlyState.bg.MaxTorque = SlamState.torque
		FlyState.bg.P = SlamState.forcaP
		FlyState.bg.D = SlamState.amortecimento
	end
	SlamState.gyroPai = nil
	SlamState.velocidadePai = nil
	SlamState.forcaVelocidade = nil
	SlamState.ganhoVelocidade = nil
	SlamState.carroRaiz = nil
	SlamState.frente = nil
	SlamState.ajuste = nil
	SlamState.torque = nil
	SlamState.forcaP = nil
	SlamState.amortecimento = nil
	if FlyState and FlyState.ao and FlyState.ao.Parent then
		FlyState.ao.Enabled = true
	end
	if motivo then UI:Notify({ Title = "Slam encerrado", Content = motivo, Duration = 3 }) end
end

FlyState = {
	active = false,
	bv = nil,
	bg = nil,
	ao = nil,
	speed = 100,
	boostMult = 3,
	geracao = 0,
}

local function flyGetHrp()
	local char = LocalPlayer.Character
	if not char then return nil end
	return char:FindFirstChild("HumanoidRootPart")
end

local function flyStart()
	local hrp = flyGetHrp()
	if not hrp then
		UI:Notify({ Title = "Vehicle Fly", Content = "Senta num carro primeiro", Duration = 2 })
		return
	end

	if FlyState.active then return end
	FlyState.active = true
	FlyState.geracao += 1
	local minhaGeracao = FlyState.geracao
	local head = LocalPlayer.Character:FindFirstChild("Head") or hrp

	FlyState.bv = Instance.new("BodyVelocity")
	FlyState.bv.MaxForce = Vector3.new(9e4, 9e4, 9e4)
	FlyState.bv.Velocity = Vector3.zero
	FlyState.bv.Parent = head

	FlyState.bg = Instance.new("BodyGyro")
	FlyState.bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
	FlyState.bg.D = 1e5
	FlyState.bg.P = 1e5
	FlyState.bg.CFrame = CFrame.new(hrp.Position)
	FlyState.bg.Parent = head

	FlyState.ao = Instance.new("AlignOrientation")
	FlyState.ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
	FlyState.ao.Responsiveness = 500
	FlyState.ao.MaxAngularVelocity = 500
	FlyState.ao.Attachment0 = Instance.new("Attachment", head)
	FlyState.ao.Parent = head

	task.spawn(function()
		while FlyState.active and FlyState.geracao == minhaGeracao do
			local hrp2 = flyGetHrp()
			if not hrp2 or not FlyState.bv or not FlyState.bv.Parent then
				FlyState.active = false
				cancelarSlam("Vehicle Fly indisponível")
				break
			end
			local cam = workspace.CurrentCamera
			if not cam then task.wait() continue end

			local moveDir = Vector3.zero
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Frente)) then moveDir += cam.CFrame.LookVector end
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Tras)) then moveDir -= cam.CFrame.LookVector end
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Esquerda)) then moveDir -= cam.CFrame.RightVector end
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Direita)) then moveDir += cam.CFrame.RightVector end
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Subir)) then moveDir += Vector3.yAxis end
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Descer)) then moveDir -= Vector3.yAxis end

			local spd = FlyState.speed
			if (not capturandoTecla and not UIS:GetFocusedTextBox() and UIS:IsKeyDown(KeyBinds.Boost)) then
				spd = spd * FlyState.boostMult
			end

			if not SlamState.ativo then
				if moveDir.Magnitude > 0 then
					FlyState.bv.Velocity = moveDir.Unit * spd
				else
					FlyState.bv.Velocity = Vector3.zero
				end
			end

			local look = hrp2.CFrame.LookVector
			local lookFlat = Vector3.new(look.X, 0, look.Z)
			if lookFlat.Magnitude < 0.1 then
				lookFlat = Vector3.new(0, 0, -1)
			end
			local targetCF = CFrame.new(hrp2.Position, hrp2.Position + lookFlat)
			if not SlamState.ativo then
				FlyState.bg.CFrame = targetCF
				FlyState.ao.Attachment0.CFrame = targetCF
			end

			task.wait()
		end
	end)

	UI:Notify({ Title = "Vehicle Fly ON", Content = "WASD | R/F | Ctrl boost 3x", Duration = 3 })
end

local function flyStop()
	cancelarSlam()
	FlyState.active = false
	FlyState.geracao += 1
	if FlyState.ao and FlyState.ao.Attachment0 then FlyState.ao.Attachment0:Destroy() end
	for _, key in ipairs({"bv", "bg", "ao"}) do
		local obj = FlyState[key]
		if obj and obj.Parent then obj:Destroy() end
		FlyState[key] = nil
	end
	UI:Notify({ Title = "Vehicle Fly OFF", Content = "Voando desligado", Duration = 2 })
end

-- ═══════════════════════════════════════════
-- SLAM (compartilha o BodyVelocity do Vehicle Fly)
-- ═══════════════════════════════════════════
local RunService = game:GetService("RunService")

local function dadosAlvo(alvo)
	local cf, tamanho
	local parte
	if alvo:IsA("Model") then
		cf, tamanho = alvo:GetBoundingBox()
		parte = alvo:FindFirstChildWhichIsA("VehicleSeat", true) or alvo.PrimaryPart or alvo:FindFirstChildWhichIsA("BasePart", true)
	else
		cf, tamanho = alvo.CFrame, alvo.Size
		parte = alvo
	end
	local velocidade = parte and parte.AssemblyLinearVelocity or Vector3.zero
	local raiz = parte and parte.AssemblyRootPart
	return cf, tamanho, velocidade, raiz and raiz.Position or cf.Position
end

local function iniciarSlam(alvo)
	cancelarSlam()
	local pasta = workspace:FindFirstChild("CarrosSpawnados")
	local char = LocalPlayer.Character
	local hrp = flyGetHrp()
	local humanoid = char and char:FindFirstChildOfClass("Humanoid")
	local banco = humanoid and humanoid.SeatPart
	if not pasta or alvo.Parent ~= pasta or not hrp or not banco or humanoid.Health <= 0
		or not FlyState.active or not FlyState.bv or not FlyState.bv.Parent
		or not FlyState.bg or not FlyState.bg.Parent or not FlyState.ao or not FlyState.ao.Attachment0 then
		UI:Notify({ Title = "Slam", Content = "Sente no carro e ative Vehicle Fly antes de selecionar o alvo", Duration = 3 })
		return
	end
	local carro = banco:FindFirstAncestorOfClass("Model")
	local ancestral = banco
	while ancestral and ancestral ~= workspace do
		if ancestral.Parent == pasta and ancestral:IsA("Model") then carro = ancestral break end
		ancestral = ancestral.Parent
	end
	if carro == alvo then return end
	SlamState.geracao += 1
	local geracao = SlamState.geracao
	SlamState.ativo, SlamState.alvo, SlamState.hrp = true, alvo, hrp
	local tocou = false
	if carro then
		for _, peca in ipairs(carro:GetDescendants()) do
			if peca:IsA("BasePart") and peca.CanTouch then
				table.insert(SlamState.contatos, peca.Touched:Connect(function(outra)
					if SlamState.ativo and SlamState.geracao == geracao
						and (outra == alvo or outra:IsDescendantOf(alvo)) then tocou = true end
				end))
			end
		end
	end
	UI:Notify({ Title = "Slam", Content = "Batida manual automática: " .. alvo.Name, Duration = 2 })
	task.spawn(function()
		local fase = "recuar"
		local inicioFase = os.clock()
		local lado
		local ultimaRaiz, ultimaHora
		local velocidadeSuave = Vector3.zero
		local aceleracaoSuave = Vector3.zero
		local function restaurarOrientacao()
			if SlamState.gyroPai and FlyState.bg and SlamState.gyroPai.Parent then
				FlyState.bg.Parent = SlamState.gyroPai
				FlyState.bg.MaxTorque = SlamState.torque
				FlyState.bg.P = SlamState.forcaP
				FlyState.bg.D = SlamState.amortecimento
				SlamState.gyroPai, SlamState.ajuste = nil, nil
				if FlyState.ao then FlyState.ao.Enabled = true end
			end
		end
		while SlamState.ativo and SlamState.geracao == geracao do
			RunService.Heartbeat:Wait()
			if not SlamState.ativo or SlamState.geracao ~= geracao then break end
			local ok, erro = pcall(function()
				if not FlyState.active or not FlyState.bv or not FlyState.bv.Parent
					or not FlyState.bg or not FlyState.bg.Parent or not FlyState.ao or not FlyState.ao.Attachment0 then
					error("Vehicle Fly desligado")
				end
				if LocalPlayer.Character ~= char or not hrp.Parent or humanoid.Health <= 0
					or humanoid.SeatPart ~= banco then error("Jogador saiu do carro") end
				if alvo.Parent ~= pasta then error("Alvo removido") end
				local cf, tamanho, velocidadeFisica, posicaoRaiz = dadosAlvo(alvo)
				local agora = os.clock()
				local velocidadeObservada = velocidadeFisica
				if ultimaRaiz and ultimaHora then
					local dt = agora - ultimaHora
					if dt > 0.005 then
						local estimada = (posicaoRaiz - ultimaRaiz) / dt
						if estimada.Magnitude < 350 then velocidadeObservada = estimada * 0.55 + velocidadeFisica * 0.45 end
					end
				end
				local anterior = velocidadeSuave
				velocidadeSuave = velocidadeSuave:Lerp(velocidadeObservada, 0.35)
				local dt = math.max(agora - (ultimaHora or agora - 1 / 60), 1 / 120)
				local aceleracaoMedida = (velocidadeSuave - anterior) / dt
				if aceleracaoMedida.Magnitude > 450 then aceleracaoMedida = aceleracaoMedida.Unit * 450 end
				aceleracaoSuave = aceleracaoSuave:Lerp(aceleracaoMedida, 0.2)
				local velocidade = velocidadeSuave
				ultimaRaiz, ultimaHora = posicaoRaiz, agora
				local limite = FlyState.speed * FlyState.boostMult
				local function limitar(v, maximo)
					return v.Magnitude > maximo and v.Unit * maximo or v
				end
				-- A orientação do banco acompanha a curva mesmo sem PrimaryPart.
				local lateral = cf.RightVector
				local assento = alvo:FindFirstChildWhichIsA("VehicleSeat", true)
				if assento then lateral = assento.CFrame.RightVector end
				local plano = Vector3.new(lateral.X, 0, lateral.Z)
				if plano.Magnitude < 0.1 then plano = lado or Vector3.xAxis end
				plano = plano.Unit
				local relativo = hrp.Position - cf.Position
				if not lado or relativo.Magnitude > 55 then
					lado = relativo:Dot(plano) >= 0 and plano or -plano
				elseif fase == "recuar" then
					lado = lado:Dot(plano) >= 0 and plano or -plano
				end
				local frente = -lado
				local largura = math.abs(cf.RightVector:Dot(lado))*tamanho.X + math.abs(cf.LookVector:Dot(lado))*tamanho.Z
				local face = cf.Position + lado * (largura / 2)
				local posEspera = face + lado * 16 + Vector3.yAxis
				if fase == "bater" and relativo.Magnitude > 55 then
					fase, tocou = "recuar", false
				end
				local function prever(ponto, tempo)
					local ajuste = aceleracaoSuave * (0.5 * tempo * tempo)
					if ajuste.Magnitude > 8 then ajuste = ajuste.Unit * 8 end
					return ponto + velocidade * tempo + ajuste
				end
				if fase == "recuar" then
					restaurarOrientacao()
					local alvoCF = CFrame.lookAt(hrp.Position, hrp.Position + frente, Vector3.yAxis)
					FlyState.bg.CFrame = alvoCF
					FlyState.ao.Attachment0.CFrame = alvoCF
					-- Acompanhar o movimento e corrigir apenas o erro relativo.
					local erro = posEspera - hrp.Position
					local folga = (hrp.Position - face):Dot(lado)
					local transversal = erro - lado * erro:Dot(lado)
					local comando = velocidade + limitar(erro * 8, limite) + limitar(aceleracaoSuave * 0.045, 14)
					FlyState.bv.Velocity = limitar(comando, limite)
					if folga >= 10 and folga <= 22 and transversal.Magnitude <= 4 then
						fase, inicioFase, tocou = "bater", agora, false
					end
				else
					-- Mesmo BodyVelocity e velocidade do boost manual; ajusta somente a mira lateral.
					local raiz = banco.AssemblyRootPart
					if not raiz or not raiz.Parent then error("Montagem do carro indisponível") end
					if not SlamState.gyroPai then
						SlamState.gyroPai = FlyState.bg.Parent
						SlamState.torque, SlamState.forcaP, SlamState.amortecimento = FlyState.bg.MaxTorque, FlyState.bg.P, FlyState.bg.D
						SlamState.ajuste = banco.CFrame.Rotation:Inverse() * raiz.CFrame.Rotation
						FlyState.ao.Enabled = false
						FlyState.bg.Parent = raiz
						local torque = math.clamp(raiz.AssemblyMass * 1e5, 1e6, 1e8)
						FlyState.bg.MaxTorque = Vector3.new(torque, torque, torque)
						FlyState.bg.P, FlyState.bg.D = 1e6, 1e4
					end
					local velocidadeFechamento = math.max(130, FlyState.speed * FlyState.boostMult - velocidade:Dot(frente))
					local tempoImpacto = math.clamp((face - hrp.Position).Magnitude / velocidadeFechamento, 0.05, 0.25)
					local previsto = prever(face, tempoImpacto)
					local rumo = previsto - raiz.Position
					local rumoPlano = Vector3.new(rumo.X, 0, rumo.Z)
					local direcao = frente
					if rumoPlano.Magnitude > 2 and rumoPlano.Unit:Dot(frente) > 0.35 then
						direcao = (frente * 0.6 + rumoPlano.Unit * 0.4).Unit
					end
					local inclinacao = (direcao - Vector3.yAxis * 0.18).Unit
					FlyState.bg.CFrame = CFrame.lookAt(raiz.Position, raiz.Position + inclinacao, Vector3.yAxis) * SlamState.ajuste
					local delta = previsto - hrp.Position - velocidade * tempoImpacto
					local correcaoLateral = delta - frente * delta:Dot(frente)
					local ajuste = correcaoLateral.Magnitude > 0.2
						and correcaoLateral.Unit * math.min(correcaoLateral.Magnitude * 6, 90) or Vector3.zero
					FlyState.bv.Velocity = limitar(velocidade + frente * limite + ajuste, limite)
					if (tocou and agora - inicioFase > 0.35) or (not tocou and (hrp.Position - face):Dot(lado) < -3) or agora - inicioFase > 0.45 then
						fase, inicioFase, tocou = "recuar", agora, false
					end
				end
			end)
			if not ok then
				if SlamState.geracao == geracao then cancelarSlam(tostring(erro)) end
				break
			end
		end
	end)
end

-- ═══════════════════════════════════════════
-- ESP: destaque, nome, vida e distância
local ESP_COR = Color3.fromRGB(0, 200, 255)
local ESP_DISTANCIA_PERTO = 30
local EspState = { active = false, generation = 0, players = {}, watchers = {}, global = {} }
local function espRemover(plr)
	local dados = EspState.players[plr]
	if not dados then return end
	EspState.players[plr] = nil
	if dados.conexao then dados.conexao:Disconnect() end
	if dados.pasta then dados.pasta:Destroy() end
end
local function espCriar(plr)
	if not EspState.active or plr == LocalPlayer then return end
	local geracao = EspState.generation
	local char = plr.Character
	if not char then return end
	local humanoid = char:WaitForChild("Humanoid", 10)
	local root = char:WaitForChild("HumanoidRootPart", 10)
	local head = char:WaitForChild("Head", 10)
	if not (humanoid and root and head) or not EspState.active
		or EspState.generation ~= geracao or plr.Character ~= char then return end
	espRemover(plr)
	local pasta = Instance.new("Folder")
	pasta.Name = "ESP"
	pasta.Parent = char
	local destaque = Instance.new("Highlight")
	destaque.Adornee = char
	destaque.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	destaque.FillColor = plr.Team and plr.TeamColor.Color or ESP_COR
	destaque.FillTransparency = 0.7
	destaque.OutlineColor = Color3.new(1, 1, 1)
	destaque.OutlineTransparency = 0
	destaque.Parent = pasta
	local billboard = Instance.new("BillboardGui")
	billboard.Adornee = head
	billboard.Size = UDim2.fromOffset(380, 20)
	billboard.StudsOffset = Vector3.new(0, 2, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = pasta
	local texto = Instance.new("TextLabel")
	texto.Size = UDim2.fromScale(1, 1)
	texto.BackgroundTransparency = 1
	texto.Font = Enum.Font.GothamBold
	texto.TextSize = 10
	texto.TextColor3 = Color3.new(1, 1, 1)
	texto.RichText = true
	texto.Parent = billboard
	local contorno = Instance.new("UIStroke")
	contorno.Thickness = 1
	contorno.Color = Color3.new(0, 0, 0)
	contorno.Parent = texto
	local conexao = RunService.RenderStepped:Connect(function()
		if not EspState.active or EspState.generation ~= geracao or not root.Parent then return end
		local meuChar = LocalPlayer.Character
		local meuRoot = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
		if not meuRoot then return end
		local distancia = math.floor((meuRoot.Position - root.Position).Magnitude)
		local vida = math.floor(humanoid.Health * 10 + 0.5) / 10
		local fracao = math.clamp(humanoid.Health / math.max(humanoid.MaxHealth, 1), 0, 1)
		local corVida = Color3.fromHSV(fracao * 0.33, 0.85, 1):ToHex()
		texto.TextSize = distancia <= ESP_DISTANCIA_PERTO and 14 or 10
		texto.Text = `{plr.Name} | <font color="#{corVida}">{vida}</font> | {distancia}`
	end)
	EspState.players[plr] = { pasta = pasta, conexao = conexao }
end
local function espObservar(plr)
	if EspState.watchers[plr] then return end
	EspState.watchers[plr] = {
		plr.CharacterAdded:Connect(function() espRemover(plr) task.spawn(espCriar, plr) end),
		plr:GetPropertyChangedSignal("TeamColor"):Connect(function() task.spawn(espCriar, plr) end),
	}
	if plr.Character then task.spawn(espCriar, plr) end
end
local function espStop()
	EspState.active = false
	EspState.generation += 1
	for _, conexao in ipairs(EspState.global) do conexao:Disconnect() end
	table.clear(EspState.global)
	for _, conexoes in pairs(EspState.watchers) do
		for _, conexao in ipairs(conexoes) do conexao:Disconnect() end
	end
	table.clear(EspState.watchers)
	for plr in pairs(EspState.players) do espRemover(plr) end
end
local function espStart()
	if EspState.active then return end
	EspState.active = true
	EspState.generation += 1
	for _, plr in ipairs(Players:GetPlayers()) do espObservar(plr) end
	table.insert(EspState.global, Players.PlayerAdded:Connect(espObservar))
	table.insert(EspState.global, Players.PlayerRemoving:Connect(function(plr)
		espRemover(plr)
		local conexoes = EspState.watchers[plr]
		if conexoes then for _, conexao in ipairs(conexoes) do conexao:Disconnect() end end
		EspState.watchers[plr] = nil
	end))
end

-- MENU
-- ═══════════════════════════════════════════
local Window = UI:CreateWindow({ Name = "Carro Chefe Menu" })
tela = UI:GetScreenGui()

-- ABA: BYPASS
local TabBypass = Window:CreateTab("Bypass")
local bypassInfo = TabBypass:CreateParagraph({ Title = "Bypass ativo", Content = "KLZ v3.5 neutralizado | Loop 3s | Sem getreg/newcc/__namecall" })

TabBypass:CreateToggle({
	Name = "Bypass AC",
	Description = "Desativa scripts de AC, bloqueia remotes, reseta attributes. Sem hooks de memória.",
	CurrentValue = true,
	Callback = function(v)
		BypassState.Enabled = v
		if v then
			bypassInfo:Set({ Title = "Bypass ativo", Content = "KLZ v3.5 neutralizado | Loop 3s | Sem getreg/newcc/__namecall" })
			StartBypass()
			UI:Notify({ Title = "Bypass KLZ ativo", Content = "Loop 3s | Scripts + Remotes + Attributes", Duration = 3 })
		else
			bypassInfo:Set({ Title = "Bypass desativado", Content = "O AC está livre para detectar" })
			StopBypass()
			UI:Notify({ Title = "Bypass desativado", Content = "Cuidado: o AC está ativo", Duration = 3 })
		end
	end,
})

TabBypass:CreateButton({
	Name = "Rescan agora",
	Description = "Re-executa o bypass imediatamente.",
	Callback = function()
		pcall(RunBypassOnce)
		UI:Notify({ Title = "Rescan feito", Content = "Scripts: " .. BypassState.ScriptsDisabled .. " | Attrs: " .. BypassState.AttrsReset, Duration = 2 })
	end,
})

-- ABA: CARRO (Vehicle Fly)
local TabCarro = Window:CreateTab("Carro")
local carroInfo = TabCarro:CreateParagraph({ Title = "Vehicle Fly", Content = "WASD move | R/F sobe/desce | Ctrl = boost 3x em qualquer direção" })

TabCarro:CreateToggle({
	Name = "Vehicle Fly",
	Description = "Voa com o carro. Segura Ctrl pra boost 3x. Anti-flip: carro sempre plano, nunca vira de bico.",
	CurrentValue = false,
	Callback = function(v)
		if v then
			flyStart()
		else
			flyStop()
		end
	end,
})

TabCarro:CreateButton({
	Name = "Sair debaixo do chão",
	Description = "Se o carro atravessar o chão, traz o veículo para cima da superfície.",
	Callback = function()
		cancelarSlam()
		local ok, erro = pcall(function()
			local personagem = LocalPlayer.Character
			local humanoid = personagem and personagem:FindFirstChildOfClass("Humanoid")
			local banco = humanoid and humanoid.SeatPart
			if not banco then error("Entre no carro antes de usar o resgate") end
			local raiz = banco.AssemblyRootPart
			if not raiz then error("Não encontrei a peça principal do carro") end
			local carro = banco:FindFirstAncestorOfClass("Model")
			local pasta = workspace:FindFirstChild("CarrosSpawnados")
			-- Se o carro estiver na pasta de veículos, mover o Model inteiro.
			local ancestral = banco.Parent
			while ancestral and ancestral ~= workspace do
				if ancestral.Parent == pasta and ancestral:IsA("Model") then
					carro = ancestral
					break
				end
				ancestral = ancestral.Parent
			end
			local objeto = carro or raiz
			local parametros = RaycastParams.new()
			parametros.FilterType = Enum.RaycastFilterType.Exclude
			parametros.FilterDescendantsInstances = { objeto, personagem }
			parametros.RespectCanCollide = true
			local acerto = workspace:Raycast(raiz.Position + Vector3.yAxis * 600, -Vector3.yAxis * 1200, parametros)
			if not acerto then error("Não encontrei uma superfície acima do carro") end
			local cf, tamanho
			if objeto:IsA("Model") then
				cf, tamanho = objeto:GetBoundingBox()
			else
				cf, tamanho = objeto.CFrame, objeto.Size
			end
			local metadeVertical = (math.abs(cf.RightVector.Y) * tamanho.X
				+ math.abs(cf.UpVector.Y) * tamanho.Y
				+ math.abs(cf.LookVector.Y) * tamanho.Z) / 2
			local deslocamento = acerto.Position.Y + metadeVertical + 6 - cf.Position.Y
			if deslocamento <= 0 then
				UI:Notify({ Title = "Resgate", Content = "O carro já está acima da superfície", Duration = 3 })
				return
			end
			if FlyState.bv and FlyState.bv.Parent then FlyState.bv.Velocity = Vector3.zero end
			local deslocar = Vector3.yAxis * deslocamento
			if objeto:IsA("Model") then
				objeto:PivotTo(objeto:GetPivot() + deslocar)
			else
				objeto.CFrame += deslocar
			end
			raiz.AssemblyLinearVelocity = Vector3.zero
			raiz.AssemblyAngularVelocity = Vector3.zero
			UI:Notify({ Title = "Resgate", Content = "Carro colocado acima do chão", Duration = 3 })
		end)
		if not ok then UI:Notify({ Title = "Resgate", Content = tostring(erro), Duration = 4 }) end
	end,
})

-- SUB-ABA: SLAM
local SubSlam = TabCarro:CreateSubTab("Slam")
SubSlam:CreateParagraph({ Title = "Slam", Content = "Carros até 300 studs, ordenados por distância. O número identifica cada carro mesmo quando o modelo tem o mesmo nome." })
SubSlam:CreateButton({
	Name = "Cancelar slam",
	Description = "Para o ciclo imediatamente e zera a velocidade do Vehicle Fly.",
	Callback = function() cancelarSlam() end,
})

local botoesSlam = {}
local proximoIdSlam = 0
local ALCANCE_SLAM = 300
local listaSlamAtiva = true
local function atualizarListaSlam()
	local pasta = workspace:FindFirstChild("CarrosSpawnados")
	local presentes = {}
	local candidatos = {}
	local hrp = flyGetHrp()
	local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	local banco = humanoid and humanoid.SeatPart
	local carroProprio = banco
	while carroProprio and carroProprio.Parent ~= pasta and carroProprio ~= workspace do
		carroProprio = carroProprio.Parent
	end
	if pasta and hrp then
		for _, carro in ipairs(pasta:GetChildren()) do
			if carro ~= carroProprio and (carro:IsA("Model") or carro:IsA("BasePart")) then
				local centro
				local ok = pcall(function()
					if carro:IsA("Model") then
						local cf = carro:GetBoundingBox()
						centro = cf.Position
					else
						centro = carro.Position
					end
				end)
				if ok and centro then
					local distancia = (centro - hrp.Position).Magnitude
					if distancia <= ALCANCE_SLAM or SlamState.alvo == carro then
						table.insert(candidatos, { carro = carro, distancia = distancia })
					end
				end
			end
		end
	end
	table.sort(candidatos, function(a, b)
		if a.distancia == b.distancia then return a.carro.Name < b.carro.Name end
		return a.distancia < b.distancia
	end)
	local ordenados = {}
	for indice, candidato in ipairs(candidatos) do
		local carro = candidato.carro
		if indice <= 25 or SlamState.alvo == carro then
			presentes[carro] = true
			local item = botoesSlam[carro]
			if not item then
				proximoIdSlam += 1
				local instancia = carro
				item = { tipo = "botao", dinamico = true, id = proximoIdSlam,
					callback = function() iniciarSlam(instancia) end }
				botoesSlam[carro] = item
			end
			item.nome = string.format("#%d %d studs %s", item.id, math.floor(candidato.distancia + 0.5), carro.Name)
			item.descricao = string.format("%s | Instância #%d | Distância: %.0f studs", carro.Name, item.id, candidato.distancia)
			table.insert(ordenados, item)
		end
	end
	for carro, item in pairs(botoesSlam) do
		if not presentes[carro] then
			botoesSlam[carro] = nil
			if SlamState.alvo == carro and carro.Parent ~= pasta then cancelarSlam("Alvo removido") end
		end
	end
	SubSlam:AtualizarItensDinamicos(ordenados)
end

local conexaoRespawnSlam = LocalPlayer.CharacterRemoving:Connect(function()
	cancelarSlam()
end)
tela.Destroying:Connect(function()
	listaSlamAtiva = false
	espStop()
	cancelarSlam()
	conexaoRespawnSlam:Disconnect()
	for carro, item in pairs(botoesSlam) do
		SubSlam:RemoverItem(item)
		botoesSlam[carro] = nil
	end
end)
task.spawn(function()
	while listaSlamAtiva and tela.Parent do
		local ok, erro = pcall(atualizarListaSlam)
		if not ok then UI:Notify({ Title = "Slam", Content = tostring(erro), Duration = 3 }) end
		task.wait(1)
	end
end)

-- ABA: ESP
local TabEsp = Window:CreateTab("ESP")
local espInfo = TabEsp:CreateParagraph({ Title = "Player ESP", Content = "Highlight, nome, vida e distância. Pressione P para ligar ou desligar." })

local espToggle = TabEsp:CreateToggle({
	Name = "Player ESP",
	Description = "Destaque através das paredes, nome, vida e distância. Tecla P.",
	CurrentValue = false,
	Callback = function(v)
		if v then
			espStart()
		else
			espStop()
		end
	end,
})

local conexaoTeclaEsp = UIS.InputBegan:Connect(function(input, digitando)
	if digitando or capturandoTecla or UIS:GetFocusedTextBox() or input.KeyCode ~= KeyBinds.ESP then return end
	local novoEstado = not EspState.active
	espToggle:Set(novoEstado)
	if novoEstado then espStart() else espStop() end
end)
tela.Destroying:Connect(function()
	conexaoTeclaEsp:Disconnect()
	espStop()
end)

-- ABA: CONFIG
local TabCfg = Window:CreateTab("Config")

local TabKeys = TabCfg:CreateSubTab("KeyBinds")
TabKeys:CreateParagraph({Title="KeyBinds", Content="Clique em um atalho e pressione a nova tecla. Esc cancela. As alterações valem nesta sessão."})
local controlesTeclas = {}
local nomesTeclas = {
 {"Menu", "Abrir / fechar menu"}, {"ESP", "Ligar / desligar ESP"},
}
local function atualizarRotulosTeclas()
 for _, par in ipairs(nomesTeclas) do
  local controle = controlesTeclas[par[1]]
  if controle then controle:SetName(par[2] .. "  [" .. KeyBinds[par[1]].Name .. "]") end
 end
end
local function encerrarCaptura()
 if capturaConexao then capturaConexao:Disconnect(); capturaConexao=nil end
 capturandoTecla=false
 atualizarRotulosTeclas()
end
for _, par in ipairs(nomesTeclas) do
 local id, nome = par[1], par[2]
 controlesTeclas[id] = TabKeys:CreateButton({
  Name=nome .. "  [" .. KeyBinds[id].Name .. "]",
  Callback=function()
   if UIS.TouchEnabled and not UIS.KeyboardEnabled then
    UI:Notify({Title="KeyBinds",Content="Conecte um teclado para alterar atalhos. No celular, use os controles de toque.",Duration=4})
    return
   end
   encerrarCaptura()
   capturandoTecla=true
   controlesTeclas[id]:SetName(nome .. "  [pressione uma tecla]")
   capturaConexao=UIS.InputBegan:Connect(function(input)
    if input.UserInputType~=Enum.UserInputType.Keyboard or input.KeyCode==Enum.KeyCode.Unknown then return end
    local tecla=input.KeyCode
    -- Aguarda os demais handlers do mesmo evento antes de liberar os atalhos.
    task.defer(function()
     if not capturandoTecla then return end
     if tecla==Enum.KeyCode.Escape then encerrarCaptura();return end
     for _, atalho in ipairs(nomesTeclas) do
      local outro = atalho[1]
      local valor = KeyBinds[outro]
      if outro~=id and valor==tecla then
       UI:Notify({Title="KeyBinds",Content="Essa tecla já está em uso: " .. outro,Duration=3})
       return
      end
     end
     KeyBinds[id]=tecla
     encerrarCaptura()
     UI:Notify({Title="KeyBinds",Content=nome .. ": " .. tecla.Name,Duration=3})
    end)
   end)
  end,
 })
end
tela.Destroying:Connect(function()
 if capturaConexao then capturaConexao:Disconnect();capturaConexao=nil end
 capturandoTecla=false
end)


TabCfg:CreateToggle({
	Name = "Sons do menu",
	Description = "Liga ou desliga os sons.",
	CurrentValue = true,
	Callback = function(v) CONFIG.sons = v end,
})

TabCfg:CreateToggle({
	Name = "Notificações",
	Description = "Mostra avisos no canto da tela.",
	CurrentValue = true,
	Callback = function(v) CONFIG.avisos = v end,
})

TabCfg:CreateToggle({
	Name = "Animações do menu",
	Description = "Transições suaves ao abrir o painel e navegar pelos controles.",
	CurrentValue = true,
	Callback = function(v) Window:SetAnimacoes(v) end,
})

TabCfg:CreateButton({
	Name = "Resetar posição",
	Description = "Volta o menu para o lugar inicial.",
	Callback = function() Window:ResetarPosicao() end,
})

TabCfg:CreateButton({
	Name = "Fechar tudo",
	Description = "Desativa tudo e remove o menu.",
	Callback = function()
		flyStop()
		espStop()
		StopBypass()
		Window:Fechar()
	end,
})

-- ═══════════════════════════════════════════

BypassState.Enabled = true
task.defer(function()
	RunBypassOnce()
	StartBypass()
end)

-- ===== Misc > Evento: localizador de presentes e elfos =====
do
local function rotulo(pai, props)
 local base = {TextColor3=Color3.new(1,1,1)}
 for k,v in pairs(props or {}) do base[k]=v end
 return texto(pai,"",base)
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local ativo = false
local marcadores = {}

local antigo = player:WaitForChild("PlayerGui"):FindFirstChild("ESPPresentes")
if antigo then antigo:Destroy() end
for _, a in ipairs(workspace.Terrain:GetChildren()) do
	if a.Name == "PresenteVisto" then a:Destroy() end
end
local pasta = novo("ScreenGui", { Name = "ESPPresentes", ResetOnSpawn = false }, player.PlayerGui)

local Tab = Window:CreateTab("Evento")
local contador = Tab:CreateParagraph({ Title = "Encontrados: 0", Content = "Ative o ESP" })

-- ===== Detecção =====
local alvo = { acao = "Pegar", parte = "proxypart" }
local function partePresente(prompt)
	local parte = prompt.Parent
	if prompt.ActionText == alvo.acao and parte and parte:IsA("BasePart") and parte.Name == alvo.parte then
		return parte
	end
	return nil
end

-- ===== Marcadores =====
local lembrados = {}

local function esquecer(i)
	local l = table.remove(lembrados, i)
	l.ponto:Destroy()
	l.placa:Destroy()
end

local function lembrar(pos)
	local ponto = novo("Attachment", { Name = "PresenteVisto", Position = pos }, workspace.Terrain)
	local placa = novo("BillboardGui", {
		Adornee = ponto, Size = UDim2.fromOffset(160, 30), AlwaysOnTop = true,
	}, pasta)
	local texto = rotulo(placa, {
		Font = Enum.Font.GothamBold, TextSize = 14, TextStrokeTransparency = 0,
		TextColor3 = Color3.fromRGB(255, 220, 90), TextXAlignment = Enum.TextXAlignment.Center,
	})
	table.insert(lembrados, { pos = pos, ponto = ponto, placa = placa, texto = texto })
end

local function remover(obj)
	local m = marcadores[obj]
	if m then
		m.caixa:Destroy()
		m.placa:Destroy()
		marcadores[obj] = nil
	end
end

local function limpar()
	for obj in pairs(marcadores) do remover(obj) end
	while #lembrados > 0 do esquecer(#lembrados) end
end

local function marcar(obj, parte, prompt)
	for outro, m in pairs(marcadores) do
		if outro == obj or obj:IsDescendantOf(outro) or (m.parte.Position - parte.Position).Magnitude < 3 then
			return
		end
	end

	for i = #lembrados, 1, -1 do
		if (lembrados[i].pos - parte.Position).Magnitude < 3 then esquecer(i) end
	end

	local caixa = novo("BoxHandleAdornment", {
		Adornee = parte, Size = parte.Size + Vector3.new(0.2, 0.2, 0.2),
		Color3 = Color3.fromRGB(0, 255, 100), Transparency = 0.5,
		AlwaysOnTop = true, ZIndex = 5,
	}, pasta)
	local placa = novo("BillboardGui", {
		Adornee = parte, Size = UDim2.fromOffset(140, 30),
		StudsOffset = Vector3.new(0, 3, 0), AlwaysOnTop = true,
	}, pasta)
	local texto = rotulo(placa, {
		Font = Enum.Font.GothamBold, TextSize = 14, TextStrokeTransparency = 0,
		TextXAlignment = Enum.TextXAlignment.Center,
	})

	marcadores[obj] = { caixa = caixa, placa = placa, texto = texto, parte = parte, prompt = prompt }
end

local function escanear()
	for i, obj in ipairs(workspace:GetDescendants()) do
		if not ativo or not pasta.Parent then return end
		if obj:IsA("ProximityPrompt") and obj.Enabled then
			local parte = partePresente(obj)
			if parte and not marcadores[parte] then marcar(parte, parte, obj) end
		end
		if i % 2000 == 0 then task.wait() end
	end
end

-- ===== Elfos =====
local elfosAtivo = false
local elfos = {}
local totalElfos = 0

local function removerElfo(prompt)
	local e = elfos[prompt]
	if e then
		e.caixa:Destroy()
		e.placa:Destroy()
		elfos[prompt] = nil
	end
end

local function limparElfos()
	for prompt in pairs(elfos) do removerElfo(prompt) end
	totalElfos = 0
end

local function marcarElfo(prompt, parte)
	totalElfos = totalElfos + 1
	local caixa = novo("BoxHandleAdornment", {
		Adornee = parte, Size = parte.Size + Vector3.new(0.2, 0.2, 0.2),
		Color3 = Color3.fromRGB(255, 60, 60), Transparency = 0.5,
		AlwaysOnTop = true, ZIndex = 5,
	}, pasta)
	local placa = novo("BillboardGui", {
		Adornee = parte, Size = UDim2.fromOffset(220, 64),
		StudsOffset = Vector3.new(0, 4, 0), AlwaysOnTop = true,
	}, pasta)
	local texto = rotulo(placa, {
		Font = Enum.Font.GothamBold, TextSize = 13, TextStrokeTransparency = 0,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	elfos[prompt] = { numero = totalElfos, caixa = caixa, placa = placa, texto = texto, parte = parte }

	print("===== ELFO ENCONTRADO =====\nCaminho: " .. prompt:GetFullName()
		.. "\n\nPrompt: " .. prompt.Name
		.. "\nAção: " .. prompt.ActionText
		.. "\nObjeto: " .. prompt.ObjectText
		.. "\nDentro de: " .. parte.Name .. " (" .. parte.ClassName .. ")"
		.. "\nSegurar: " .. prompt.HoldDuration .. "s")
end

local function escanearElfos()
	local atividades = workspace:FindFirstChild("AtividadesNatal")
	if not atividades then return end
	for _, obj in ipairs(atividades:GetDescendants()) do
		if obj:IsA("ProximityPrompt") and obj.ObjectText == "Elfo do Papai Noel" and not elfos[obj] then
			local parte = obj.Parent
			if parte and parte:IsA("BasePart") then marcarElfo(obj, parte) end
		end
	end
end

-- ===== Interface =====
Tab:CreateToggle({
	Name = "Mostrar presentes",
	Description = "Marca os presentes e mostra a distância.",
	CurrentValue = false,
	Callback = function(v)
		ativo = v
		if not v then limpar() end
	end,
})

Tab:CreateToggle({
	Name = "Mostrar elfos",
	Description = "Mostra os elfos e os dados de cada um.",
	CurrentValue = false,
	Callback = function(v)
		elfosAtivo = v
		if v then escanearElfos() else limparElfos() end
	end,
})

-- ===== Coleta automática de elfos =====
do
local RunService = game:GetService("RunService")
local VELOCIDADE, PROFUNDIDADE = 120, 8
local Coleta = { ativo = false, geracao = 0, partes = {}, noclip = nil, bv = nil, bg = nil }

local function avisar(msg)
	UI:Notify({ Title = "Coleta Elfos", Content = msg, Duration = 3 })
end

local function raizAtual()
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return nil end
	return char:FindFirstChild("HumanoidRootPart"), hum
end

local function limpar()
	if Coleta.noclip then Coleta.noclip:Disconnect(); Coleta.noclip = nil end
	if Coleta.bv then Coleta.bv:Destroy(); Coleta.bv = nil end
	if Coleta.bg then Coleta.bg:Destroy(); Coleta.bg = nil end
	for parte in pairs(Coleta.partes) do
		if parte.Parent then parte.CanCollide = true end
	end
	table.clear(Coleta.partes)
end

local function ativarFly(hrp)
	-- o Humanoid religa a colisão a cada passo de física, por isso o noclip fica em loop
	Coleta.noclip = RunService.Stepped:Connect(function()
		local char = LocalPlayer.Character
		if not char then return end
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") and p.CanCollide then
				Coleta.partes[p] = true
				p.CanCollide = false
			end
		end
	end)
	Coleta.bv = novo("BodyVelocity", { MaxForce = Vector3.new(1e6, 1e6, 1e6), Velocity = Vector3.zero }, hrp)
	Coleta.bg = novo("BodyGyro", { MaxTorque = Vector3.new(1e6, 1e6, 1e6), P = 1e5, D = 1e3, CFrame = hrp.CFrame.Rotation }, hrp)
end

local function voarAte(destino, geracao)
	local inicio = os.clock()
	while Coleta.geracao == geracao and os.clock() - inicio < 30 do
		local hrp = raizAtual()
		if not hrp or not Coleta.bv or not Coleta.bv.Parent then return false end
		local delta = destino - hrp.Position
		if delta.Magnitude < 3 then
			Coleta.bv.Velocity = Vector3.zero
			return true
		end
		Coleta.bv.Velocity = delta.Unit * math.min(VELOCIDADE, delta.Magnitude * 8)
		task.wait()
	end
	return false
end

-- deixa o prompt dos elfos tocável (mobile); em task.spawn para não travar o menu
task.spawn(function()
	local atividades = workspace:WaitForChild("AtividadesNatal")
	local function configurar(obj)
		if obj:IsA("ProximityPrompt") and obj.ObjectText == "Elfo do Papai Noel" then
			obj.ClickablePrompt = true
		end
	end
	for _, obj in ipairs(atividades:GetDescendants()) do
		configurar(obj)
	end
	atividades.DescendantAdded:Connect(configurar)
end)

local function dispararPrompt(prompt)
	if fireproximityprompt then
		pcall(fireproximityprompt, prompt)
		task.wait(prompt.HoldDuration + 0.3)
		if not prompt:IsDescendantOf(workspace) or not prompt.Enabled then return end
	end
	-- se o elfo continua ativo, segura o prompt (funciona também no celular)
	pcall(function()
		prompt.RequiresLineOfSight = false
		prompt:InputHoldBegin()
		task.wait(prompt.HoldDuration + 0.2)
		prompt:InputHoldEnd()
	end)
end

local function listarElfos()
	local lista = {}
	local raiz = workspace:FindFirstChild("AtividadesNatal")
	local function varrer(onde)
		for _, obj in ipairs(onde:GetDescendants()) do
			if obj:IsA("ProximityPrompt") and obj.ObjectText == "Elfo do Papai Noel" and obj.Enabled
				and obj.Parent and obj.Parent:IsA("BasePart") then
				table.insert(lista, { prompt = obj, pos = obj.Parent.Position })
			end
		end
	end
	if raiz then varrer(raiz) end
	if not raiz then varrer(workspace) end
	return lista
end

local function pousar()
	local raiz = raizAtual()
	-- vai para o último elfo alcançado (ou o ponto de partida) se ainda for o mesmo personagem que estava voando
	if raiz and Coleta.bv and Coleta.bv.Parent == raiz and Coleta.retorno then
		raiz.CFrame = Coleta.retorno
		raiz.AssemblyLinearVelocity = Vector3.zero
	end
	limpar()
end

local function executar()
	if Coleta.ativo then return end
	Coleta.ativo = true
	Coleta.geracao += 1
	local geracao = Coleta.geracao
	avisar("Loop ligado")

	task.spawn(function()
		local espera = {} -- evita insistir no mesmo elfo logo depois de tentar
		while Coleta.geracao == geracao do
			local raiz, hum = raizAtual()
			local alvo, menor = nil, math.huge
			if raiz and not hum.SeatPart then
				for _, elfo in ipairs(listarElfos()) do
					local d = (elfo.pos - raiz.Position).Magnitude
					if d < menor and os.clock() >= (espera[elfo.prompt] or 0) then
						alvo, menor = elfo, d
					end
				end
			end

			if not alvo then
				-- sem elfo (ou morto / no carro): fica no último elfo, desliga o voo e espera
				pousar()
				task.wait(2)
				continue
			end

			if not Coleta.bv or Coleta.bv.Parent ~= raiz then
				limpar()
				Coleta.retorno = raiz.CFrame
				ativarFly(raiz)
			end

			-- desce, atravessa por baixo da terra e sobe no elfo
			local fundo = math.min(raiz.Position.Y, alvo.pos.Y) - PROFUNDIDADE
			if voarAte(Vector3.new(raiz.Position.X, fundo, raiz.Position.Z), geracao)
				and voarAte(Vector3.new(alvo.pos.X, fundo, alvo.pos.Z), geracao)
				and voarAte(alvo.pos + Vector3.new(0, 2, 0), geracao) then
				-- daqui em diante, é neste elfo que o personagem fica quando não houver outro
				Coleta.retorno = CFrame.new(alvo.pos + Vector3.new(0, 2, 0))
				task.wait(0.3)
				if Coleta.geracao ~= geracao then break end
				if alvo.prompt:IsDescendantOf(workspace) and alvo.prompt.Enabled then
					dispararPrompt(alvo.prompt)
					task.wait(0.5)
				end
			end
			espera[alvo.prompt] = os.clock() + 8
			task.wait()
		end
	end)
end

local function cancelar(silencioso)
	if not Coleta.ativo then return end
	Coleta.geracao += 1
	Coleta.ativo = false
	pousar()
	if not silencioso then avisar("Loop desligado") end
end

Tab:CreateToggle({
	Name = "Coletar elfos (loop)",
	CurrentValue = false,
	Callback = function(v)
		if v then executar() else cancelar() end
	end,
})

tela.Destroying:Connect(function() cancelar(true) end)
end

tela.Destroying:Connect(function()
 ativo=false
 elfosAtivo=false
 limpar()
 limparElfos()
 pasta:Destroy()
end)
-- procura novos presentes e elfos
task.spawn(function()
	while pasta.Parent do
		if ativo then escanear() end
		if elfosAtivo then escanearElfos() end
		task.wait(3)
	end
end)

-- atualiza distâncias e remove o que sumiu
task.spawn(function()
	while pasta.Parent do
		local raiz = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local limite = UIS.TouchEnabled and 4 or 8

		local distancias = {}
		for obj, m in pairs(marcadores) do
			local sumiu = not m.prompt:IsDescendantOf(workspace) or not m.prompt.Enabled
			if sumiu or not obj:IsDescendantOf(workspace) or not m.parte:IsDescendantOf(workspace) then
				local pos = m.parte.Position
				local longe = raiz and (pos - raiz.Position).Magnitude > 60
				local descarregou = not m.prompt:IsDescendantOf(workspace)
				remover(obj)
				if ativo and workspace.StreamingEnabled and descarregou and longe then lembrar(pos) end
			elseif raiz then
				local d = math.floor((m.parte.Position - raiz.Position).Magnitude)
				m.texto.Text = "🎁 " .. d .. " studs"
				table.insert(distancias, d)
			end
		end
		for i = #lembrados, 1, -1 do
			local l = lembrados[i]
			if raiz then
				local d = math.floor((l.pos - raiz.Position).Magnitude)
				if d < 40 then
					esquecer(i)
				else
					l.texto.Text = "🎁 " .. d .. " studs (visto)"
					table.insert(distancias, d)
				end
			end
		end

		local listaElfos = {}
		for prompt, e in pairs(elfos) do
			if not prompt:IsDescendantOf(workspace) or not e.parte:IsDescendantOf(workspace) then
				removerElfo(prompt)
			elseif raiz then
				local d = math.floor((e.parte.Position - raiz.Position).Magnitude)
				local estado = prompt.Enabled and "disponível" or "indisponível"
				e.texto.Text = "🎄 " .. prompt.ObjectText .. " #" .. e.numero
					.. "\n" .. d .. " studs - " .. estado
				table.insert(listaElfos, {
					d = d,
					texto = "Elfo #" .. e.numero .. ": " .. d .. " studs - " .. estado
						.. "\n  " .. prompt.ActionText .. " | " .. prompt.HoldDuration .. "s",
				})
			end
		end

		table.sort(distancias)
		table.sort(listaElfos, function(a, b) return a.d < b.d end)
		local linhas = {}
		for i = 1, math.min(#distancias, limite) do
			table.insert(linhas, "Presente " .. i .. ": " .. distancias[i] .. " studs")
		end
		for i = 1, math.min(#listaElfos, limite) do
			table.insert(linhas, listaElfos[i].texto)
		end
		contador:Set({
			Title = "Presentes: " .. #distancias .. " | Elfos: " .. #listaElfos,
			Content = "Presentes: " .. #distancias .. " | Elfos: " .. #listaElfos .. "\n" .. (#linhas > 0 and table.concat(linhas, "\n") or "Nenhum por enquanto")
				.. (workspace.StreamingEnabled and "\nStreaming ligado: ande pelo mapa" or ""),
		})
		task.wait(0.5)
	end
end)
end
