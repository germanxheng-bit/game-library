# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Herman Zheng's Video Game Library"            # the name at the top of every page
TAGLINE = "Keeping track of every video game I've played."
ICON = "brilliance"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Herman Zheng"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/germanxheng-bit/game-library" # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "video game"
ITEMS = "video games"

BROWSE_TITLE = "All video games"
BROWSE_INTRO = "Every video game, in order. Click one to see its details."

DETAIL_RELATED_TITLE = "Related video games"
DETAIL_RELATED_EMPTY = "Nothing related to this one yet."

SEARCH_HINT = "Search by video game name"

REPORT_TITLE = "Summary"
REPORT_INTRO = "One sentence about what this report counts or averages."

ADD_TITLE = "Add a video game"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "title", "label": "Title", "type": "text", "required": True},
    {"name": "studio_id", "label": "Studio", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "genre", "label": "Genre", "type": "text"},
    {"name": "release_year", "label": "Release Year", "type": "number"},
    {"name": "platform", "label": "Platform", "type": "text"},
]