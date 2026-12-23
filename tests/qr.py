"""Photographs the page, reads its QR codes with zbar and checks them against tests/links.txt."""
import subprocess
import sys

found = subprocess.run(['zbarimg', '-q', '--raw', sys.argv[1]], capture_output=True, text=True, check=True).stdout.split()
links = [line.strip() for line in open('tests/links.txt', encoding='utf-8')]
print('\n'.join(found))
if sorted(found) != sorted([links[2], links[3]]):
    sys.exit('the codes hold something else')
