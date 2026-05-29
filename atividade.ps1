$op=0
while($op -ne 6){
    cls
    Write-Host " =================== ATIVIDADE 2 DE SI ====================="
    Write-Host " 1 - SEQUENCIA DE FIBONACCI"
    Write-Host " 2 - NUMEROS ORDEM DECRESCENTE OU CRESCENTE"
    Write-Host " 3 - GERAR TABUADA COM NUMERO ALEATORIO"
    Write-Host " 4 - ACERTE O CALCULO"
    Write-Host " 5 - PEDRA, PAPEL OU TESOURA"
    Write-Host " 6 - JOGO DE ADIVINHACAO"
    Write-Host " E - Fechar"
    Write-Host " ======================================================"
    $op = Read-Host "Digite sua opcao "

    switch($op){
        1{
            Write-Host " ============ Sequencia de Fibonacci ============== " -ForegroundColor Yellow
            [int]$qtde = Read-Host "Digite a quantidade"

            $ant = 0
            $pos = 1

            if ($qtde -ge 1) { Write-Host "$ant" }
            if ($qtde -ge 2) { Write-Host "$pos" }

            for ($cont = 2; $cont -lt $qtde; $cont++) {
                
                $result = $ant + $pos
                Write-Host "$prox"
                
                $ant = $pos
                $pos = $result
            }

            Read-Host "Pressione ENTER para voltar ao menu"
        }
        2{
            Write-Host "====== ORDEM DECRESCENTE OU CRESCENTE ========" -ForegroundColor Yellow
            [int] $ini=Read-Host "Escreva o numero incial"
            [int] $fim=Read-Host "Escreva o numero fimal"
            [int] $inc=Read-Host "Escreva o numero incremento"
            if ($ini -gt $fim -and $ini -gt $inc){
                $ini = $primeiro
                if($fim -gt $inc){
                    $fim = $segundo
                    $inc = $ultimo
                }else{
                    $fim=$ultimo
                    $inc=$segundo
                }
            }elseif ($fim -gt $ini -and $fim -gt $inc){
                $fim = $primeiro
                if ($ini -gt $inc){
                    $ini = $segundo
                    $inc = $ultimo
                }else{
                    $ini=$ultimo
                    $inc=$segundo
                    }
            }elseif($inc -gt $ini -and $inc -gt $fim){
                $inc =$primeiro
                if($ini -gt $fim){
                    $ini = $segundo
                    $fim = $ultimo
                }else{
                    $ini=$ultimo
                    $fim=$segundo
                    }
            } 
            Write-Host "Ordem Crescente: 1 $primeiro - 2 $segundo - 3 $ultimo "
            Write-Host "Ordem Decrescente: 1 $ultimo - 2 $segundo - 3 $primeiro "
            Read-Host "Pressione Enter para voltar ao menu principal"
        }
        3{  $resp = "s"
            While($resp -eq "s"){
                $num = Get-Random -Minimum 1 -Maximum 20
                Write-Host "============ Tabuada do $num ============" -ForegroundColor Cyan
                Write-Host "Inicio em 1 desde ao 10" -ForegroundColor Yellow
                for ($mult=1;$mult -le 10;$mult++){
                    $resul = $num * $mult
                    Write-Host "$num x $mult = $resul"
                }
                Write-Host "=========================================" -ForegroundColor Cyan
                $resp = Read-Host "Deseja executar novamente? [s\n] "
                cls
            }
        }
        4{
            Write-Host " ============ ADIVINHE O CALCULO ==============" -ForegroundColor Yellow
            $acertos = 0
            $resp = "s"
            while ($resp -eq "s"){
                $chute = 0
                $result = 0
                while($chute -eq $result){
                    $ant = Get-Random -Minimum 2 -Maximum 100
                    $pos = Get-Random -Minimum 2 -Maximum 100
                    $oper = "*","+","-"
                    $calc = $oper|Get-Random
                    if ($calc -eq "+"){
                        $result = $ant + $pos
                        }elseif ($calc -eq "-") {
                            $result = $ant - $pos
                        }else{
                            $result = $ant * $pos
                        }
                    
                    Write-Host "Calculo sorteado: $ant $calc $pos " -ForegroundColor Yellow
                    [int]$chute = Read-Host "Qual seu palpite?"
                    $acertos +=1
                    cls
                    
                }
                Write-Host " ERROU " -ForegroundColor Red
                Write-Host "O resultado era: $result"
                Write-Host "Quantidade de acertos: $acertos"
                $resp = Read-Host "Deseja reiniciar o jogo?[s/n]"
            
            }
        }
    
        5{
            $resp = "s"
            while ($resp -eq "s") {
                cls
                Write-Host "============ PEDRA, PAPEL OU TESOURA ============" -ForegroundColor Yellow
                $jogador = Read-Host "Escolha: Pedra, Papel ou Tesoura"
                if ($jogador -ne "Pedra" -and $jogador -ne "Papel" -and $jogador -ne "Tesoura") {
                    Read-Host "Pressione Enter para tentar novamente"
                } else {
                    $escolha = "Pedra", "Papel", "Tesoura"
                    $robo = $escolha | Get-Random
                    Write-Host "A Maquina escolheu: $robo"
                    if ($jogador -eq $robo) {
                        Write-Host "Empatou!" -ForegroundColor DarkGray
                    } elseif (
                        ($jogador -eq "Pedra" -and $robo -eq "Tesoura") -or
                        ($jogador -eq "Tesoura" -and $robo -eq "Papel") -or
                        ($jogador -eq "Papel" -and $robo -eq "Pedra")
                    ) {
                        Write-Host "Voce Venceu!" -ForegroundColor Green
                    } else {
                        Write-Host "Voce Perdeu!" -ForegroundColor Red
                    }
                    $resp = Read-Host "Deseja continuar jogando? [s/n]"
                }
            }
            Read-Host "Pressione Enter para voltar ao menu principal"
        }
        6{
            Write-Host "============ ADIVINHE O NUMERO ==============" -ForegroundColor Yellow
            $num = Get-Random -Minimum 50 -Maximum 100
            $chances = 0
            $resp="s"
             while ($resp -eq "s") {
                $chances +=6
                while($chances -gt 0 ){
                    $chances -= 1
                    $chute = Read-Host "Qual numero voce acha que foi sorteado? "
                    cls
                    if($chute -lt $num){
                        Write-Host " --- Numero errado!! ---" -ForegroundColor Red
                        Write-Host "Porem o numero foi menor que $chute"
                        Write-Host " Chances restantes $chances"

                    }elseif($chute -gt $num){
                        Write-Host " --- Numero errado!! ---" -ForegroundColor Red
                        Write-Host " Chances restantes $chances" 
                        Write-Host "Porem o numero foi maior que $chute"
                        
                        }elseif($chute -eq $num){
                            $chances -= 6
                            Write-Host " --- Parabéns!! ---"
                            Write-Host "Voce conseguiu acertar o numero sorteado: $num"
                            Start-Sleep -Seconds 1

                        }
                    if ($chances -eq 0 -and $chute -ne $num){
                        Write-Host " --- Que pena ---" -ForegroundColor Red
                        Write-Host "Infelizemente acabou suas chances.."
                        Write-Host "O numero era: $num"
                        $chances -= 6
                        Start-Sleep -Seconds 1
                    }
            }
                $resp = Read-Host "Deseja continuar jogando? [s/n]"

            }

        }
    }
}
