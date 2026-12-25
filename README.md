About bmad-method-feedstock
===========================

Feedstock license: [BSD-3-Clause](https://github.com/conda-forge/bmad-method-feedstock/blob/main/LICENSE.txt)

Home: https://github.com/bmad-code-org/BMAD-METHOD

Package license: MIT AND Apache-2.0 AND ISC AND BlueOak-1.0.0

Summary: Installer for the BMad Method AI-driven agile development skills

Development: https://github.com/bmad-code-org/bmad-installer

Documentation: https://docs.bmad-method.org/

BMAD-METHOD (Breakthrough Method for Agile AI-driven Development) is an
AI-driven agile development framework shipped as Agent Skills: specialized
agent personas (analyst, PM, architect, developer, UX, and more) and
structured workflows across the full software development lifecycle.
This package provides the `bmad-method` installer, which installs, updates,
and checks BMad modules in a project through the bundled skills CLI.
It also provides `bmad-install-all`, which installs every BMad module in
one run. Pick the coding agents with `-t`, for example
`bmad-install-all -t claude-code,devin,universal` (inside a pixi project,
prefix it with `pixi run`). `universal` is the `.agents/skills` folder that
Cursor, Codex, Gemini CLI, GitHub Copilot, Antigravity and other agents
share. Without `-t` it installs for every agent that
`bmad-method --list-tools` prints.

Commands for a new repository, inside a pixi project (`pixi init`):

    pixi add bmad-method bmad-loop bmad-eval-quality textual pyte rich tomlkit

Then use one of these.

The newest skills, from the default branch of each module:

    pixi run bmad-install-all -t claude-code,devin,universal --no-telemetry

Released skills, the same files on every install. Take this one if you run
`bmad-loop`: its loop skills are those of the bmad-loop 0.13.2 program.

    pixi run bmad-method install -m "core-tools#v7.3.0,method#v7.3.0,toolsmith#v7.3.0,creative#v7.3.0,founder#v7.3.0,tea#v4.10.3,bmad-code-org/bmad-loop/src/bmad_loop/data/skills#v0.13.2" -t claude-code,devin,universal -y --no-telemetry

`bmad-install-all --pinned -t claude-code,devin,universal --no-telemetry` is
the short form of the second command. Both download the skills from GitHub.
Then ask your coding agent to run `bmad setup`. The packages `textual`,
`pyte`, `rich` and `tomlkit` are for the dashboard, `bmad-loop tui`.

Current build status
====================


<table><tr>
    <td>All platforms:</td>
    <td>
      <a href="https://github.com/conda-forge/bmad-method-feedstock/actions/workflows/conda-build.yml">
        <img src="https://github.com/conda-forge/bmad-method-feedstock/actions/workflows/conda-build.yml/badge.svg?event=push&branch=main">
      </a>
    </td>
  </tr>
</table>

Current release info
====================

| Name | Downloads | Version | Platforms |
| --- | --- | --- | --- |
| [![Conda Recipe](https://img.shields.io/badge/recipe-bmad--method-green.svg)](https://anaconda.org/conda-forge/bmad-method) | [![Conda Downloads](https://img.shields.io/conda/dn/conda-forge/bmad-method.svg)](https://anaconda.org/conda-forge/bmad-method) | [![Conda Version](https://img.shields.io/conda/vn/conda-forge/bmad-method.svg)](https://anaconda.org/conda-forge/bmad-method) | [![Conda Platforms](https://img.shields.io/conda/pn/conda-forge/bmad-method.svg)](https://anaconda.org/conda-forge/bmad-method) |

Installing bmad-method
======================

Installing `bmad-method` from the `conda-forge` channel can be achieved by adding `conda-forge` to your channels with:

```
conda config --add channels conda-forge
conda config --set channel_priority strict
```

How to use
----------

<details>
<summary>With conda</summary>

```
conda install bmad-method
```

</details>

<details>
<summary>With mamba</summary>

```
mamba install bmad-method
```

</details>

<details>
<summary>With pixi</summary>

```
# for adding to your local project
pixi add bmad-method
# for installing globally
pixi global install bmad-method
```

</details>

Search package versions
-----------------------

It is possible to list all of the versions of `bmad-method` available on your platform:

<details>
<summary>With conda</summary>

```
conda search bmad-method --channel conda-forge
```

</details>

<details>
<summary>With mamba</summary>

```
mamba search bmad-method --channel conda-forge
```

</details>

<details>
<summary>With pixi</summary>

```
pixi search bmad-method --channel conda-forge
```

</details>

<details>
<summary>With mamba repoquery, which may provide more information</summary>

```
# Search all versions available on your platform:
mamba repoquery search bmad-method --channel conda-forge

# List packages depending on `bmad-method`:
mamba repoquery whoneeds bmad-method --channel conda-forge

# List dependencies of `bmad-method`:
mamba repoquery depends bmad-method --channel conda-forge
```

</details>



About conda-forge
=================

[![Powered by
NumFOCUS](https://img.shields.io/badge/powered%20by-NumFOCUS-orange.svg?style=flat&colorA=E1523D&colorB=007D8A)](https://numfocus.org)

conda-forge is a community-led conda channel of installable packages.
In order to provide high-quality builds, the process has been automated into the
conda-forge GitHub organization. The conda-forge organization contains one repository
for each of the installable packages. Such a repository is known as a *feedstock*.

A feedstock is made up of a conda recipe (the instructions on what and how to build
the package) and the necessary configurations for automatic building using freely
available continuous integration services. Thanks to the awesome service provided by
[Azure](https://azure.microsoft.com/en-us/services/devops/) and [GitHub](https://github.com/)
it is possible to build and upload installable packages to the
[conda-forge](https://anaconda.org/conda-forge) [anaconda.org](https://anaconda.org/)
channel for Linux, Windows and OSX respectively.

To manage the continuous integration and simplify feedstock maintenance,
[conda-smithy](https://github.com/conda-forge/conda-smithy) has been developed.
Using the ``conda-forge.yml`` within this repository, it is possible to re-render all of
this feedstock's supporting files (e.g. the CI configuration files) with ``conda smithy rerender``.

For more information, please check the [conda-forge documentation](https://conda-forge.org/docs/).

Terminology
===========

**feedstock** - the conda recipe (raw material), supporting scripts and CI configuration.

**conda-smithy** - the tool which helps orchestrate the feedstock.
                   Its primary use is in the construction of the CI ``.yml`` files
                   and simplify the management of *many* feedstocks.

**conda-forge** - the place where the feedstock and smithy live and work to
                  produce the finished article (built conda distributions)


Updating bmad-method-feedstock
==============================

If you would like to improve the bmad-method recipe or build a new
package version, please fork this repository and submit a PR. Upon submission,
your changes will be run on the appropriate platforms to give the reviewer an
opportunity to confirm that the changes result in a successful build. Once
merged, the recipe will be re-built and uploaded automatically to the
`conda-forge` channel, whereupon the built conda packages will be available for
everybody to install and use from the `conda-forge` channel.
Note that all branches in the conda-forge/bmad-method-feedstock are
immediately built and any created packages are uploaded, so PRs should be based
on branches in forks, and branches in the main repository should only be used to
build distinct package versions.

In order to produce a uniquely identifiable distribution:
 * If the version of a package **is not** being increased, please add or increase
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string).
 * If the version of a package **is** being increased, please remember to return
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string)
   back to 0.

Feedstock Maintainers
=====================

* [@killua156](https://github.com/killua156/)
* [@rxm7706](https://github.com/rxm7706/)

