# ОТЧЕТ
## Практическое задание: Анализ зависимостей и SBOM

**Студент:** [Самохвалов И.И.]
**Дата выполнения:** [28.12.2025]

### 1. ВЫПОЛНЕННЫЕ ЭТАПЫ

#### 1.1 Подготовка проекта
- Создан Maven проект в IntelliJ IDEA
- Добавлены зависимости с известными уязвимостями:
    1. `commons-collections:3.2.1` - CVE-2015-6420
    2. `log4j:1.2.17` - CVE-2022-23307
    3. `commons-fileupload:1.2.1` - CVE-2016-3092
    4. `jackson-databind:2.9.10.1` - CVE-2020-8840

#### 1.2 Генерация SBOM
**Инструмент:** CycloneDX Maven Plugin
**Команда:** `mvn org.cyclonedx:cyclonedx-maven-plugin:2.7.9:makeBom`
**Результат:** Созданы файлы:
- `target/bom.json` (CycloneDX JSON)
- `target/bom.xml` (CycloneDX XML)

**Содержимое SBOM (фрагмент):**
```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.4",
  "version": 1,
  "components": [
    {
      "type": "library",
      "bom-ref": "pkg:maven/commons-collections/commons-collections@3.2.1",
      "name": "commons-collections",
      "version": "3.2.1",
      "purl": "pkg:maven/commons-collections/commons-collections@3.2.1"
    }
  ]
}