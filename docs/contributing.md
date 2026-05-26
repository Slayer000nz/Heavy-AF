# Contributing

## Branch Strategy

- `main` — Stable, production-ready code
- `feature/*` — New features and enhancements
- `bugfix/*` — Bug fixes
- `hotfix/*` — Urgent production fixes

## Development Workflow

1. Create a feature branch from `main`.
2. Implement your changes following the project conventions.
3. Ensure all code analyzers pass (CodeCop, UICop, PerTenantExtensionCop).
4. Write or update tests for your changes.
5. Submit a pull request for review.

## Code Standards

- All pages must include `ApplicationArea` and `ToolTip` properties.
- All table fields must include `Caption` and `DataClassification`.
- Use meaningful object and field names.
- Follow the file naming convention: `<ObjectName>.<ObjectType>.al`.
- Keep object IDs within the assigned ranges defined in `app.json`.

## Testing

- Place test codeunits in the `test/` folder.
- Use the **Given-When-Then** pattern with `[SCENARIO]`, `[GIVEN]`, `[WHEN]`, `[THEN]` comments.
- Test codeunits should have `Subtype = Test`.
- Use the `Assert` codeunit for validations.
