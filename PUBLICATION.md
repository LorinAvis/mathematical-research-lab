# Release procedure

The project initiator has authorized the project licenses within the scope of rights they hold or may license. The four manuscripts retain the approved v0.1.0-rc.2 baseline. Review subsequent notes as separate changes to **LorinAvis/mathematical-research-lab**. The Pages deployment workflow accepts a manual dispatch. The verification workflow runs on pushes and pull requests. [License scope](LICENSE.md) · [AI contributions](CONTRIBUTIONS.md)

1. Review the four title pages, the bilingual site, the contribution record and the verification receipts. Check the stated licensing scope and obtain the project initiator’s go-ahead for public distribution.
2. After approval, push a topic branch and open a pull request. Review the diff and verification jobs before merging. The local source tree and the sealed research archive are separate.
3. Run the verification workflow, inspect its result, then manually run **Publish reviewed Pages site** on the approved main revision. The deployment job uses the `github-pages` environment. A new commit or push alone does not publish the site.
4. Record the public URL, approved author information, tag and any assigned DOI in the subsequent version. Keep the local historical archives and their hashes available to the custodian.

The site uses repository-relative links so a project URL beneath a user or organization domain works. Local and file-based viewing is supported. Check the live project URL after each deployment. [GitHub Pages custom workflow documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages)
