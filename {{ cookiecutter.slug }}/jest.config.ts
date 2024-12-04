import type { JestConfigWithTsJest } from 'ts-jest'

const config: JestConfigWithTsJest = {
  extensionsToTreatAsEsm: ['.ts'],
  testPathIgnorePatterns: ["/node_modules/", "/test/integrations/"],
  moduleNameMapper: {
    "^@/lib/(.*)$": "<rootDir>/src/lib/$1",
    "^(\\.{1,2}/.*)\\.js$": '$1',
  },
  transform: {
    '^.+\\.tsx?$': [
      'ts-jest', { useESM: true }
    ],
  }
};

export default config;
