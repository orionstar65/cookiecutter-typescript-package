import { createJsWithTsEsmPreset, type JestConfigWithTsJest } from 'ts-jest'

const esmPreset = createJsWithTsEsmPreset({
  diagnostics: true
})

const config: JestConfigWithTsJest = {
  ...esmPreset,
  moduleNameMapper: {
    '^@pryon/{{ cookiecutter.package }}/(.*).js$': '<rootDir>/src/$1',
  },
  transformIgnorePatterns: ['node_modules'],
  testPathIgnorePatterns: [
    "node_modules",
    "dist",
    ".scratch",
  ],
};

export default config;
