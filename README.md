# Student December: Habit Tracking Dashboard

**An interactive R Shiny dashboard that turns a month of three students' everyday habits (caffeine, sleep and screen time) into a visual story.**

![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![Shiny](https://img.shields.io/badge/Shiny-1A162D?logo=rstudioide&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-data%20viz-orange)
![CSS](https://img.shields.io/badge/CSS-custom%20UI-1572B6?logo=css3&logoColor=white)

For the whole of December 2025, three of us logged every caffeinated drink, every night of sleep and the screen time of every app on our phones. *Student December* (*Studencki Grudzień*) is the dashboard we built to explore that data. It lets you compare people, zoom into a single day, look for weekly rhythms, and finally take a quiz on what you've learned about us.

Team project for the **Data Visualization Techniques** course at the **Warsaw University of Technology** (Data Engineering and Analysis).

> The app's interface is in **Polish**. This README is the English guide.

![Dashboard home page](screenshots/image.png)

---

## My contribution

This was a three-person project and all of us worked across the whole app. My main areas were:

**Caffeine module (data → charts → summaries)**
- Loading and cleaning the beverage log, and turning drink volumes into estimated caffeine intake (mg) for each drink type.
- **Average daily intake** bar chart. With several people selected it compares them per drink type. With one person it splits into drink variants (black / green / oolong / white tea, black / white coffee, energy drink brands), each with its own colour.
- **Time-of-day density** plot showing when caffeine is consumed, per person or per drink variant.
- Summary cards: total caffeine, average mg per person per day, and the **"daily rhythm"**, which is the dominant drink in the morning, afternoon and evening.
- The caffeine part of the per-person **Overview** cards: daily average, main caffeine source, and the weekday with the highest intake.

**Visual design and CSS (`www/style.css`)**
- The card-based **"bento" layout** used across the app: rounded white cards, soft shadows and a light-grey canvas.
- Typography: *Inter* for body text and *Outfit* for headings and display numbers.
- Pill-shaped navigation tabs with a black active state, and animated hover effects on cards and buttons.
- Custom-styled person filter checkboxes, date picker and quiz sliders, plus correct/incorrect answer indicators in the quiz, all restyled to fit the theme instead of using the Bootstrap defaults.
- Equal-height card grids so the charts and summary cards line up side by side.

---

## Features

### Home page
An introduction to the project and the three areas it covers. A *Start analysis* button leads to the charts, and clicking a person's avatar opens their overview card.

### Interactive analysis
A shared **person filter** in the sidebar and a separate **calendar date-range picker** in each topic tab. The charts adapt to what you select:
- **several people** → comparisons between people,
- **one person** → a breakdown by drink variant or app,
- **a range of days** → trends and distributions,
- **a single day** → app rankings and a "this day vs. monthly average" table.

![Analysis tabs and calendar date selection](screenshots/image-2.png)

#### Caffeine
Average daily drink volume, a time-of-day density plot, total and average caffeine, and the dominant drink for each part of the day.

![Caffeine intake for a single person, split by drink variant](screenshots/image-9.png)

![Time-of-day distribution of caffeine for a single person, by drink variant](screenshots/image-11.png)

#### Sleep
Hours of sleep per day, histograms of bedtime and wake-up time, and a radar chart of average sleep by weekday. When you pick a single day, the radar chart becomes a table comparing that night with the monthly average.

![Daily sleep duration](screenshots/image-13.png)

#### Screen time and notifications
Daily screen-time and notification trends (or the top 15 apps for a single day), word clouds of the most-used and noisiest apps, a screen-time vs. notifications scatter plot with a trend line, a ranking of apps by minutes per notification, and a weekday radar chart.

![Screen time vs. notifications](screenshots/image-22.png)

### Overview
One summary card per person that combines all three areas: average sleep, wake-up time, screen time, notifications and caffeine, plus their "no-life day", top app and biggest "attention thieves" (apps with the most minutes per notification).

![Overview cards](screenshots/image-4.png)

### Mini quiz
"How well do you know us?" Eight questions drawn at random from a question bank about our data, built with `shinyquiz`.

![Quiz](screenshots/image-6.png)

---

## Run it locally

Requires **R 4.x** (developed on R 4.5).

```bash
git clone https://github.com/weil-884/dvt-habit-dashboard.git
cd dvt-habit-dashboard
Rscript install.R                     # installs the required CRAN packages
Rscript -e "shiny::runApp('.', launch.browser = TRUE)"
```

Or open `app.R` in RStudio and click **Run App**.

---

## Project structure

```
├── app.R               # entry point: sources the modules and starts the app
├── install.R           # one-step package installation
├── R/
│   ├── global.R        # libraries, data loading, colour palettes, constants
│   ├── data_load.R     # CSV loaders and derived variables (e.g. caffeine mg)
│   ├── plots_all.R     # every chart, summary card and comparison table
│   ├── ui_main.R       # page layout (home, analysis, overview, quiz)
│   ├── ui_helpers.R    # reusable UI components (avatars, section boxes)
│   └── server_main.R   # reactive filtering and rendering
├── quiz/
│   ├── questions.R     # question bank
│   └── quiz_engine.R   # random question selection and quiz setup
├── data/               # the three datasets (CSV)
├── www/                # stylesheet and avatar images
└── screenshots/        # images used in this README
```

---

## Data

Three participants, 1–31 December 2025, all collected by hand by us. The files are UTF-8 CSVs separated by `;`, with Polish column names.

| File | Rows | One row is… |
| --- | ---: | --- |
| `data/aplikacje.csv` | 1,765 | one app on one day: minutes of use and number of notifications |
| `data/sen.csv` | 93 | one night: hours slept, bedtime and wake-up time |
| `data/kofeina.csv` | 264 | one drink: time, type, variant and volume in ml |

**Assumptions**
- Caffeine is estimated from volume with fixed values per 100 ml: coffee **40 mg**, tea **32 mg**, energy drinks **32 mg**. These are simplifications that ignore brand and brewing differences.
- "Minutes per notification" = total minutes / (notifications + 1). The +1 avoids dividing by zero.

The dashboard describes patterns. It doesn't claim any cause and effect between the habits.

---

## Tech stack

| | |
| --- | --- |
| **R + Shiny** | app logic, reactive filtering, server-side rendering |
| **ggplot2** | bar, line, density, histogram and scatter plots |
| **dplyr · tidyr · tibble · forcats · lubridate** | data wrangling and dates |
| **shinyWidgets** | calendar date-range picker |
| **fmsb** | weekday radar charts |
| **wordcloud** | app word clouds |
| **RColorBrewer · viridis · scales** | colour palettes and formatting |
| **shinyquiz** | the quiz |
| **CSS** | the custom visual design |

---

## Changes since the course submission

- Fixed caffeine timing for drinks logged without a leading zero (e.g. `7:50`). Previously, 41 of 264 drinks were dropped from the time-of-day plot and the "morning" summary.
- Added the missing legend label for white tea.
- Fixed a quiz slider whose starting position was outside its range.
- Added `install.R` and a project-structure overview.

---

## Team

- **Bartosz Ponieważ**: caffeine module, visual design and CSS
- **Emilia Olszewska**: [@olszewska-emilia](https://github.com/olszewska-emilia)
- **Kacper Piotrowski** [@KacperPiotrowski3](https://github.com/KacperPiotrowski3)

Built for the *Data Visualization Techniques* course (winter semester 2025/26) on the project theme **"Me"**, using our own everyday habits as the data.
