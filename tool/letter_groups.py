import collections
import pathlib
import re
import sys
import urllib.request

SOURCE = "https://huggingface.co/datasets/google/fleurs/resolve/main/data"
CODES = {
    "bg_bg": "bg-BG", "hr_hr": "hr-HR", "cs_cz": "cs-CZ", "da_dk": "da-DK",
    "nl_nl": "nl-NL", "en_us": "en-US", "et_ee": "et-EE", "fi_fi": "fi-FI",
    "fr_fr": "fr-FR", "de_de": "de-DE", "hu_hu": "hu-HU", "it_it": "it-IT",
    "nb_no": "nb-NO", "pl_pl": "pl-PL", "pt_br": "pt-BR", "ro_ro": "ro-RO",
    "ru_ru": "ru-RU", "sk_sk": "sk-SK", "es_419": "es-US", "sv_se": "sv-SE",
    "tr_tr": "tr-TR", "uk_ua": "uk-UA", "vi_vn": "vi-VN",
}
MOST = 300


def sentences(folder, name):
    file = folder / f"{name}_train.tsv"
    if not file.exists():
        urllib.request.urlretrieve(f"{SOURCE}/{name}/train.tsv", file)
    rows = file.read_text().splitlines()
    return sorted({row.split("\t")[2] for row in rows if row.count("\t") > 2})


def groups(text):
    for word in re.findall(r"[^\W\d_]+", text.lower()):
        edged = f"_{word}_"
        for start in range(len(edged) - 2):
            yield edged[start : start + 3]


def main():
    folder = pathlib.Path(sys.argv[1])
    print("const Map<String, String> letterGroups = {")
    for name, code in CODES.items():
        count = collections.Counter()
        for sentence in sentences(folder, name):
            count.update(groups(sentence))
        most = "".join(group for group, _ in count.most_common(MOST))
        print(f"  '{code}':\n      '{most}',")
    print("};")


main()
