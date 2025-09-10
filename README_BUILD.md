# Guia de Compilação - HashVerify

## Compilação para Windows

### Pré-requisitos
- Python 3.8 ou superior instalado
- Windows 7 ou superior

### Compilação Automática (Recomendado)

1. **Execute o script de build:**
   ```cmd
   build_windows.bat
   ```

2. **O script irá:**
   - Criar ambiente virtual automaticamente
   - Instalar todas as dependências
   - Compilar o executável usando PyInstaller
   - Colocar o resultado em `dist/HashVerify.exe`

### Compilação Manual

1. **Criar ambiente virtual:**
   ```cmd
   python -m venv venv
   venv\Scripts\activate
   ```

2. **Instalar dependências:**
   ```cmd
   pip install -r requirements.txt
   ```

3. **Compilar com PyInstaller:**
   ```cmd
   pyinstaller --onefile --windowed --name="HashVerify" verifica_hash.py
   ```

### Configuração Avançada

Para configurações mais específicas, use o arquivo spec:

```cmd
python build_spec.py
pyinstaller HashVerify.spec
```

## Melhorias Implementadas

### ✅ Sistema de Temas Escuro/Claro com Estilo LexKing (NOVO!)

1. **Menu de configurações:**
   - Menu superior com opções de tema
   - Alternância instantânea entre claro/escuro
   - Configuração salva automaticamente

