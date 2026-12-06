# Third-party notices

ViewMD uses these third-party components. The license files in this directory apply to their corresponding components.

| Component | Source and version | License notice |
| --- | --- | --- |
| Mermaid | [11.17.2 npm distribution](https://www.npmjs.com/package/mermaid/v/11.17.2). The browser bundle contains its own embedded vendor notices. | [Mermaid MIT license](licenses/Mermaid.txt) |
| DOMPurify | Included in Mermaid's browser bundle. The bundle retains the upstream license notice. | [DOMPurify license terms](licenses/DOMPurify.txt) |
| Swift Markdown | [Pinned revision](https://github.com/swiftlang/swift-markdown/tree/3c6f9523da3a1ec2fd829673e472d95b8097a3b8) in `ViewMD/Package.resolved`. | [Swift Markdown license](licenses/Swift-Markdown.txt) |
| Swift cmark | [Pinned revision](https://github.com/swiftlang/swift-cmark/tree/924936d0427cb25a61169739a7660230bffa6ea6) in `ViewMD/Package.resolved`. | [Swift cmark license](licenses/Swift-cmark.txt) |

`ViewMD/scripts/prepare-mermaid.sh` verifies both the npm archive and the extracted browser bundle. The app release build copies these notices into `Contents/Resources/ThirdParty`.
