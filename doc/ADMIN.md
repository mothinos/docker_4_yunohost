## Premier accès
Ouvrez le domaine, puis créez **immédiatement** le compte Dockge.

## Règles pour vos piles
- Publiez les ports en local uniquement : `"127.0.0.1:8080:80"`. Sinon Docker expose le port en contournant le pare-feu YunoHost.
- Ajoutez `restart: unless-stopped`.
- Pour les données, utilisez des dossiers relatifs (`./data:/data`) : ils sont sauvegardés. Les volumes nommés ne le sont pas.
- Arrêtez les bases de données avant une sauvegarde, sinon la copie peut être incohérente.
- Pour exposer une appli, utilisez l'application YunoHost « Redirect » (reverse proxy).

## Pare-feu
Chaque rechargement du pare-feu redémarre Docker : les conteneurs sont coupés quelques secondes.

## Mises à jour
Le dépôt Docker est retiré après l'installation : Docker n'est mis à jour que lors d'une mise à niveau de cette application
(`sudo yunohost app upgrade dockge -u URL_DU_DEPOT -F`). Cela ne vaut pas si vous aviez installé Docker vous-même.
