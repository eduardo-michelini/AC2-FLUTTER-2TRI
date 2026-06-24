import "package:flutter/material.dart";
import "custom_button.dart";
import "custom_components.dart";

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LocadoraCarros(),
    );
  }
}

class LocadoraCarros extends StatefulWidget {
  const LocadoraCarros({super.key});
  @override
  State<LocadoraCarros> createState() => _LocadoraCarrosState();
}

class _LocadoraCarrosState extends State<LocadoraCarros> {
  bool motorista = false;  
  bool seguro = false;    
  bool gps = false;  
  double valor = 1;
  String opcao = "Econômico";

  void alterarSlider(double novoValor) {
    setState(() {
      valor = novoValor;
    });
  }

  void alterarOpcao(String novaSelecao) {
    setState(() {
      opcao = novaSelecao;
    });
  }

  void finalizarReserva() {
    double valorVeiculo = 120;
    if (opcao == "SUV") {
      valorVeiculo = 180;
    } else if (opcao == "Luxo") {
      valorVeiculo = 300;
    }
    double valorDiario = valorVeiculo;
    if (seguro) valorDiario += 40;
    if (gps) valorDiario += 15;    
    double valorBruto = valorDiario * valor.toInt();
    if (motorista) valorBruto += 100;
    double desconto = 0;
    if (valor >= 15) {
      desconto = valorBruto * 0.10;
    } else if (valor >= 7) {
      desconto = valorBruto * 0.05;
    }

    double valorFinal = valorBruto - desconto;
    String categoria = "Cliente Bronze";
    if (valorFinal > 5000) {
      categoria = "Cliente Platinum";
    } else if (valorFinal >= 3001) {
      categoria = "Cliente Ouro";
    } else if (valorFinal >= 1001) {
      categoria = "Cliente Prata";
    }

    String statusSeguro;
    if (seguro == true) {
      statusSeguro= "Sim";
    } else {
      statusSeguro = "Não";
    }

    String statusGps;
    if (gps == true) {
      statusGps = "Sim";
    } else {
      statusGps = "Não";
    }

    String statusMotorista;
    if (motorista == true) {
      statusMotorista = "Sim";
    } else {
      statusMotorista = "Não";
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmar Reserva"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              respostagulosa("Veículo: $opcao"),
              respostagulosa("Dias: ${valor.toInt()}"),
              respostagulosa("Seguro: $statusSeguro"),
              respostagulosa("Gps: $statusGps"),
              respostagulosa("Motorista Adicional: $statusMotorista"),
              respostagulosa("Valor Bruto: $valorBruto reais"),
              respostagulosa("Desconto: $desconto reais"),
              respostagulosa("Valor Final: $valorFinal reais"),
              respostagulosa("Categoria: $categoria"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Reserva realizada com sucesso!"),
                  ),
                );
              },
              child: const Text("Confirmar Reserva"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double valorVeiculo = 120;
    if (opcao == 'SUV') {
      valorVeiculo = 180;
    } else if (opcao == 'Luxo') {
      valorVeiculo = 300;
    }
    double valorDiario = valorVeiculo;
    if (seguro) valorDiario += 40;
    if (gps) valorDiario += 15;    
    double valorBruto = valorDiario * valor.toInt();
    if (motorista) valorBruto += 100;
    double desconto = 0;
    if (valor >= 15) {
      desconto = valorBruto * 0.10;
    } else if (valor >= 7) {
      desconto = valorBruto * 0.05;
    }

    double valorFinal = valorBruto - desconto;
    String categoria = "Cliente Bronze";
    if (valorFinal > 5000) {
      categoria = "Cliente Platinum";
    } else if (valorFinal >= 3001) {
      categoria = "Cliente Ouro";
    } else if (valorFinal >= 1001) {
      categoria = "Cliente Prata";
    }
    
    String textoSeguroTela;
    if (seguro == true) {
      textoSeguroTela = "Sim";
    } else {
      textoSeguroTela = "Não";
    }

    String textoGpsTela;
    if (gps == true) {
      textoGpsTela = "Sim";
    } else {
      textoGpsTela = "Não";
    }

    String textoMotoristaTela;
    if (motorista == true) {
      textoMotoristaTela = "Sim";
    } else {
      textoMotoristaTela = "Não";
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Locadora de Carros',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Escolha o Veículo:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: "Econômico", label: Text("Econômico (120 reais)")),
                  ButtonSegment(value: "SUV", label: Text("SUV (180 reais)")),
                  ButtonSegment(value: "Luxo", label: Text("Luxo (300 reais)")),
                ],
                selected: {opcao},
                onSelectionChanged: (novaSelecao) {
                  alterarOpcao(novaSelecao.first);
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: seguro,
                    onChanged: (novoValor) {
                      setState(() {
                        seguro = novoValor ?? false;
                      });
                    },
                  ),
                  const Text("Seguro Completo (+ 40 reais por dia)"),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: gps,
                    onChanged: (novoValor) {
                      setState(() {
                        gps = novoValor ?? false;
                      });
                    },
                  ),
                  const Text("GPS (+ 15 reais por dia)"),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Switch(
                    value: motorista,
                    onChanged: (novoValor) {
                      setState(() {
                        motorista = novoValor;
                      });
                    },
                  ),
                  const Text("Motorista Adicional (+ 100 reais)"),
                ],
              ),
              const SizedBox(height: 20),
              Text("Quantidade de Dias: ${valor.toInt()}", style: const TextStyle(fontSize: 20)),
              Slider(
                min: 1,
                max: 30,
                value: valor,
                onChanged: (novoValor) {
                  alterarSlider(novoValor);
                },
              ),
              const SizedBox(height: 25),
              const Text("Resumo da Locação", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              respostagulosa("Veículo escolhido: $opcao"),
              respostagulosa("Quantidade de dias: ${valor.toInt()}"),
              respostagulosa("Seguro: $textoSeguroTela"),
              respostagulosa("Gps: $textoGpsTela"),
              respostagulosa("Motorista adicional: $textoMotoristaTela"),
              respostagulosa("Valor bruto: $valorBruto reais"),
              respostagulosa("Desconto: $desconto reais"),
              respostagulosa("Valor final:  $valorFinal reais"),
              respostagulosa("Categoria: $categoria"),
              const SizedBox(height: 25),
              botaozao("Finalizar Reserva", finalizarReserva),
            ],
          ),
        ),
      ),
    );
  }
}