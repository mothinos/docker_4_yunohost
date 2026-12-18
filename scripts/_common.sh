#!/bin/bash

install_docker() {
    # Docker déjà installé à la main : on n'y touche pas
    if [ "${docker_by_app:-}" != "1" ] && docker compose version &> /dev/null; then
        ynh_app_setting_set --key=docker_by_app --value=0
        return
    fi

    ynh_apt_install_dependencies_from_extra_repository \
        --repo="deb https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
        --key="https://download.docker.com/linux/debian/gpg" \
        --package="docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin"

    ynh_app_setting_set --key=docker_by_app --value=1
    systemctl enable --now docker.service
}

add_dockge_config() {
    mkdir -p "$data_dir/data" "$data_dir/stacks"
    ynh_config_add --template="compose.yaml" --destination="$install_dir/compose.yaml"
    chmod 600 "$install_dir/compose.yaml"
    ynh_config_add_nginx
    ynh_config_add_systemd
}

register_service() {
    yunohost service add "$app" --description="Interface Docker Compose" \
        --test_status="docker inspect -f '{{.State.Running}}' $app | grep -q true"
    yunohost service add docker --description="Moteur de conteneurs Docker"
}
