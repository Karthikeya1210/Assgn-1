#!/usr/bin/env python3
"""
run_pipeline.py — Full pipeline runner for E-Commerce Customer Churn Prediction
Module: 7006SCN Machine Learning and Big Data
"""
import subprocess, sys, os, time

NOTEBOOKS = [
    'notebooks/1_data_ingestion.ipynb',
    'notebooks/2_feature_engineering.ipynb',
    'notebooks/3_model_training.ipynb',
    'notebooks/4_evaluation.ipynb',
]

def run_notebook(path):
    out = path.replace('.ipynb', '_executed.ipynb')
    cmd = ['jupyter', 'nbconvert', '--to', 'notebook', '--execute', path,
           '--output', out, '--ExecutePreprocessor.timeout=7200']
    print(f'\n[Pipeline] Running: {path}')
    t0 = time.time()
    r  = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        print(f'  ERROR:\n{r.stderr[-800:]}')
        return False
    print(f'  Done in {time.time()-t0:.1f}s')
    return True

def main():
    dirs = [
        'data/processed', 'data/models', 'data/checkpoints',
        'data/samples', 'data/schemas', 'data/tableau_exports',
        'report/figures',
    ]
    for d in dirs:
        os.makedirs(d, exist_ok=True)

    print('='*60)
    print('  E-Commerce Customer Churn Prediction Pipeline')
    print('  Module 7006SCN — Machine Learning and Big Data')
    print('='*60)

    start  = time.time()
    failed = []
    for nb in NOTEBOOKS:
        if not run_notebook(nb):
            failed.append(nb)

    elapsed = time.time() - start
    print('\n' + '='*60)
    print(f'Pipeline complete in {elapsed/60:.1f} minutes.')
    if failed:
        print(f'  Failed: {failed}')
    else:
        print('  All notebooks succeeded.')

if __name__ == '__main__':
    main()
