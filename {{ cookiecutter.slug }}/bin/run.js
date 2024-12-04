#!/usr/bin/env node --import tsx --experimental-specifier-resolution=node --no-warnings

import {execute} from '@oclif/core'

await execute({dir: import.meta.url})
