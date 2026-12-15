cwlVersion: v1.2
class: Operation
label: Convert to uppercase
doc: Converts text to uppercase.
$namespaces:
  binding: https://w3id.org/open-cwl-extensions/operation-bindings/#
requirements:
  binding:ECMAScriptModuleWorker:
    module: uppercase.mjs
    export: uppercase
inputs:
  text: string
outputs:
  result: string
