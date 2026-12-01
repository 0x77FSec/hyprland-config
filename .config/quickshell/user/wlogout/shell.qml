import QtQuick
import Quickshell

ShellRoot {
    WLogout {
        buttons: [
            LogoutButton {
                command: "systemctl reboot"
                text: "Reboot"
                icon: "reboot"
            },

            LogoutButton {
                command: "systemctl poweroff"
                text: "Shutdown"
                icon: "shutdown"
            },

            LogoutButton {
                command: "systemctl suspend"
                text: "Suspend"
                icon: "suspend"
            },

            LogoutButton {
                command: "loginctl lock-session"
                text: "Lock"
                icon: "lock"
            },

            LogoutButton {
                command: "systemctl hibernate"
                text: "Hibernate"
                icon: "hibernate"
            },

            LogoutButton {
                command: "loginctl terminate-user $USER"
                text: "Logout"
                icon: "logout"
            }
        ]
    }
}