import { createJsWithTsEsmPreset, type JestConfigWithTsJest } from 'ts-jest'

const esmPreset = createJsWithTsEsmPreset({
  diagnostics: true
})

const config: JestConfigWithTsJest = {
  ...esmPreset,
  verbose: true,
  moduleNameMapper: {
    '^@pryon/{{ cookiecutter.package }}/(.*).js$': '<rootDir>/src/$1',
  }
};

console.log(JSON.stringify(config, null, 2));
export default config;
