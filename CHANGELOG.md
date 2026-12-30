cookbook-snmp CHANGELOG
===============

## 1.0.7

  - Miguel Negrón
    - [c5d337a] Merge pull request #26 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [6fc8152] Add the cookbook dependencies and the installed packages to the SBOM

## 1.0.6

  - Miguel Negrón
    - [f3802f5] Merge pull request #25 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [87ec0c6] Update the pinned actions to their Node 24 versions

## 1.0.5

  - Miguel Negrón
    - [b43bde1] Merge pull request #20 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [34a57b8] Pin the CI tools and restrict the workflow token

## 1.0.4

  - Miguel Negrón
    - [5969920] Merge pull request #19 from redBorder/bugfix/stale_metadata_json
  - manegron
    - [6cb6aae] Remove the stale metadata.json so knife uploads the version of metadata.rb

## 1.0.3

  - Miguel Negrón
    - [55a329b] Merge pull request #18 from redBorder/feature/sbom
  - manegron
    - [55a329b] Generate the SBOM and the vulnerability report of each release

## 1.0.2

  - José Jiménez
    - [f0ebaff] Add new variable httpendpoint & trapsink

## 1.0.1

  - manegron
    - [07a26a7] Upload cookbook only if opscode-erchef is active

## 1.0.0

  - José Jiménez
    - [a104797] Add trap sensor array

## 0.3.1

  - Luis Blanco
    - [4e70ef6] aument the range to include snmp data that contains state of each individual CPU core (#12)

## 0.3.0

  - José Jiménez
    - [d4eac1c] Add snmptrapd configuration

## 0.2.1

  - jnavarrorb
    - [ff7c21d] Remove executable permissions on non-executable files

## 0.2.0

  - Miguel Negrón
    - [88c8a10] Update default community string

## 0.1.4

  - Miguel Negrón
    - [b20d17f] Add pre and postun to clean the cookbook

## 0.1.3

  - Miguel Negrón
    - [ad5289a] lint resources
    - [c590185] lint recipes
    - [33d0f7b] lint providers
    - [28a785e] lint metadata
    - [2572544] lint attributes
    - [07b4fbb] Update rpm.yml
