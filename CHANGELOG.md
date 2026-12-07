# Changelog

## [1.0.1] - 2026-12-07

### Fixed

- Added missing installation and configuration guide.
- Included the installation guide in the distribution package.

### Documentation

- Published BookStackPS documentation in BookStack.

No functional changes.

## [1.0.0] - 2026-12-07

### Added

- Initial PowerShell module structure.
- Module manifest.
- Windows PowerShell 5.1 and PowerShell 7 compatibility target.
- Project documentation.
- Git repository configuration.
- Centralized REST API request handler.
- Token-based authentication using PSCredential.
- Connect-BookStack command.
- Disconnect-BookStack command.
- Get-BookStackConnection command.
- Centralized HTTP error handling.
- HTTPS enforcement.
- HTTP redirect protection.
- In-memory connection management.
- Reusable automatic API pagination.
- Get-BookStackShelf command.
- New-BookStackShelf command.
- Set-BookStackShelf command.
- Remove-BookStackShelf command.
- Shelf filtering by ID and name.
- Shelf book association management.
- WhatIf and Confirm support for shelf operations.
- Get-BookStackBook command.
- New-BookStackBook command.
- Set-BookStackBook command.
- Remove-BookStackBook command.
- Book filtering by ID, name and shelf.
- Add-BookStackShelfBook command.
- Remove-BookStackShelfBook command.
- Duplicate prevention in shelf book associations.
- Preservation of existing shelf book associations.
- WhatIf and Confirm support for book operations.
- Get-BookStackChapter command.
- New-BookStackChapter command.
- Set-BookStackChapter command.
- Remove-BookStackChapter command.
- Chapter filtering by ID, name and book.
- Combined chapter filtering.
- Chapter priority management.
- Chapter relocation between books.
- WhatIf and Confirm support for chapter operations.
- Get-BookStackPage command.
- New-BookStackPage command.
- Set-BookStackPage command.
- Remove-BookStackPage command.
- Markdown and HTML content support.
- Page filtering by ID, name, book and chapter.
- Combined page filtering.
- Page priority management.
- Page relocation between books and chapters.
- WhatIf and Confirm support for page operations.
- Search-BookStack command.
- Global, book and chapter scoped searches.
- Search pagination support.
- Export-BookStackPage command.
- Markdown, HTML, PDF and plain text export.
- Binary file download support in the REST API handler.
- Temporary file handling for safe exports.
- File overwrite protection and Force support.
- WhatIf support for document exports.
- Sync-BookStackPage command.
- Markdown file synchronization.
- Automatic page creation and updating.
- Duplicate page prevention.
- Content change detection.
- Line ending normalization.
- UTF-8 file support.
- Forced synchronization support.
- WhatIf and Confirm support.
### Documentation

- Complete README documentation.
- Installation and configuration guide.
- User manual covering all 24 public commands.
- Internal architecture and security documentation.
- Functional and compatibility test report.
- Native PowerShell comment-based help for all public commands.

### Validation

- Windows PowerShell 5.1 compatibility.
- PowerShell 7 compatibility.
- Multiple-page pagination validation.
- Authentication and HTTP error handling.
- Credential protection validation.
- Module manifest and exported command validation.
- All 80 recorded functional and general tests passed.