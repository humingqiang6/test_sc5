#!/usr/bin/env python3
"""
Clase Puppet para gestionar usuarios del sistema.
Proporciona métodos para crear, modificar, eliminar y consultar usuarios.
"""

import subprocess
import pwd
import grp
import os


class Puppet:
    """Clase para gestionar usuarios del sistema."""

    def __init__(self):
        """Inicializa la instancia de Puppet."""
        pass

    def _run_command(self, command):
        """
        Ejecuta un comando en el sistema y devuelve el resultado.

        Args:
            command (list): Lista de argumentos del comando.

        Returns:
            tuple: (success, output) donde success es bool y output es str.
        """
        try:
            result = subprocess.run(
                command,
                capture_output=True,
                text=True,
                check=False
            )
            if result.returncode == 0:
                return True, result.stdout
            else:
                return False, result.stderr
        except Exception as e:
            return False, str(e)

    def create_user(self, username, password=None, home_dir=None, shell=None, groups=None):
        """
        Crea un nuevo usuario en el sistema.

        Args:
            username (str): Nombre del usuario.
            password (str, optional): Contraseña del usuario.
            home_dir (str, optional): Directorio home del usuario.
            shell (str, optional): Shell por defecto.
            groups (list, optional): Lista de grupos adicionales.

        Returns:
            bool: True si se creó correctamente, False en caso contrario.
        """
        command = ['useradd']

        if home_dir:
            command.extend(['-d', home_dir])

        if shell:
            command.extend(['-s', shell])

        if groups:
            command.extend(['-G', ','.join(groups)])

        command.append(username)

        success, output = self._run_command(command)

        if success and password:
            self.set_password(username, password)

        return success

    def delete_user(self, username, remove_home=False):
        """
        Elimina un usuario del sistema.

        Args:
            username (str): Nombre del usuario a eliminar.
            remove_home (bool): Si True, elimina también el directorio home.

        Returns:
            bool: True si se eliminó correctamente, False en caso contrario.
        """
        command = ['userdel']

        if remove_home:
            command.append('-r')

        command.append(username)

        success, output = self._run_command(command)
        return success

    def modify_user(self, username, new_username=None, home_dir=None, shell=None, groups=None):
        """
        Modifica las propiedades de un usuario existente.

        Args:
            username (str): Nombre del usuario a modificar.
            new_username (str, optional): Nuevo nombre de usuario.
            home_dir (str, optional): Nuevo directorio home.
            shell (str, optional): Nuevo shell.
            groups (list, optional): Nuevos grupos adicionales.

        Returns:
            bool: True si se modificó correctamente, False en caso contrario.
        """
        command = ['usermod']

        if new_username:
            command.extend(['-l', new_username])

        if home_dir:
            command.extend(['-d', home_dir])

        if shell:
            command.extend(['-s', shell])

        if groups:
            command.extend(['-G', ','.join(groups)])

        command.append(username)

        success, output = self._run_command(command)
        return success

    def set_password(self, username, password):
        """
        Establece o cambia la contraseña de un usuario.

        Args:
            username (str): Nombre del usuario.
            password (str): Nueva contraseña.

        Returns:
            bool: True si se estableció correctamente, False en caso contrario.
        """
        command = ['chpasswd']
        input_data = f"{username}:{password}"

        try:
            result = subprocess.run(
                command,
                input=input_data,
                capture_output=True,
                text=True,
                check=False
            )
            return result.returncode == 0
        except Exception as e:
            return False

    def get_user_info(self, username):
        """
        Obtiene información de un usuario.

        Args:
            username (str): Nombre del usuario.

        Returns:
            dict: Información del usuario o None si no existe.
        """
        try:
            user_entry = pwd.getpwnam(username)
            groups = [gr.gr_name for gr in grp.getgrall() if username in gr.gr_mem]

            return {
                'username': user_entry.pw_name,
                'uid': user_entry.pw_uid,
                'gid': user_entry.pw_gid,
                'home': user_entry.pw_dir,
                'shell': user_entry.pw_shell,
                'groups': groups
            }
        except KeyError:
            return None

    def user_exists(self, username):
        """
        Verifica si un usuario existe en el sistema.

        Args:
            username (str): Nombre del usuario.

        Returns:
            bool: True si el usuario existe, False en caso contrario.
        """
        return self.get_user_info(username) is not None

    def list_users(self):
        """
        Lista todos los usuarios del sistema.

        Returns:
            list: Lista de nombres de usuario.
        """
        return [user.pw_name for user in pwd.getpwall()]


if __name__ == "__main__":
    # Ejemplo de uso
    puppet = Puppet()

    print("Usuarios actuales:", puppet.list_users())

    # Verificar si existe un usuario
    test_user = "root"
    if puppet.user_exists(test_user):
        info = puppet.get_user_info(test_user)
        print(f"Información de {test_user}:", info)
