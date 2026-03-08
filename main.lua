--CONFIGURACION INICIAL--
display.setDefault("background",  0.3, 0.35, 0.65)

--TITULO--
local titulo = display.newText({
    text="Calculadora IMC",
    x=display.contentCenterX,
    y=-20,
    font=native.systemFontBold,
    fontSize=28
})
titulo:setFillColor(1)

--CAMPOS DE ENTRADA--
local peso = native.newTextField(display.contentCenterX,50,220,40)
peso.placeholder="Peso (kg)"
peso.inputType="decimal"

local altura = native.newTextField(display.contentCenterX,100,220,40)
altura.placeholder="Altura (m)"
altura.inputType="decimal"

--RESULTADO--
local resultado = display.newText({
    text="IMC: --",
    x=display.contentCenterX,
    y=170,
    width = 300,
    font=native.systemFont,
    fontSize=20,
    align="center"
})
resultado:setFillColor(1)

-------------------------------------------------
--MEDIDOR
-------------------------------------------------

local centroX = display.contentCenterX
local centroY = 480
local radio = 120

local circulo = display.newCircle(centroX, centroY, radio)
circulo:setFillColor(0,0,0,0)
circulo.strokeWidth = 25
circulo:setStrokeColor(0.6,0.6,0.6)

-------------------------------------------------
--PORCENTAJE EN EL CENTRO
-------------------------------------------------

local porcentajeTexto = display.newText({
    text="0%",
    x=centroX,
    y=520,
    font=native.systemFontBold,
    fontSize=32
})
porcentajeTexto:setFillColor(0,0,0)

--AGUJA
local aguja = display.newLine(
    centroX,
    centroY,
    centroX,
    centroY-radio+20
)

aguja.strokeWidth = 6
aguja:setStrokeColor(0.3,0.3,0.3)
aguja.anchorY = 1
aguja.rotation = -90

local centro = display.newCircle(centroX,centroY,8)
centro:setFillColor(0.3,0.3,0.3)

----------------------------------------------
--FUNCION MOVER AGUJA
----------------------------------------------

local function moverAguja(imc)

    local porcentaje = math.min(imc/40,1)
    local angulo = -90 + (porcentaje*180)

    transition.to(aguja,{
        rotation = angulo,
        time = 800,
        transition = easing.outQuad
    })

    local porcentajeNumero = math.floor(porcentaje*100)
    porcentajeTexto.text = porcentajeNumero .. "%"

end

-------------------------------------------------
--FUNCION CALCULAR IMC
-------------------------------------------------

local function calcularIMC()

    local p = tonumber(peso.text)
    local h = tonumber(altura.text)

    if peso.text=="" or altura.text=="" then
        resultado.text="Completa todos los campos"
        return
    end

    if not p or not h then
        resultado.text="Usa solo numeros"
        return
    end

    if h<=0 then
        resultado.text="Altura invalida"
        return
    end

    local imc = p/(h*h)
    imc = math.floor(imc*10)/10

    local categoria=""
    local recomendacion=""

    if imc < 18.5 then
        categoria="Bajo peso"
        recomendacion="Mejora tu alimentacion y consulta a un especialista."
        circulo:setStrokeColor(0,0,1)

    elseif imc < 25 then
        categoria="Peso normal"
        recomendacion="Continua con habitos saludables."
        circulo:setStrokeColor(0,1,0)

    elseif imc < 30 then
        categoria="Sobrepeso"
        recomendacion="Realiza actividad fisica y mejora tu dieta."
        circulo:setStrokeColor(1,1,0)

    else
        categoria="Obesidad"
        recomendacion="Consulta a un medico y adopta habitos saludables."
        circulo:setStrokeColor(1,0,0)
    end

    resultado.text="IMC: "..imc.." ("..categoria..")\n"..recomendacion

    moverAguja(imc)

end

--Funcion para limpiar campos
local function limpiar()
    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"

    porcentajeTexto.text = "0%"

    transition.to(aguja,{
        rotation = -90,
        time = 500
    })

    circulo:setStrokeColor(0.6,0.6,0.6)
end


--BOTON CALCULAR

local btnCalcular = display.newText({
    text="Calcular IMC",
    x=display.contentCenterX,
    y=260,
    font=native.systemFontBold,
    fontSize=24
})

btnCalcular:setFillColor(0,1,0)

btnCalcular:addEventListener("tap", calcularIMC)


--Boton limpiar 
local btnLimpiar = display.newText({
    text = "Limpiar",
    x = display.contentCenterX,
    y = 300, 
    font = native.systemFontBold,
    fontSize = 22
})
btnLimpiar:setFillColor(1, 1, 0)
btnLimpiar:addEventListener("tap", limpiar)
