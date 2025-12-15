function About() {
  return (
    <section>
      <h1>About</h1>
      <p>
        The app showcases a normalized MySQL model for the 2021/22 Champions League season. It covers
        seasons, teams, stadiums, fixtures, players/contracts, synthesized match events (for
        goals/assists), and standings. Revenue uses attendance times an assumed ticket price because
        price data is not in the sources. Scorer data was not provided, so goals/assists are
        synthesized per match while preserving team totals.
      </p>
      <p>
        Upstream, public match and stadium CSVs were ingested and standardized; player rosters,
        nationalities, and market values came from public player data. Club names were normalized to
        align across sources. This frontend uses static JSON exports of the five main answers so it
        can run as a static site. If you prefer live data, swap the JSON loader for REST/GraphQL
        endpoints.
      </p>
      <p>
        Deployment target: a static React build (Vite) suitable for GitHub Pages. Add your own
        branding, charts, or API wiring as needed.
      </p>
    </section>
  )
}

export default About
