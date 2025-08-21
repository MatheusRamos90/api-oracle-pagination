CREATE USER matheushrs IDENTIFIED BY 12345;

GRANT CONNECT, RESOURCE TO matheushrs;
GRANT CREATE SESSION TO matheushrs;
GRANT CREATE TABLE TO matheushrs;
GRANT CREATE SEQUENCE TO matheushrs;
GRANT CREATE VIEW TO matheushrs;
GRANT CREATE PROCEDURE TO matheushrs;
GRANT CREATE TRIGGER TO matheushrs;
GRANT UNLIMITED TABLESPACE TO matheushrs;

SELECT username, account_status FROM dba_users WHERE username = 'MATHEUSHRS';

CREATE TABLE products (
    id VARCHAR2(36) NOT NULL,
    name VARCHAR2(255) NOT NULL,
    code NUMBER(19) NOT NULL,
    description CLOB,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_products PRIMARY KEY (id)
);

CREATE UNIQUE INDEX uk_products_code ON products(code);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'Laptop Dell Inspiron 15', 1001, 'Laptop Dell Inspiron 15 polegadas com processador Intel i5, 8GB RAM, 256GB SSD', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440002', 'Mouse Logitech MX Master 3', 1002, 'Mouse sem fio ergonômico com sensor de alta precisão e 7 botões programáveis', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440003', 'Teclado Mecânico Corsair K70', 1003, 'Teclado mecânico com switches Cherry MX Red e iluminação RGB personalizável', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440004', 'Monitor LG 27" 4K', 1004, 'Monitor LG 27 polegadas com resolução 4K UHD e tecnologia IPS', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440005', 'Headset Sony WH-1000XM4', 1005, 'Fones de ouvido sem fio com cancelamento de ruído ativo e bateria de 30h', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440006', 'Webcam Logitech StreamCam', 1006, 'Webcam Full HD com autofoco e microfone integrado para streaming', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440007', 'SSD Samsung 970 EVO 1TB', 1007, 'SSD NVMe de 1TB com velocidade de leitura de até 3.500 MB/s', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440008', 'Memória RAM Corsair 16GB DDR4', 1008, 'Kit de memória RAM DDR4 3200MHz com 16GB de capacidade total', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440009', 'Placa de Vídeo RTX 3060', 1009, 'Placa de vídeo NVIDIA RTX 3060 com 12GB GDDR6 para jogos e edição', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440010', 'Processador AMD Ryzen 7 5800X', 1010, 'Processador AMD Ryzen 7 com 8 cores e 16 threads, 3.8GHz base', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440011', 'Placa-Mãe ASUS ROG B550', 1011, 'Placa-mãe AMD B550 com suporte a PCIe 4.0 e WiFi 6 integrado', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440012', 'Fonte Corsair RM750x', 1012, 'Fonte modular de 750W com certificação 80 Plus Gold e ventilador silencioso', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440013', 'Gabinete NZXT H510', 1013, 'Gabinete ATX com design minimalista e excelente ventilação', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440014', 'Cooler Noctua NH-D15', 1014, 'Cooler de CPU de alto desempenho com dois ventiladores de 140mm', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440015', 'Hub USB Anker 7-Portas', 1015, 'Hub USB 3.0 com 7 portas e alimentação externa para dispositivos de alta potência', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440016', 'Cabo HDMI 2.1 3m', 1016, 'Cabo HDMI 2.1 de 3 metros com suporte a 8K e 48Gbps', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440017', 'Mesa de Escritório Ergonômica', 1017, 'Mesa de escritório ajustável em altura com superfície de 140x70cm', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440018', 'Cadeira Gamer DXRacer', 1018, 'Cadeira gamer ergonômica com suporte lombar e ajustes múltiplos', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440019', 'Suporte para Monitor VESA', 1019, 'Suporte articulado para monitor com suporte VESA 75x75 e 100x100', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440020', 'Tapete para Mouse Gaming', 1020, 'Tapete para mouse com superfície de controle e bordas costuradas', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440021', 'Microfone Blue Yeti', 1021, 'Microfone USB condensador com múltiplos padrões de captação', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440022', 'Interface de Áudio Focusrite', 1022, 'Interface de áudio USB com 2 entradas XLR e conversores de alta qualidade', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440023', 'Mesa de Som Behringer X32', 1023, 'Mesa de som digital profissional com 32 canais e processamento avançado', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440024', 'Guitarra Fender Stratocaster', 1024, 'Guitarra elétrica Fender Stratocaster com 3 captadores single-coil', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440025', 'Amplificador Marshall DSL40CR', 1025, 'Amplificador de guitarra Marshall com 40W e múltiplos canais', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440026', 'Pedal de Distorção Boss DS-1', 1026, 'Pedal de distorção clássico com controles de distorção e tom', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440027', 'Cabo de Guitarra Planet Waves', 1027, 'Cabo de guitarra blindado de 3 metros com conectores de alta qualidade', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440028', 'Palhetas Dunlop Tortex', 1028, 'Pack de palhetas Tortex com diferentes espessuras para guitarra', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440029', 'Afinador Korg Pitchblack', 1029, 'Afinador cromático com display LED e bypass para guitarra e baixo', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440030', 'Capotraste Shubb C1', 1030, 'Capotraste de acionamento rápido para guitarra acústica e elétrica', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440031', 'Corda de Guitarra Elixir', 1031, 'Jogo de cordas Elixir com revestimento anti-oxidação para maior durabilidade', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440032', 'Estante para Guitarra Hercules', 1032, 'Estante para guitarra com sistema de segurança e base estável', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440033', 'Case para Guitarra Gator', 1033, 'Case rígido para guitarra com proteção contra impactos e umidade', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440034', 'Metrônomo Boss DB-90', 1034, 'Metrônomo digital com múltiplos sons e função de gravação', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440035', 'Apoio para Pé de Piano', 1035, 'Apoio ajustável para pedal de piano com superfície antiderrapante', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440036', 'Partituras Clássicas', 1036, 'Coleção de partituras de música clássica para piano e violino', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440037', 'Livro de Teoria Musical', 1037, 'Livro completo de teoria musical com exercícios práticos', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440038', 'CD de Exercícios', 1038, 'CD com exercícios de técnica para guitarra e piano', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440039', 'DVD de Aulas', 1039, 'DVD com aulas de música para iniciantes e intermediários', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440040', 'Software de Gravação Pro Tools', 1040, 'Software profissional de gravação e edição de áudio', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440041', 'Plugin de Efeitos Waves', 1041, 'Pacote de plugins de efeitos para DAW com compressores e equalizadores', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440042', 'Biblioteca de Samples', 1042, 'Biblioteca de samples de bateria e instrumentos para produção musical', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440043', 'Controlador MIDI Akai', 1043, 'Controlador MIDI com 49 teclas e pads sensíveis ao toque', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440044', 'Interface MIDI Focusrite', 1044, 'Interface MIDI USB com 2 entradas e 2 saídas para conexão de instrumentos', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440045', 'Cabo MIDI 5-Pin', 1045, 'Cabo MIDI de 5 pinos com blindagem para conexão de instrumentos', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440046', 'Adaptador USB para MIDI', 1046, 'Adaptador USB para conexão MIDI de instrumentos antigos', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440047', 'Suporte para Laptop', 1047, 'Suporte ergonômico para laptop com ventilação e ajuste de altura', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440048', 'Organizador de Cabos', 1048, 'Organizador de cabos com clips e abraçadeiras para manter a mesa organizada', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440049', 'Filtro de Linha APC', 1049, 'Filtro de linha com proteção contra surtos e estabilização de tensão', SYSTIMESTAMP, SYSTIMESTAMP);

INSERT INTO products (id, name, code, description, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440050', 'No-Break APC 1500VA', 1050, 'No-break com 1500VA de potência e 15 minutos de autonomia', SYSTIMESTAMP, SYSTIMESTAMP);