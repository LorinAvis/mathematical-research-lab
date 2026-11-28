"""Compile the four English manuscripts from their LaTeX sources."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from fetch_source_han import MANIFEST, verify_font

ROOT = Path(__file__).resolve().parents[1]
PAPERS = ('poisson-windows', 'multitarget-hitting', 'affine-prime-gates', 'energy-tail')

def build(slug, engine, keep, font_path):
    source = ROOT / 'papers' / slug
    with tempfile.TemporaryDirectory() as tmp:
        workspace = Path(tmp)
        dest = workspace / 'out'
        dest.mkdir()
        for tex in source.glob('*.tex'):
            shutil.copyfile(tex, workspace / tex.name)
        shutil.copyfile(font_path, workspace / font_path.name)
        env = {**os.environ, 'SOURCE_DATE_EPOCH': '1795824000',
               'FORCE_SOURCE_DATE': '1', 'TZ': 'UTC'}
        if 'tectonic' in Path(engine).name.lower():
            args = [engine, '--untrusted', '--keep-logs', '-o', str(dest), 'main.tex']
            subprocess.run(args, cwd=workspace, env=env, check=True)
        else:
            args = [engine, '-interaction=batchmode', '-halt-on-error', '-no-shell-escape',
                    '-output-directory', str(dest), 'main.tex']
            for _ in range(3):
                subprocess.run(args, cwd=workspace, env=env, check=True)
        log = (dest/'main.log').read_text(encoding='utf-8', errors='replace')
        if re.search(r'(undefined references|Citation .+ undefined|Reference .+ undefined|Missing character:|There were undefined citations)',log):
            raise ValueError(f'Unresolved references or missing glyphs in {slug}')
        if keep:
            keep.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(dest/'main.log', keep/(slug+'.log'))
        shutil.copyfile(dest/'main.pdf', source/'paper.pdf')
        print(f'{slug}: {int((dest/"main.pdf").stat().st_size)} bytes', flush=True)

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--engine', default=shutil.which('xelatex') or shutil.which('tectonic'))
    p.add_argument('--font-dir', type=Path, required=True)
    p.add_argument('--logs', type=Path)
    p.add_argument('slugs', nargs='*')
    args = p.parse_args()
    if not args.engine:
        p.error('Install a TeX Live XeLaTeX or Tectonic distribution.')
    manifest = json.loads(MANIFEST.read_text(encoding='utf-8'))
    serif = next(font for font in manifest['fonts'] if font['family'] == 'Release Serif' and font['weight'] == 400)
    font_path = args.font_dir / serif['file']
    verify_font(font_path, serif)
    for slug in args.slugs or PAPERS:
        if slug not in PAPERS:
            p.error(f'Unknown paper {slug}')
        build(slug,args.engine,args.logs,font_path)