2. **Cores otimizadas (Estilo LexKing):**
   - Tema claro: Interface tradicional e limpa
   - Tema escuro: Fundo preto (#1a1a1a) com acentos laranja (#ff8800)
   - Design focado em reduzir fadiga ocular
   - Aplicação em todos os componentes (listbox, treeview, botões, etc.)

### ✅ Cache Inteligente de Hashes (NOVO!)

1. **Performance aprimorada:**
   - Cache baseado em arquivo + tamanho + data modificação
   - Evita recálculos desnecessários de hashes
   - Salva automaticamente a cada 10 arquivos processados

2. **Gerenciamento de cache:**
   - Menu para limpar cache manualmente
   - Informações de cache no diálogo "Sobre"
   - Armazenamento local em `~/.hashverify/hash_cache.json`

### ✅ Nova Interface de Seleção de Arquivos

1. **Dois modos de operação:**
   - **Pasta completa**: Escaneia toda uma pasta (modo original)
   - **Arquivos específicos**: Seleciona arquivos individuais

2. **Funcionalidades do modo "Arquivos específicos":**
   - Botão "Adicionar Arquivos" com filtros por tipo
   - Lista visual dos arquivos selecionados
   - Contador de arquivos
   - Remoção individual via menu de contexto
   - Botão "Limpar Lista"

3. **Filtros inteligentes:**
   - Executáveis (*.exe)
   - Bibliotecas (*.dll)
   - Scripts (*.bat, *.cmd, *.ps1, *.vbs)
   - Python (*.py)
   - Java (*.jar)
   - Todos os arquivos

### ✅ Interface Melhorada

- Radio buttons para alternar entre modos
- Lista compacta mostrando nome + diretório  
- Menu de contexto para remoção de itens
- Contador visual de arquivos selecionados
- Validação automática de arquivos existentes
- **Menu superior completo** com Arquivo, Configurações e Ajuda
- **Diálogo "Sobre"** com informações de versão e estatísticas
- **Easter Egg nerd** - clique 7 vezes no "Sobre" para descobrir! 🐧

### ✅ Créditos e Identidade Visual

- **Desenvolvido por LexKing** com créditos visíveis no título e diálogos
- Tema escuro personalizado com identidade visual única
- Mensagens e easter eggs com personalidade própria

## Estrutura de Arquivos

```
hash-verify/
├── verifica_hash.py          # Aplicação principal (v2.0 - LexKing Edition)
├── requirements.txt          # Dependências Python
├── build_windows.bat         # Script de build automático para Windows
├── build_spec.py            # Gerador de configurações avançadas PyInstaller
├── README_BUILD.md          # Este arquivo
├── CLAUDE.md               # Documentação para Claude Code
├── HashVerify.spec          # Arquivo de configuração PyInstaller (gerado)
├── build/                  # Arquivos temporários de build
└── dist/                   # Executáveis finais
    ├── HashVerify.exe      # Windows (usando build_windows.bat)
    └── HashVerify          # Linux (usando pyinstaller diretamente)

Configurações do usuário (criadas automaticamente):
~/.hashverify/
├── config.json             # API key, tema, configurações
└── hash_cache.json         # Cache de hashes calculados
```

## Dicas de Uso

1. **Para desenvolvedores:** Use `python verifica_hash.py` para testar
2. **Para usuários finais:** Use `HashVerify.exe` (Windows) ou `HashVerify` (Linux)
3. **Distribuição:** Apenas o executável final é necessário
4. **Performance:** O cache de hashes acelera significativamente verificações repetidas
5. **Tema LexKing:** O tema escuro com laranja é ideal para uso prolongado
6. **Cache management:** Limpe periodicamente via menu para liberar espaço
7. **Easter Egg:** Clique 7 vezes no menu "Sobre" para descobrir surpresas! 🎯
8. **Identidade:** Aplicação desenvolvida por LexKing com estilo único

## Solucionando Problemas

### Compilação no Windows
**Para Windows nativo:**
```cmd
build_windows.bat
```

**Para WSL2/Linux (como demonstrado):**
```bash
pip install -r requirements.txt
pyinstaller --onefile --windowed --name="HashVerify" verifica_hash.py
```
*Nota: No WSL2, o executável gerado é para Linux, não Windows.*

### Erro: "tkinter não encontrado"
- **Windows:** Reinstale Python com "tcl/tk and IDLE" marcado
- **Linux:** `sudo apt-get install python3-tk`
- Ou instale via pip: `pip install tk`

### Executável muito grande
- Use `--exclude-module` no PyInstaller para remover módulos desnecessários
- Exemplo: `pyinstaller --exclude-module matplotlib verifica_hash.py`

### Antivírus detectando como falso positivo
- Adicione exceção para a pasta `dist/`
- Assine digitalmente o executável (opcional)

### Teste do Easter Egg
- Execute o programa e clique 7 vezes em "Ajuda > Sobre"
- O contador persiste durante toda a sessão

## Sugestões de Melhorias Futuras

### 🎯 Interface e Usabilidade

1. **Tema escuro/claro**
   - Alternar entre temas via menu
   - Salvar preferência do usuário

2. **Arrastar e soltar melhorado**
   - Indicador visual mais claro
   - Suporte para pastas (expandir automaticamente)
   - Preview dos arquivos antes de adicionar

3. **Filtros avançados**
   - Filtrar por tamanho de arquivo
   - Excluir arquivos do sistema
   - Filtrar por data de modificação

### ⚡ Performance e Funcionalidade

4. **Processamento em lote otimizado**
   - Processamento paralelo de hashes
   - Cache de hashes local (evitar recálculo)
   - Pausar/retomar verificação

5. **Relatórios avançados**
   - Relatório HTML com gráficos
   - Comparação entre scans
   - Histórico de verificações

6. **Integração com outros serviços**
   - Hybrid Analysis
   - Metadefender
   - Suporte a múltiplas APIs simultaneamente

### 🔧 Melhorias Técnicas

7. **Configurações avançadas**
   - Configurar extensões personalizadas
   - Limites de tamanho de arquivo
   - Timeout configurável para API

8. **Segurança aprimorada**
   - Verificação de integridade da API key
   - Criptografia local da configuração
   - Log de atividades

9. **Automação**
   - Linha de comando (CLI)
   - Agendamento de scans
   - Integração com antivírus

### 📱 Novas Funcionalidades

10. **Análise comportamental**
    - Detecção de padrões suspeitos
    - Análise de entropia de arquivos
    - Detecção de packers/ofuscação

11. **Base de conhecimento local**
    - Cache de resultados conhecidos
    - Whitelist/blacklist personalizada
    - Compartilhamento de assinaturas

12. **Integração com sistema**
    - Menu de contexto do Windows Explorer
    - Monitoramento em tempo real
    - Notificações do sistema

### 🚀 Implementação Prioritária

**Alta prioridade:** ✅ **CONCLUÍDO**
- ~~Tema escuro (#1)~~ **IMPLEMENTADO - LexKing Style com laranja**
- ~~Cache de hashes (#4)~~ **IMPLEMENTADO - Cache inteligente** 
- ~~Configurações avançadas (#7)~~ **IMPLEMENTADO - Menu completo**
- ~~Easter eggs nerds (#bonus)~~ **IMPLEMENTADO - 7 cliques no Sobre**
- ~~Créditos do desenvolvedor (#bonus)~~ **IMPLEMENTADO - By LexKing**

**Média prioridade:**
- Filtros avançados (#3)
- Relatório HTML (#5)
- CLI (#9)

**Baixa prioridade:**
- Integração com Explorer (#12)
- Análise comportamental (#10)

### 🎉 Versão 2.0 - LexKing Edition

Esta versão inclui todas as melhorias solicitadas:
- ✅ Seleção aprimorada de arquivos
- ✅ Sistema de compilação para Windows
- ✅ Tema escuro personalizado com identidade visual
- ✅ Cache inteligente para performance
- ✅ Easter eggs e personalidade única
- ✅ Créditos apropriados ao desenvolvedor