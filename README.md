# Bat Scripts - Agregar Opciones al Menú Contextual

## 📋 Propósito

Este proyecto contiene scripts batch para agregar opciones personalizadas al menú contextual de Windows (clic derecho). Permite abrir archivos y carpetas directamente con aplicaciones específicas como Visual Studio Code y Antigravity desde el explorador de archivos.

## 📁 Contenido del Proyecto

El proyecto incluye tres scripts batch:

### 1. **add_open_with_code.bat**

Agrega la opción "Open with VSCode" al menú contextual.

- **Archivos**: Permite abrir archivos individuales con Visual Studio Code
- **Carpetas**: Permite abrir carpetas completas en VSCode
- **Fondo de carpeta**: Permite abrir VSCode desde el espacio vacío de una carpeta

### 2. **add_open_with_antigravity.bat**

Agrega la opción "Open with Antigravity" al menú contextual.

- **Archivos**: Permite abrir archivos con Antigravity
- **Carpetas**: Permite abrir carpetas con Antigravity
- **Fondo de carpeta**: Permite abrir Antigravity desde cualquier carpeta
- Incluye soporte para iconos de aplicación

### 3. **remove_duplicate_open_with_code.bat**

Elimina la entrada personalizada de VSCode del registro.

- Remueve solo la entrada personalizada agregada por los scripts
- La opción oficial de VSCode en el registro permanece intacta

## 🚀 Instrucciones de Uso

### Requisitos Previos

- Windows 10 o superior
- Las aplicaciones instaladas:
  - **Visual Studio Code** (ruta por defecto: `C:\Users\[Usuario]\AppData\Local\Programs\Microsoft VS Code\Code.exe`)
  - **Antigravity** (ruta por defecto: `C:\Users\[Usuario]\AppData\Local\Programs\Antigravity\Antigravity.exe`)
- Permisos de administrador para ejecutar los scripts

### Pasos para Ejecutar

#### Agregar VSCode al menú contextual:

1. Descarga o clona este repositorio
2. Haz clic derecho en el archivo `add_open_with_code.bat`
3. Selecciona "Ejecutar como administrador"
4. Espera a que se complete el proceso (verás un mensaje de confirmación)
5. Presiona cualquier tecla para cerrar la ventana

#### Agregar Antigravity al menú contextual:

1. Haz clic derecho en el archivo `add_open_with_antigravity.bat`
2. Selecciona "Ejecutar como administrador"
3. Espera a que se complete el proceso
4. Presiona cualquier tecla para cerrar la ventana

#### Remover la opción personalizada de VSCode:

1. Haz clic derecho en el archivo `remove_duplicate_open_with_code.bat`
2. Selecciona "Ejecutar como administrador"
3. Presiona cualquier tecla para cerrar la ventana

### Después de la Instalación

Una vez ejecutados los scripts, podrás:

- ✅ Hacer clic derecho en cualquier archivo o carpeta
- ✅ Seleccionar "Open with VSCode" u "Open with Antigravity"
- ✅ La aplicación se abrirá con el archivo o carpeta seleccionado

## 💻 Cómo Funcionan

Los scripts modifican el registro de Windows (Registry) para agregar entradas en:

- `HKEY_CLASSES_ROOT\*\shell` - Para archivos
- `HKEY_CLASSES_ROOT\Directory\shell` - Para carpetas
- `HKEY_CLASSES_ROOT\Directory\Background\shell` - Para el fondo de carpeta

Cada entrada incluye:

- El texto que aparecerá en el menú
- El comando a ejecutar
- El icono de la aplicación (para Antigravity)

## ⚙️ Personalización

Si las aplicaciones están instaladas en rutas diferentes, puedes editar los scripts:

1. Abre el archivo `.bat` con un editor de texto (Notepad, VSCode, etc.)
2. Busca la línea que define la ruta:
   ```batch
   SET VSCODE_PATH="C:\ruta\a\Code.exe"
   SET ANTIGRAVITY_PATH="C:\ruta\a\Antigravity.exe"
   ```
3. Reemplaza la ruta con la ubicación correcta de tu instalación
4. Guarda el archivo
5. Ejecuta el script modificado como administrador

## ⚠️ Notas Importantes

- **Permisos**: Se requieren permisos de administrador para modificar el registro
- **Backup**: Se recomienda hacer una copia de seguridad del registro antes de ejecutar
- **Compatibilidad**: Funcionan en Windows 10 y versiones posteriores
- **Seguridad**: Los scripts solo modifican el registro; no instalan malware ni software no deseado

## 🔧 Solución de Problemas

**Las opciones no aparecen en el menú:**

- Verifica que ejecutaste el script como administrador
- Recarga el Explorador de Windows (Ctrl + Alt + Del > Explorador de tareas > Reiniciar explorador)
- Comprueba que las rutas de las aplicaciones son correctas

**Error: "Acceso denegado":**

- Ejecuta el script como administrador (clic derecho > Ejecutar como administrador)

**Las aplicaciones no se abren:**

- Verifica que las aplicaciones están instaladas en las rutas especificadas
- Edita el script y actualiza las rutas según sea necesario

## 📝 Ejemplos de Uso

### Ejemplo 1: Abrir carpeta en VSCode

```
1. Abre el Explorador de archivos
2. Navega a una carpeta (ej: C:\Proyectos\MiProyecto)
3. Haz clic derecho en el espacio vacío
4. Selecciona "Open with VSCode"
5. VSCode se abrirá con esa carpeta
```

### Ejemplo 2: Abrir archivo en VSCode

```
1. Haz clic derecho en un archivo (ej: documento.txt)
2. Selecciona "Open with VSCode"
3. El archivo se abrirá en VSCode
```

## 📜 Licencia

Estos scripts son de uso libre para fines personales y educativos.

## 🤝 Contribuciones

Si encuentras errores o tienes mejoras sugeridas, puedes:

- Reportar problemas
- Proponer mejoras
- Sugerir nuevas funcionalidades

---

**Última actualización**: Enero 2026
