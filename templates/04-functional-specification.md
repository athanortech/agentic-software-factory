# Functional specification - <Project>

> Template. Stage 4. Split into one file per section inside `04_Specification/`. **Each rule is written once here**, and other documents cite it by ID.

## 01_Roles_and_permissions.md
For each role: what it sees, creates, changes and approves. A role x action table.

## 02_Data_model.md
For each entity: fields, type, required or not, who fills it, where it comes from. Relationships between entities.

## 03_States_and_transitions.md
For each entity with states: the list of states and a table **current state -> event -> new state -> who triggers it -> condition**.

## 04_Flows.md
Step by step for each process, with who performs each step and which screen they use.

## 05_Screens.md
For each screen: the role that uses it, what it shows, which actions it has and which rule each action applies. Link to the mockup.

## 06_Rules.md
Business rules with an ID (R-001...) and acceptance criteria.

## 07_Integrations.md
For each external system: what is sent, what is received, when, and what happens if it fails.

## 08_Notifications.md
Which notice, to whom, when and through which channel.

## 09_Non_functional_requirements.md
Security, performance, availability and privacy, with measurable values.
