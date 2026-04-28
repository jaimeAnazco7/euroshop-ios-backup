# Conventional Commits

Standard for writing clear and structured commit messages that facilitate automation of releases and changelog.

## Formato

```
<type>(<scope>): <subject>

<body>

<footer>
```

## Type

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Format, semicolons, spaces (no logic changes)
- **refactor**: Code refactoring
- **perf**: Performance improvements
- **test**: Add or update tests
- **chore**: Changes in build, dependencies, tooling

## Scope 

Project area affected:
- `auth`: Authentication
- `cart`: Shopping cart
- `store`: Store management
- `ui`: User interface

## Subject

- Maximum 50 characters
- Imperative mood: "add" not "added"
- No period at the end
- In English

## Body

- Explain WHAT and WHY, not HOW
- Maximum 72 characters per line
- Separate from subject with blank line


## Examples

```
feat(auth): add two-factor authentication

Implement TOTP-based two-factor authentication for enhanced security.
Users can enable 2FA from account settings.

Closes #456
```

```
fix(cart): correct total calculation with discounts

Apply discount before calculating taxes to match
business rules.

Fixes #789
```

```
docs: update setup instructions for iOS 17
```
