import json

with open("temp/input.txt", encoding="utf8") as f:
    contents = f.read()
    paragraphs = contents.split("\n\n")
    print(paragraphs)
    lines = [ "".join(paragraph.split("\n")).strip() + "\n" for paragraph in paragraphs ]
    print(lines)
    with open("temp/output.txt", 'w', encoding="utf8") as output:
        output.writelines(lines)