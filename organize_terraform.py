from pathlib import Path
import re

src = Path('/Users/marcoramirez/Downloads/main.tf')
out_dir = Path('/Users/marcoramirez/Documents/git/propio/vlink_terraform/organized')

if not src.exists():
    raise FileNotFoundError(f'No se encontró: {src}')

text = src.read_text(encoding='utf-8')

# Split top-level terraform/provider blocks and resource blocks.
resource_pattern = re.compile(r'(?ms)^resource\s+"([^"]+)"\s+"([^"]+)"\s*\{.*?^\}', re.M)

matches = list(resource_pattern.finditer(text))

# Keep non-resource blocks at top
non_resource = text[:matches[0].start()] if matches else text

# Group resources by type
categories = {
    'core': ['azurerm_resource_group', 'azurerm_api_management'],
    'apis': ['azurerm_api_management_api'],
    'operations': ['azurerm_api_management_api_operation', 'azurerm_api_management_api_operation_policy'],
    'tags': ['azurerm_api_management_api_operation_tag'],
    'schemas': ['azurerm_api_management_api_schema'],
}

# Create output folder
out_dir.mkdir(exist_ok=True)

# Write main file with terraform/provider + core resources
core_blocks = []
for m in matches:
    rtype = m.group(1)
    if rtype in categories['core']:
        core_blocks.append(m.group(0))

other_blocks = []
for m in matches:
    rtype = m.group(1)
    if rtype not in categories['core']:
        other_blocks.append(m.group(0))

# write 00-terraform-provider.tf
with open(out_dir / '00-terraform-provider.tf', 'w', encoding='utf-8') as f:
    f.write(non_resource.strip() + '\n\n')
    f.write('/*\n  Bloque base del archivo original: terraform + provider\n*/\n')

# write 01-core-infra.tf
with open(out_dir / '01-core-infra.tf', 'w', encoding='utf-8') as f:
    f.write('/*\n  Infraestructura base / recursos principales\n*/\n\n')
    for block in core_blocks:
        f.write(block + '\n\n')

# write 02-apis.tf
apis = [m.group(0) for m in matches if m.group(1) in categories['apis']]
with open(out_dir / '02-apis.tf', 'w', encoding='utf-8') as f:
    f.write('/*\n  Definiciones de APIs de APIM\n*/\n\n')
    for block in apis:
        f.write(block + '\n\n')

# write 03-operations.tf
ops = [m.group(0) for m in matches if m.group(1) in categories['operations']]
with open(out_dir / '03-operations.tf', 'w', encoding='utf-8') as f:
    f.write('/*\n  Operaciones y políticas de cada API\n*/\n\n')
    for block in ops:
        f.write(block + '\n\n')

# write 04-tags.tf
(tags,) = ([m.group(0) for m in matches if m.group(1) in categories['tags']],)
with open(out_dir / '04-tags.tf', 'w', encoding='utf-8') as f:
    f.write('/*\n  Etiquetas asociadas a operaciones de API\n*/\n\n')
    for block in tags:
        f.write(block + '\n\n')

# write 05-schemas.tf
schemas = [m.group(0) for m in matches if m.group(1) in categories['schemas']]
with open(out_dir / '05-schemas.tf', 'w', encoding='utf-8') as f:
    f.write('/*\n  Schemas / definiciones de componentes de APIM\n*/\n\n')
    for block in schemas:
        f.write(block + '\n\n')

# README with guidance
(out_dir / 'README.md').write_text('''# Estructura Terraform organizada\n\nEsta carpeta se generó a partir del archivo original descargado en Downloads.\n\n## Archivos\n- 00-terraform-provider.tf: configuración de Terraform y provider.\n- 01-core-infra.tf: recursos base de infraestructura (RG y APIM).\n- 02-apis.tf: definiciones de APIs.\n- 03-operations.tf: operaciones y políticas.\n- 04-tags.tf: etiquetas asociadas.\n- 05-schemas.tf: schemas y componentes APIM.\n\n## Sugerencia\nEjecuta `terraform fmt` dentro de esta carpeta para dejar el código formateado.\n''', encoding='utf-8')

print(f'Archivos generados en: {out_dir}')
print(f'Total de bloques: {len(matches)}')
