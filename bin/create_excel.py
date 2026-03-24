#!/usr/bin/env bash

import pandas as pd

df = pd.read_csv("fin.csv", sep="\t")
df.to_excel("output.xlsx", index=False)
