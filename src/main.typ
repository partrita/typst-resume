#import "template.typ": resume

#let config = yaml("/src/config.yaml")
#let data-path = sys.inputs.at("data", default: "/src/contents.en.yaml")
#let data = yaml(data-path)

#resume(data: data, config: config)
