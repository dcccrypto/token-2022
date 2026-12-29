# keep the branch's test module, put main's code in front of it
import subprocess, sys
f, base = sys.argv[1:]
new = open(f).read(); old = subprocess.check_output(['git', 'show', f'{base}:{f}'], text=True)
cut = lambda s: s.index('#[cfg(test)]\nmod test') if '#[cfg(test)]\nmod test' in s else len(s)
open(f, 'w').write(old[:cut(old)].rstrip('\n') + '\n\n' + new[cut(new):])
