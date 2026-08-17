### Sobre:
#### Customizações de organização e manutenção que faço no meu computador de desenvolvimento com Windows 11.
###### *Utilizo uma partição de desenvolvimento ReFS em (D:/) para melhor performance.

---
<details Open>
<summary><h4> ⚙️ Modificações do sistema:</h4></summary>
  
* Git: inicialização na partição (D:/) - colar [arquivo](arquivos-configuracao/.bashrc.save) na pasta do usuário;
* Git: atalho 'c' para limpar histórico do terminal - colar [arquivo](arquivos-configuracao/.bashrc) na pasta do usuário;
* PowerShell: atalho Ctrl + Shift + K para limpar histórico do terminal - colar [JSON](arquivos-configuracao/settings.json) nas configurações do PowerShell;
</details>

<details Open>
<summary><h4> 🤖 Automações BAT:</h4></summary>

* [Atualização geral do sistema](automacoes-bat/Executar%20Atualização%20Geral%20do%20Sistema.bat): tarefa disparada semanalmente pelo Agendador de Tarefas ou por hotkeys (Ctrl + Shift + Up);
* [Executar limpeza de arquivos](automacoes-bat/Executar%20Limpeza%20de%20Arquivos.bat): tarefa disparada na inicialização do sistema pelo Agendador de Tarefas ou por hotkeys (Ctrl + Shift + Down);
</details>
