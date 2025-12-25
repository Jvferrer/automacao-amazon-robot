# Automação Amazon – Robot Framework

## Descrição
Projeto de automação de testes web utilizando **Robot Framework** com **SeleniumLibrary**.

Os testes automatizam alguns fluxos principais do site da **Amazon Brasil**, com foco em navegação e busca de produtos, utilizando uma escrita no estilo **BDD**, **Page Object** e **keywords reutilizáveis**.

---

## Cenários Automatizados
- Acessar a página de Eletrônicos
- Pesquisar produtos
- Acessar a página de Mais Vendidos
- Acessar a página de Ofertas do Dia
- Validar busca por produto inexistente

---

## Tecnologias Utilizadas
- Robot Framework
- SeleniumLibrary
- Python
- Google Chrome
- ChromeDriver

---

## Boas Práticas Aplicadas
- Escrita dos testes no formato **BDD (Dado / Quando / Então)**
- Uso de **Page Object** para separar regras de página
- **Keywords reutilizáveis** para facilitar manutenção
- Uso de **variáveis** para dados e configurações
- Organização de cenários por **tags**

---

## Como Executar o Projeto

### 1. Instalar as dependências
Com o Python instalado, execute:

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
