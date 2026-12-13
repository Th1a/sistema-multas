# Sistema de Controle de Processos de Multas

Sistema web para centralizar e agilizar o controle de processos de multas de trânsito (envio a órgãos autuadores, defesa prévia, recursos e arquivamento), substituindo controles manuais por um fluxo digital compartilhado.

- **Aplicação (Front-end):** https://gerenciador-de-multas.netlify.app | **Repositório:** https://github.com/Th1a/sistema-multas-front
- **API (Back-end):** https://sistema-multas-production.up.railway.app

## 🛠️ Stack e Arquitetura
- **Back-end:** Java 21, Spring Boot (Spring Web, Spring Data JPA), Hibernate e MySQL, estruturado em camadas (`Controller → Service → Repository → Banco de Dados`).
- **Front-end:** HTML5, CSS3 e JavaScript (Vanilla), com versão local de contingência para operação offline.
- **Infraestrutura:** Railway (API e MySQL), Netlify (Front-end) e Git/GitHub.

## 📋 Funcionalidades e Endpoints Principais
Permite cadastrar, listar, buscar, editar e excluir processos de multa, acompanhar status (`GET /status-processo`) e gerenciar caixas de arquivamento (`POST /caixas`, `DELETE /caixas/{nome}`) com vinculação automática baseada em faixas numéricas do identificador.

| Método | Rota | Descrição |
| :--- | :--- | :--- |
| `POST` / `GET` | `/multas` | Cria um novo processo ou lista todos os processos |
| `GET` / `PATCH` / `DELETE` | `/multas/{identificador}` | Consulta, atualiza ou exclui um processo específico |
| `PATCH` | `/multas/{identificador}/caixa/{nomeCaixa}` | Arquiva um processo em uma caixa |

## ⚙️ Como Rodar Localmente
Com **Java 21+**, **Maven** e **MySQL** instalados:

```bash
git clone [https://github.com/Th1a/sistema-multas.git](https://github.com/Th1a/sistema-multas.git)
cd sistema-multas
