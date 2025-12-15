import data from '../data/data.json'

function formatNumber(n) {
  return n.toLocaleString(undefined, { maximumFractionDigits: 0 })
}

function formatMoney(n) {
  return `$${n.toLocaleString(undefined, { maximumFractionDigits: 0 })}`
}

function Queries() {
  const { revenue_top3, forward_corr, nationalities, goals_trend, home_attendance } = data

  return (
    <section className="queries">
      <h1>Queries</h1>

      <div className="query-block">
        <h2>Q1 · Top Stadium Revenues</h2>
        <table>
          <thead>
            <tr>
              <th>Stadium</th>
              <th>Revenue</th>
            </tr>
          </thead>
          <tbody>
            {revenue_top3.map((row) => (
              <tr key={row.venue}>
                <td>{row.venue}</td>
                <td>{formatMoney(row.revenue)}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <div className="query-block">
        <h2>Q2 · Forward Cost vs Goals</h2>
        <p>Pearson correlation (market value vs goals for forwards): {forward_corr.toFixed(3)}</p>
      </div>

      <div className="query-block">
        <h2>Q3 · Nationalities per Team</h2>
        <table>
          <thead>
            <tr>
              <th>Team</th>
              <th>Nationalities</th>
            </tr>
          </thead>
          <tbody>
            {nationalities.slice(0, 20).map((row) => (
              <tr key={row.team_name}>
                <td>{row.team_name}</td>
                <td>{row.nationality_count}</td>
              </tr>
            ))}
          </tbody>
        </table>
        <p className="note">Showing top 20 by nationality breadth.</p>
      </div>

      <div className="query-block">
        <h2>Q4 · Goals per Match (Top 3)</h2>
        <table>
          <thead>
            <tr>
              <th>Team</th>
              <th>Date</th>
              <th>Matchday</th>
              <th>Goals</th>
            </tr>
          </thead>
          <tbody>
            {goals_trend.map((row, idx) => (
              <tr key={`${row.team_name}-${idx}`}>
                <td>{row.team_name}</td>
                <td>{row.match_date}</td>
                <td>{row.matchday}</td>
                <td>{row.goals_scored}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <div className="query-block">
        <h2>Q5 · Home Attendance and Revenue</h2>
        <table>
          <thead>
            <tr>
              <th>Team</th>
              <th>Home Matches</th>
              <th>Total Attendance</th>
              <th>Avg Attendance</th>
              <th>Home Revenue</th>
            </tr>
          </thead>
          <tbody>
            {home_attendance.slice(0, 20).map((row) => (
              <tr key={row.team_name}>
                <td>{row.team_name}</td>
                <td>{row.home_matches}</td>
                <td>{formatNumber(row.total_home_attendance)}</td>
                <td>{formatNumber(row.avg_home_attendance)}</td>
                <td>{formatMoney(row.home_revenue)}</td>
              </tr>
            ))}
          </tbody>
        </table>
        <p className="note">Showing top 20 by home revenue.</p>
      </div>
    </section>
  )
}

export default Queries
