[English](../../../guides/first-project.md) | **Español**

# Tu primer proyecto, paso a paso

En esta guía construyes algo pequeño y real: una función que oculta los correos y los teléfonos de un texto antes de enviarlo a un servicio externo. Recorres el método completo una vez, desde la idea hasta un cambio aprobado y fusionado.

La primera vez, síguela tal cual. Después repítela con tu propia idea.

## Antes de empezar

**Necesitas:**

| Qué | Para qué |
|---|---|
| Un asistente de IA, como Claude, ChatGPT o Gemini | Es tu Arquitecto IA: pregunta, escribe y revisa |
| Un agente de código, como Claude Code, Codex u OpenHands | Escribe el código |
| [Git](https://git-scm.com), la [CLI de GitHub](https://cli.github.com) (`gh`) y Python 3.11 o posterior | Para ejecutar el ejemplo |
| Tu cuenta de GitHub | Con ella apruebas cada cambio |
| Una segunda cuenta de GitHub, para el agente | GitHub no permite que alguien apruebe su propio pull request. Sus términos permiten una cuenta de máquina usada solo para tareas automáticas |

Los comandos son para macOS o Linux. En Windows, usa WSL. Si nunca usaste Git en este computador, dile antes quién eres:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@example.com"
```

> **¿Público o privado?** Con GitHub Free, las ramas protegidas solo funcionan en repositorios públicos. Para uno privado necesitas un plan de pago. Este ejemplo usa datos sintéticos, así que un repositorio público sirve.

**Cinco palabras que verás todo el tiempo:**

- **Repositorio:** la carpeta con el código y su historia.
- **Issue:** un encargo escrito en GitHub.
- **Pull request (PR):** un cambio propuesto, que espera aprobación.
- **CI:** las comprobaciones automáticas que corren en cada PR.
- **Merge (fusionar):** aceptar el cambio en la versión principal, `main`.

**Quién hace qué:** tú eres el Líder humano. Decides y apruebas; no escribes código.

## Paso 1. Prepara tus carpetas

Descarga AT-ASF y crea al lado una carpeta de diseño:

```bash
git clone https://github.com/athanortech/agentic-software-factory.git
mkdir -p masking-filter-design/04_Specification
cp agentic-software-factory/docs/es/templates/02-decisions.md masking-filter-design/DECISIONS.md
```

Abre `DECISIONS.md` y reemplaza `<Proyecto>` por "Filtro de datos personales". Ahí va todo lo que decidas. **Lo que no está escrito ahí no está decidido.**

**Listo cuando:** tienes `masking-filter-design/DECISIONS.md` con las reglas de trabajo.

## Paso 2. Escribe la visión

Abre tu asistente de IA, adjunta `DECISIONS.md`, la plantilla de la etapa (enlazada sobre cada texto) y los documentos que ya aprobaste, y pega el [texto de la visión](design-prompts.md#etapa-1-visión). Responde sus preguntas. En este ejemplo puedes decir:

> Nuestro equipo de soporte pega mensajes de clientes en un servicio externo de IA. Quiero ocultar los correos y teléfonos antes de que eso pase. Es para uso interno.

Guarda el resultado como `01_Vision.md`. Léelo como si lo hubiera escrito otra persona: ¿dice algo que tú no dijiste? Sácalo.

**Listo cuando:** estás de acuerdo con cada frase y escribiste "Visión aprobada" con la fecha en `DECISIONS.md`.

## Paso 3. De la visión al plan

Recorre en orden las demás etapas de diseño. Cada una tiene un texto para pegar y una comprobación. En un proyecto pequeño como este, cada documento ocupa media página.

| Etapa | Texto | Cómo se ve en este ejemplo | Qué compruebas tú |
|---|---|---|---|
| 2. Requisitos | [Usarlo](design-prompts.md#etapa-2-requisitos) | "Como agente de soporte, quiero ocultar correos y teléfonos, para no compartir datos personales" | Aparece cada persona que lo usa |
| 3. Validación | [Usarlo](design-prompts.md#etapa-3-validación) | Un mensaje ficticio con dos correos, un teléfono, una fecha y un número de pedido | El caso muestra algo que no habías pensado: una fecha **no** se debe ocultar |
| 4. Especificación | [Usarlo](design-prompts.md#etapa-4-especificación-funcional) | Las reglas R-010, R-011 y R-012 | Cada regla se puede responder con sí o no |
| 5. Arquitectura | [Usarlo](design-prompts.md#etapa-5-arquitectura-técnica) | Un módulo de Python, sin paquetes externos | Entiendes el porqué, aunque no programes |
| 6. Plan | [Usarlo](design-prompts.md#etapa-6-plan-de-construcción) | Un solo paquete de trabajo: WP-01 | Cada paquete cabe en uno o dos días |

Puedes comparar tu resultado con el terminado: [`WP-01-spec.md`](../examples/sample-work-package/WP-01-spec.md).

**Listo cuando:** la parte de diseño de [Listo para construir](../checklists/ready-to-build.md) está completa.

> **Sigue con los archivos del ejemplo.** Para que los comandos que vienen funcionen tal como están, usa el `WP-01-spec.md`, la prueba y el issue del ejemplo en vez de los tuyos. En tu próximo proyecto usarás los tuyos.

## Paso 4. Crea el repositorio

Trabaja con tu propia cuenta y mantén esta terminal abierta hasta terminar el paso 6. Reemplaza `your-user` por tu usuario de GitHub. Cuando pregunte, elige GitHub.com y HTTPS:

```bash
export OWNER=your-user
export ASF="$PWD/agentic-software-factory"
gh auth login
gh repo create "$OWNER/masking-filter" --public --clone
cd masking-filter
git branch -M main
```

Copia las piezas de la puerta de calidad y los documentos que necesitará el agente:

```bash
mkdir -p .github/workflows tests/acceptance tests/unit docs/plan scripts
cp "$ASF/examples/quality-gate/ci-python.yml" .github/workflows/ci.yml
sed "s/@human-lead/@$OWNER/" "$ASF/examples/sample-work-package/CODEOWNERS" > .github/CODEOWNERS
cp "$ASF/scripts/check-repo.sh" scripts/
cp "$ASF/docs/es/examples/sample-work-package/WP-01-spec.md" docs/plan/WP-01.md
cp ../masking-filter-design/DECISIONS.md docs/
cp -R ../masking-filter-design/04_Specification docs/specification
sed -n '/^```markdown$/,/^```$/p' "$ASF/docs/es/templates/07-agents-md-template.md" | sed '1d;$d' > AGENTS.md
echo '@AGENTS.md' > CLAUDE.md
printf '# Filtro de datos personales\n\nOculta los correos y teléfonos de un texto.\n\n## Probar\n\n`python3 -m pytest -q`\n' > README.md
printf '# Changelog\n\n## [Sin publicar]\n' > CHANGELOG.md
printf '.venv/\n__pycache__/\n.pytest_cache/\n.ruff_cache/\n.env\n' > .gitignore
touch tests/acceptance/.gitkeep docs/specification/.gitkeep
```

Abre `AGENTS.md` y completa lo que está entre `<` y `>`: el nombre del proyecto, las reglas críticas (R-010 a R-012, que están en `docs/plan/WP-01.md`) y el comando de pruebas, `python3 -m pytest -q`.

Agrega una primera prueba, para que la CI tenga algo verdadero que comprobar desde el comienzo:

```bash
cat > tests/unit/test_repository.py <<'EOF'
from pathlib import Path


def test_the_repository_has_its_basic_documents():
    for name in ("AGENTS.md", "README.md", "CHANGELOG.md", "docs/DECISIONS.md"):
        assert Path(name).read_text(encoding="utf-8").strip(), f"{name} is empty"
EOF
git add -A
git commit -m "chore: set up the repository and the Quality Gate"
git push -u origin main
gh run watch --exit-status
```

Si `gh run watch` no encuentra ejecuciones, espera unos segundos y repítelo. Si ya terminó, mira el resultado con `gh run list`.

**Listo cuando:** todas las comprobaciones están en verde.

## Paso 5. Cierra la puerta: protege `main`

Hasta ahora, cualquiera con acceso podía cambiar `main`. Desde aquí, cada cambio necesita un PR, todas las comprobaciones en verde y tu aprobación:

```bash
gh api -X PUT "repos/$OWNER/masking-filter/branches/main/protection" \
  --input "$ASF/examples/quality-gate/branch-protection.json" --silent
gh label create agent-ready --description "Assignment ready for the agent"
gh label create agent-review --description "Requests an automatic review"
gh label create agent-failed --description "The run finished without a PR"
```

Invita a la cuenta del agente con permiso para escribir, pero no para administrar:

```bash
export BOT=your-agent-account
gh api -X PUT "repos/$OWNER/masking-filter/collaborators/$BOT" -f permission=push --silent
```

Acepta la invitación desde la cuenta del agente, en `https://github.com/your-user/masking-filter/invitations`. Después comprueba todo:

```bash
bash scripts/check-repo.sh --repo "$OWNER/masking-filter" --bot-user "$BOT"
```

**Listo cuando:** dice `Missing: 0` y no muestra ningún `NOTICE`.

## Paso 6. Dale al agente su propia identidad

El agente debe trabajar con su cuenta, no con la tuya. Esto le guarda una sesión de GitHub aparte:

```bash
export GH_CONFIG_DIR="$HOME/.config/gh-agent"
gh auth login          # GitHub.com y HTTPS; abre el enlace en una ventana privada, como el agente
gh auth status         # debe mostrar la cuenta del agente
unset GH_CONFIG_DIR    # vuelves a tu propia sesión
```

Ahora crea una copia aparte del repositorio para el agente, y haz que Git use esa sesión ahí:

```bash
cd ..
git clone "https://github.com/$OWNER/masking-filter.git" masking-filter-agent
cd masking-filter-agent
git config credential.helper ""
git config --add credential.helper '!GH_CONFIG_DIR="$HOME/.config/gh-agent" gh auth git-credential'
git config user.name "$BOT"
git config user.email "$BOT@users.noreply.github.com"
cd ../masking-filter
```

**Listo cuando:** tienes dos carpetas: `masking-filter` es tuya y `masking-filter-agent` es del agente.

> Esto separa quién firma el trabajo. No es un candado: un agente que corre en tu computador igual podría llegar a tu propia sesión. No le permitas cambiar `GH_CONFIG_DIR`, aprobar ni fusionar. Para aislarlo más, ejecútalo en un contenedor o con otro usuario del sistema.

## Paso 7. Comprueba la prueba y deja el encargo

La prueba de aceptación existe antes que el código. Primero confirma que **hoy falla**. Si pasara sin ningún código, no estaría probando nada:

```bash
python3 -m venv .venv && . .venv/bin/activate && pip install pytest
cp "$ASF/examples/sample-work-package/tests/acceptance/test_wp_01.py" tests/acceptance/
python -m pytest -q tests/acceptance      # debe fallar: no existe el módulo "masking"
rm tests/acceptance/test_wp_01.py         # el agente la creará a partir del issue
```

Crea el issue con el encargo. Los próximos saldrán de la [plantilla de issue](../factory/issue-template.md):

```bash
sed -n '/^```$/,/^```$/p' "$ASF/docs/es/examples/sample-work-package/issue.md" | sed '1d;$d' > /tmp/issue_wp_01.md
gh issue create --label agent-ready --title "WP-01: Mask personal data" --body-file /tmp/issue_wp_01.md
```

**Listo cuando:** el issue está en GitHub y contiene la prueba completa.

## Paso 8. Deja que el agente construya

Abre tu agente de código en **su** carpeta y con **su** sesión. Con Claude Code:

```bash
cd ../masking-filter-agent
GH_CONFIG_DIR="$HOME/.config/gh-agent" claude
```

Pega esto, sea cual sea el agente que uses:

```
Lee AGENTS.md. Tu encargo es el issue #1 de este repositorio: léelo con "gh issue view 1".
Trabaja en una rama nueva. Haz solo lo que pide el issue y toca solo los archivos que permite.
Si algo no está especificado, escríbelo como pregunta en el pull request. No lo inventes.
Cuando las pruebas pasen, abre un pull request titulado "feat: mask emails and phone numbers"
que incluya "Closes #1", lo que hiciste, la salida de las pruebas y tus preguntas.
No apruebes ni fusiones nada.
```

**Listo cuando:** hay un PR, abierto por la cuenta del agente.

## Paso 9. Revisa sin leerlo todo

Vuelve a tu carpeta. Reemplaza `2` por el número del PR en los comandos de abajo. Si abriste otra terminal, ve antes a la carpeta que contiene a las demás y ejecuta `export ASF="$PWD/agentic-software-factory"; . masking-filter/.venv/bin/activate; cd masking-filter`.

```bash
cd ../masking-filter
gh pr checks 2                 # 1. ¿está todo en verde?
gh pr diff 2 --name-only       # 2. ¿tocó solo lo permitido?
gh pr checkout 2
diff tests/acceptance/test_wp_01.py "$ASF/examples/sample-work-package/tests/acceptance/test_wp_01.py" \
  && echo "3. la prueba es la original"
python -m pytest -q && python -m pytest -q    # 4. ¿da lo mismo dos veces?
```

Ahora haz la comprobación más importante. **Rompe el código a propósito** y mira si la prueba se da cuenta:

```bash
echo 'def mask_personal_data(text): return text' > masking.py
python -m pytest -q tests/acceptance   # debe FALLAR
git restore masking.py
```

Por último, prueba un **caso oculto**: uno que cumple una regla escrita, pero que no estaba en el issue.

```bash
python -c "from masking import mask_personal_data as m; print(m('Call +44 20 7946 0958 today'))"
# debe mostrar: Call [PHONE] today
```

La lista completa está en el [checklist de revisión](../factory/review-checklist.md). Puedes pedirle a tu Arquitecto IA que la recorra y te explique el resultado en palabras simples.

- **Si algo falla:** escríbelo como comentario en el PR, con la lista exacta, y pide al agente que lo corrija en la misma rama.
- **Si todo está bien:** aprueba. En GitHub, abre el PR, entra a "Files changed", elige "Review changes" y "Approve", y fusiona. Si el PR es un borrador, elige antes "Ready for review".

**Listo cuando:** aprobaste y fusionaste, y el issue se cerró solo.

## Paso 10. Cierra y sigue

1. Vuelve a la versión principal: `git switch main && git pull`.
2. Completa la [Definición de terminado](../checklists/definition-of-done.md). Este ejemplo no se despliega en ninguna parte, así que su último punto no aplica.
3. Si el agente preguntó algo, decídelo, escríbelo en `DECISIONS.md` y actualiza la especificación. `main` está protegida y no puedes aprobar tu propio PR, así que estos archivos, y cada `docs/plan/WP-<n>.md` nuevo, entran por un PR abierto por la cuenta del agente, que tú apruebas:

   ```bash
   cd ../masking-filter-agent
   git switch main && git pull && git switch -c docs/decisions
   cp ../masking-filter-design/DECISIONS.md docs/
   cp -R ../masking-filter-design/04_Specification/. docs/specification/
   git add docs && git commit -m "docs: record decisions" && git push -u origin docs/decisions
   GH_CONFIG_DIR="$HOME/.config/gh-agent" gh pr create --fill
   cd ../masking-filter
   ```

4. Si algo salió mal, anota qué barrera lo habría detenido. Las [lecciones aprendidas](../factory/lessons-learned.md) muestran cómo.

**Acabas de hacer el ciclo completo.** Para el siguiente paquete, repite los pasos 7 a 10. Para poner el producto en uso, recorre [Antes de lanzar](../checklists/before-release.md).

## Qué hacer después

- Con tu propia idea: vuelve al paso 1, ahora con tus documentos.
- Con un producto que ya existe: [adóptalo en un repositorio existente](existing-repository.md).
- Cuando lanzar cada ejecución a mano sea lo más lento: [la fábrica](../factory/README.md).
- Si algo no funcionó: [solución de problemas](troubleshooting.md).
