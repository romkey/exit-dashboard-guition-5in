#!/usr/bin/env python3
"""Turn an OpenSCAD lazy-union 3MF into one multi-part object.

OpenSCAD's --enable=lazy-union writes each top-level body (here: one per
color) as its own object. Slicers then load the colors as separate objects,
so a trim body that sits on top of the main body looks like it is floating.

This rewrites the file using only the core 3MF spec: the colored meshes stay
as they are, a new object made of <components> references them, and that
object is the only build item. Every slicer that reads 3MF loads it as one
object with one part per color. Nothing slicer-specific is written.

usage: assemble_3mf.py FILE.3mf OBJECT_NAME PART_NAME [PART_NAME ...]
  (part names label the color bodies, in the order OpenSCAD wrote them)
"""
import re
import sys
import uuid
import zipfile

MODEL = "3D/3dmodel.model"


def main():
    path, obj_name, part_names = sys.argv[1], sys.argv[2], sys.argv[3:]
    with zipfile.ZipFile(path) as z:
        entries = [(i, z.read(i.filename)) for i in z.infolist()]
    files = {i.filename: data for i, data in entries}
    xml = files[MODEL].decode("utf-8")

    ids = re.findall(r'<object id="(\d+)"', xml)
    if len(ids) != len(part_names):
        sys.exit(f"{path}: {len(ids)} objects, but {len(part_names)} part names given")
    if "<components>" in xml:
        sys.exit(f"{path}: already assembled")

    # name the color bodies
    for oid, name in zip(ids, part_names):
        xml = re.sub(rf'(<object id="{oid}" name=")[^"]*"', rf'\g<1>{name}"', xml, count=1)

    # composite object referencing every body
    new_id = str(max(int(i) for i in ids) + 1)
    comps = "".join(
        f'\n\t\t\t\t<component objectid="{oid}" p:UUID="{uuid.uuid4()}"/>' for oid in ids)
    composite = (f'\t\t<object id="{new_id}" name="{obj_name}" type="model" p:UUID="{uuid.uuid4()}">'
                 f'\n\t\t\t<components>{comps}\n\t\t\t</components>\n\t\t</object>\n\t</resources>')
    xml = re.sub(r"\s*</resources>", lambda m: "\n" + composite, xml, count=1)

    # one build item: the composite
    xml = re.sub(r"(<build[^>]*>).*?(\s*</build>)",
                 rf'\g<1>\n\t\t<item objectid="{new_id}" p:UUID="{uuid.uuid4()}"/>\g<2>',
                 xml, count=1, flags=re.S)

    files[MODEL] = xml.encode("utf-8")
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
        for info, _ in entries:
            z.writestr(info, files[info.filename])


if __name__ == "__main__":
    main()
