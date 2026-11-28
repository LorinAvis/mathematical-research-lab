# Release procedure

The project initiator has authorized the project licenses within the scope of rights they hold or may license. Release candidate v0.1.0-rc.2 awaits final confirmation of the reviewed snapshot before publication. The intended repository is **LorinAvis/mathematical-research-lab**. The Pages deployment workflow accepts a manual dispatch. The verification workflow runs on pushes and pull requests. [License scope](LICENSE.md) · [AI contributions](CONTRIBUTIONS.md)

1. Review the four title pages, the bilingual site, the contribution record and the verification receipts. Check the stated licensing scope and obtain the project initiator’s go-ahead for public distribution.
2. After that approval, configure the approved GitHub repository and push the reviewed release. Choose **GitHub Actions** in the repository's Pages publishing settings. The local source tree and the sealed research archive are separate.
3. Run the verification workflow, inspect its result, then manually run **Publish reviewed Pages site** on the approved main revision. The deployment job uses the `github-pages` environment. A new commit or push alone does not publish the site.
4. Record the public URL, approved author information, tag and any assigned DOI in the subsequent version. Keep the local historical archives and their hashes available to the custodian.

The site uses repository-relative links so a project URL beneath a user or organization domain works. Local and file-based viewing is supported. The deployment service and live public URL can only be tested after authorization. [GitHub Pages custom workflow documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages)
