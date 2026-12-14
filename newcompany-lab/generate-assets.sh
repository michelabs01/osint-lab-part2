#!/bin/bash
cd "$(dirname "$0")/www/docs"
python3 -c 'import zlib,struct; w,h=100,100; raw=b"".join(b"\x00"+b"\x1e\x3a\x8a"*w for _ in range(h)); chk=lambda t,d:struct.pack(">I",len(d))+t+d+struct.pack(">I",zlib.crc32(t+d)&0xffffffff); open("sede-roma.png","wb").write(b"\x89PNG\r\n\x1a\n"+chk(b"IHDR",struct.pack(">IIBBBBB",w,h,8,2,0,0,0))+chk(b"IDAT",zlib.compress(raw))+chk(b"IEND",b""))'
exiftool -overwrite_original -Author="Marco Rossi (Workstation-DEV04)" -Software="Adobe Photoshop 22.4 (Windows 10)" -GPSLatitude="41.8338" -GPSLatitudeRef="N" -GPSLongitude="12.4706" -GPSLongitudeRef="E" sede-roma.png
python3 -c '
o=[b"1 0 obj<</Type/Catalog/Pages 2 0 R>>endobj\n",b"2 0 obj<</Type/Pages/Kids[3 0 R]/Count 1>>endobj\n",b"3 0 obj<</Type/Page/Parent 2 0 R/MediaBox[0 0 612 792]>>endobj\n"]
hdr=b"%PDF-1.4\n"; pos=len(hdr); xref=[b"xref\n0 4\n0000000000 65535 f \n"]
for x in o: xref.append(f"{pos:010d} 00000 n \n".encode()); pos+=len(x)
open("report-2025.pdf","wb").write(hdr+b"".join(o)+b"".join(xref)+f"trailer<</Size 4/Root 1 0 R>>\nstartxref\n{pos}\n%%EOF".encode())'
exiftool -overwrite_original -Title="Report Sostenibilita NewCompany 2025" -Author="e.bianchi" -Creator="LibreOffice 6.4 - Server Interno HR-PC02" report-2025.pdf
