"""merge_bib.py
This script combines the .bib files into a single file to be used in the :file:`main.tex` file.
"""

import logging
import os
import subprocess
import sys
from typing import Generator, Iterable

from pydantic import DirectoryPath, FilePath

# Globals ===============================
INPUT_DIR = DirectoryPath("includes")  # The directory to search for .bib files
BIB_EXTENSION = ".bib"
OUTPUT_DIR = DirectoryPath("includes")
OUTPUT_FILE_NAME = "references"
OUTPUT_FILE = FilePath(OUTPUT_DIR, OUTPUT_FILE_NAME + BIB_EXTENSION)

# Formatter options
FORMAT = False  # Format the output .bib file
FORMATTER = "bibtex-tidy"  # The formatter to use
FORMATTER_ARGUMENTS = [  # The arguments to pass to the formatter
    "--curly",
    "--numeric",
    "--space=2",
    "--align=16",
    "--sort",
    "--sort-fields=author,year,title",
    "--duplicates=key",
    "--remove-empty-fields",
    "--remove-dupe-fields",
    "--trailing-commas",
    "--wrap",
    "--modify",
]

REMOVE_FILES = False  # Remove the original .bib files after merging

# ======================================

logger = logging.getLogger(__name__)


# Functions ==============================
def find_bib_entries(input_dir: DirectoryPath) -> Generator[str, None, None]:
    """Find all .bib entries in the input directory.

    Args:
        input_dir: The directory to search for .bib files.

    Returns:
        A generator of .bib entries.
    """
    logger.info(f"Finding .bib entries in {input_dir}")
    for dirpath, dirnames, filenames in os.walk(input_dir):
        for file in filenames:
            filepath = FilePath(dirpath, file)
            if not filepath == OUTPUT_FILE and file.casefold().endswith(
                BIB_EXTENSION.casefold()
            ):
                logger.debug(f"Found .bib entry: {filepath}")
                yield filepath


def combine_bibs(bib_files: Iterable[FilePath]) -> str:
    """Merge the contents of the .bib files.

    Args:
        bib_files: The .bib files to merge.

    Returns:
        The merged contents of the .bib files.
    """
    logger.info(f"Merging .bib contents")
    entries = []
    for file in bib_files:
        with open(file, "r") as f:
            file_content = f.read()
            logger.debug(f"File {file} content: {file_content}")
            entries.extend(file_content.split("\n"))
    return "\n".join(entries)


def write_bib(output_file: FilePath, content: str) -> None:
    """Write the contents of the .bib files to the output file.

    Args:
        output_file: The file to write the contents to.
        content: The contents to write to the file.
    """
    logger.info(f"Writing .bib contents to {output_file}")
    with open(output_file, "w") as f:
        f.write(content)


def format_bib(filepath: FilePath, formatter: str, arguments: list[str]) -> None:
    """Format the contents of the .bib file.

    Args:
        filepath: The file to format.
        formatter: The formatter to use.
        arguments: The arguments to pass to the formatter.
    """
    logger.debug(f"Formatting .bib contents")
    command_str = " ".join([formatter, *arguments, str(filepath)])
    logger.debug(f"Command string: {command_str}")
    subprocess.run(command_str, shell=True, check=True, capture_output=True)


def remove_bibfiles(bib_files: Iterable[FilePath]) -> None:
    """Remove the .bib files.

    Args:
        bib_files: The .bib files to remove.
    """
    logger.info(f"Cleaning up old .bib files")
    for file in bib_files:
        logger.debug(f"Removing .bib file: {file}")
        os.remove(file)


# ======================================


def main() -> None:
    bib_files = find_bib_entries(INPUT_DIR)
    content = combine_bibs(bib_files)
    write_bib(OUTPUT_FILE, content)
    if FORMAT:
        format_bib(OUTPUT_FILE, FORMATTER, FORMATTER_ARGUMENTS)
    if REMOVE_FILES:
        remove_bibfiles(bib_files)


if __name__ == "__main__":
    main()
    sys.exit(0)
