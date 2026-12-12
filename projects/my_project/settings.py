# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "The Self Project"            # the name at the top of every page
TAGLINE = "A mindfulness tracker and journal, for your well being and personal growth. Work on you for you."  # a short description
ICON = "leaf"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Kimberly De La Mora Cardenas"                 # your name, for the footer
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/kdelamoracardenas-ops"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "Exercise"
ITEMS = "Exercises"

BROWSE_TITLE = "All exercises"
BROWSE_INTRO = "Every wellnesss exercise to fuel your body and restore your mind, in order by date added. Click one to see its details and related information."

DETAIL_RELATED_TITLE = "User Reflections"
DETAIL_RELATED_EMPTY = "Nothing related to this one yet."

SEARCH_HINT = "Search by exercise name."

REPORT_TITLE = "Wellness Exercises by Category"
REPORT_INTRO = "A log of all exercise categories and their average duration, to help you choose the right exercise for you."

ADD_TITLE = "Add A Mindful Reflection"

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
    {"name": "exercise_name", "label": "Exercise Name", "type": "text", "required": True},
    {"name": "exercise_category", "label": "Exercise Category", "type": "text", "required": True},
    {"name": "exercise_description", "label": "Exercise Description", "type": "text"},
    {"name": "duration_minutes", "label": "Duration (minutes)", "type": "number"},  
]
