// Endereços dos microsserviços e do servidor de arquivos.
// Linux desktop / Chrome: localhost funciona.
// Emulador Android: troque "localhost" por "10.0.2.2".
// Celular físico: use o IP do PC na rede, ex.: "192.168.0.10".
class Api {
  static const String distros = 'http://10.0.2.2:3001';
  static const String testes = 'http://10.0.2.2:3002';
  static const String usuarios = 'http://10.0.2.2:3003';

  // Nginx: serve as imagens; no banco ficam só os nomes dos arquivos
  static const String arquivos = 'http://10.0.2.2:3004';
}
