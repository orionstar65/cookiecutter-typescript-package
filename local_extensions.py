from cookiecutter.utils import simple_filter


@simple_filter
def publics(v: dict) -> dict:
    return { key: value for key, value in v.items() if not key.startswith('_') }
