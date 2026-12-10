# Portfolio inspiration: examples by architecture

Explore these sites to notice different ways people organize and present work, but create your own visual identity rather than reproduce a reference site's theme.

Browse for ideas about content hierarchy, navigation, project descriptions, and page structure. Do not copy a visual theme. A separate grayscale [design worksheet](portfolio-design-template.pptx) is provided and can help describe the design direction before asking an AI assistant to implement it.

> **License note:** Make sure to read any license. A repository's code license does not automatically grant permission to reuse the live site's photos, writing, logos, fonts, or other assets. A missing or unclear license means view the example only; do not copy code or assets. Even where code is permissively licensed, make a distinct design and check asset licenses separately.

## Plain HTML, CSS, and browser-side JavaScript

These are examples where the site is primarily made of files that browsers can serve directly. No generator is required for this basic approach.

| Example | License | What to notice |
| --- | --- | --- |
| [Varad Bhogayata's portfolio](https://varadbhogayata.github.io/) · [source](https://github.com/varadbhogayata/varadbhogayata.github.io) | MIT | A personal-site layout and project presentation. |
| [CommunityPro portfolio](https://cpro-portfolio-html.netlify.app/) · [source](https://github.com/CommunityPro/portfolio-html) | MIT | A template explicitly built with HTML, CSS, and JavaScript. |
| [Julia portfolio](https://codewithsadee.github.io/julia-portfolio/) · [source](https://github.com/codewithsadee/julia-portfolio) | MIT | A responsive one-page portfolio structure. |
| [Ahmad Hassan's portfolio](https://ahmadhassan-bted.github.io/PortfolioWebsite/) · [source](https://github.com/AhmadHassan-BTed/PortfolioWebsite) | No license declared | A multi-page static-site example. View only; do not reuse code or assets. |

## Jekyll

Jekyll turns Markdown, HTML, and reusable layouts into a static site. GitHub Pages supports Jekyll, including a branch-based publishing path. Actions workflows can also build and deploy a Jekyll site.

| Example | License | What to notice |
| --- | --- | --- |
| [al-folio](https://alshedivat.github.io/al-folio/) · [source](https://github.com/alshedivat/al-folio) | MIT | Academic site sections for work, writing, and publications. |
| [Academic Pages](https://academicpages.github.io/) · [source](https://github.com/academicpages/academicpages.github.io) | MIT | A portfolio-oriented academic site organized around Markdown content. |
| [Minimal Mistakes](https://mmistakes.github.io/minimal-mistakes/) · [source](https://github.com/mmistakes/minimal-mistakes) | MIT | A flexible personal-site and documentation structure. |
| [portfolYOU](https://yousinix.github.io/portfolYOU/) · [source](https://github.com/yousinix/portfolYOU) | MIT | A portfolio-oriented Jekyll example with project entries. |

## Hugo

Hugo reads content and templates and builds static output (commonly in `public/`). A Hugo site needs a build workflow configured for its version, output directory, and project-site base path before GitHub Pages can publish it.

| Example | License | What to notice |
| --- | --- | --- |
| [Blowfish](https://blowfish.page/) · [source](https://github.com/nunocoracao/blowfish) | MIT | A personal website and blog structure, with multiple content types. |
| [Hugo Profile](https://hugo-profile.netlify.app/) · [source](https://github.com/gurusabarish/hugo-profile) | MIT | A portfolio, biography, and project-focused layout. |
| [Hugo Ink](https://hugo-ink.netlify.app/) · [source](https://github.com/knadh/hugo-ink) | MIT | A minimal personal-site and blog structure. |
| [Hugo Apéro](https://hugo-apero.netlify.app/) · [source](https://github.com/hugo-apero/hugo-apero) | CC BY 4.0 | A personal-site example with content sections suited to research and writing. |

## Astro

Astro is a web framework that can prerender pages to static files. It has a documented GitHub Pages deployment path, but introduces a build toolchain and requires project-site base-path configuration.

| Example | License | What to notice |
| --- | --- | --- |
| [Astrofy](https://astrofy-template.netlify.app/) · [source](https://github.com/manuelernestog/astrofy) | MIT | A portfolio with optional blog, résumé, and project areas. |
| [Astro Nano](https://astro-nano-demo.vercel.app/) · [source](https://github.com/markhorn-dev/astro-nano) | MIT | A lightweight portfolio and blog. |
| [Astro Erudite](https://astro-erudite.vercel.app/) · [source](https://github.com/jktrn/astro-erudite) | MIT | An intentionally unstyled content structure using native CSS. |
| [Astro Sphere](https://astro-sphere-demo.vercel.app/) · [source](https://github.com/markhorn-dev/astro-sphere) | MIT | A more feature-rich static-site example. |

## Eleventy (11ty)

Eleventy is a static-site generator that transforms templates and content into HTML. It can publish to GitHub Pages, but participants need to understand the build command, output directory, and workflow.

| Example | License | What to notice |
| --- | --- | --- |
| [Hylia](https://hylia.website/) · [source](https://github.com/Andy-set-studio/hylia) | MIT | A lightweight personal-site starter. Archived; browse for structure/design only, not current setup instructions. |
| [Fernfolio](https://fernfolio.netlify.app/) · [source](https://github.com/TylerMRoderick/fernfolio-11ty-template) | MIT | A portfolio-oriented Eleventy template. Archived; use as a visual reference only. |
| [Halide](https://halide.netlify.app/) · [source](https://github.com/danurbanowicz/halide) | MIT | An image-led portfolio structure built with Eleventy. |
| [Pack11ty](https://pack11ty.dev) · [source](https://github.com/nhoizey/pack11ty) | MIT | A more opinionated example of Eleventy's template and build organization. |

## Next.js — advanced comparison

Next.js is a React framework that supports static export for compatible apps, but it can also depend on a Node.js server and dynamic features. Its examples are included because it is widely used—not because it is the simplest fit for this workshop. GitHub Pages can only host the generated static files; server-dependent features require another host or backend.

| Example | License | What to notice |
| --- | --- | --- |
| [React Resume Template](https://reactresume.com/) · [source](https://github.com/tbakerx/react-resume-template) | MIT | A resume/portfolio built with React, TypeScript, and Next.js; more tooling than the workshop starter. |
| [Nelson Lai’s site](https://nelsonlai.dev/) · [source](https://github.com/nelsonlaidev/nelsonlai.dev) | MIT | A personal website built with Next.js and TypeScript. |
| [Nuro.dev](https://nuro.dev/) · [source](https://github.com/NuroDev/nuro.dev) | MIT | A personal portfolio example using a modern React/Next.js stack. |

## Further reading: architecture and deployment

- [GitHub Pages overview and project-site URLs](https://docs.github.com/en/pages/getting-started-with-github-pages/about-github-pages): Pages can publish HTML, CSS, and JavaScript directly, optionally after a build; project sites use a repository-name path.
- [GitHub Pages with Jekyll](https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/about-github-pages-and-jekyll): built-in Jekyll support and its configuration limits.
- [Hugo deployment to GitHub Pages](https://gohugo.io/host-and-deploy/deploy-to-github-pages/): build and deploy Hugo output with Actions.
- [Astro deployment to GitHub Pages](https://docs.astro.build/en/guides/deploy/github/): Actions workflow and project-site base-path guidance.
- [Eleventy deployment documentation](https://www.11ty.dev/docs/deployment/): build output and hosting options.
- [Next.js static exports](https://nextjs.org/docs/app/guides/static-exports): what can be exported as static files and which features need a server.
