#!/usr/bin/env python3
"""Mirror prefix bindings for the standard Russian keyboard layout."""
import subprocess

english = "qwertyuiop[]asdfghjkl;'zxcvbnm,.`"
russian = "йцукенгшщзхъфывапролджэячсмитьбюё"
layout = dict(zip(english + 'QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>~',
                  russian + russian.upper()))

bindings = subprocess.check_output(
    ['tmux', 'list-keys', '-T', 'prefix', '-F', '#{key_string} #{key_repeat} #{key_command}'],
    text=True,
)
commands = []
for line in bindings.splitlines():
    key, repeat, command = line.split(' ', 2)
    modifier, _, char = key.rpartition('-')
    if char not in layout or modifier not in ('', 'M'):
        continue
    alias = key[:-1] + layout[char]
    flag = '-r' if repeat == '1' else ''
    commands.append(f'bind-key {flag} -T prefix {alias} {command}\n')

subprocess.run(['tmux', 'source-file', '-'], input=''.join(commands), text=True, check=True)
