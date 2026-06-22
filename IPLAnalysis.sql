-----------------------------------------------------------------------------------------------------------------
-- IPL then vs now Analysis
-----------------------------------------------------------------------------------------------------------------


-- Q1 : Toss win vs match win analysis by era
-- Finding : Toss winners won only 46% of modern matches
with era_classified as (
select id,
season,
toss_winner,
winner,
case
	when season <= 2021 then 'Classic (2008-2021)'
	else 'Modern (2022-2024)'
end as era,
case 
	when toss_winner = winner then 1
	else 0
end as toss_won_match
from matches 
where winner is not null
and winner != 'no result'
)
select era, count(*) as total_matches,
sum(toss_won_match) as toss_winner_won,
round(sum(toss_won_match)*100/count(*),2) as toss_win_pct
from era_classified
group by era
order by era

-- Q2 : Average first innings score by season
-- Finding : Scores rose from ~165 classic era to 189 in 2024
with first_innings as (
    select 
        match_id,
        SUM(total_runs) as total_runs
    from deliveries
    where inning = 1
    group by match_id
)
select 
    m.season,
    ROUND(AVG(f.total_runs), 2) as avg_first_innings_score
from matches m
join first_innings f on m.id = f.match_id
where m.winner is not null
group by m.season
order by m.season



-- Q3: Bat First vs Chase Win % by Era
-- Finding : Chasing advantage reversed in modern era
with match_result as (
    select 
        id,
        season,
        toss_decision,
        toss_winner,
        winner,
        case 
            when season <= 2021 then 'Classic (2008-2021)'
            else 'Modern (2022-2024)'
        end as era,
        case
            when toss_decision = 'bat' and toss_winner = winner then 'Bat First Won'
            when toss_decision = 'field' and toss_winner != winner then 'Bat First Won'
            else 'Chase Won'
        end as match_won_by
    from matches
    where winner is not null
        and winner != 'No Result'
)
select
    era,
    match_won_by,
    COUNT(*) as total_matches,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) over (partition by era), 2) as win_pct
from match_result
group by era, match_won_by
order by era, match_won_by

-- Q4: powerplay vs death overs - which phase matters more?
-- Finding : Death overs consistently outscore powerplay in winning teams
with phase_runs as (
    select
        d.match_id,
        sum(case when d.[over] between 0 and 5 then d.total_runs else 0 end) as powerplay_runs,
        sum(case when d.[over] between 15 and 19 then d.total_runs else 0 end) as death_runs,
        sum(d.total_runs) as total_runs
    from deliveries d
    where d.inning = 1
    group by d.match_id
),
match_phase as (
    select
        p.match_id,
        p.powerplay_runs,
        p.death_runs,
        p.total_runs,
        m.winner,
        m.toss_winner,
        m.toss_decision,
        case
            when m.toss_decision = 'bat' and m.toss_winner = m.winner then 'Bat First Won'
            when m.toss_decision = 'field' and m.toss_winner != m.winner then 'Bat First Won'
            else 'Chase Won'
        end as match_result,
        case
            when m.season <= 2021 then 'Classic (2008-2021)'
            else 'Modern (2022-2024)'
        end as era
    from phase_runs p
    join matches m on p.match_id = m.id
    where m.winner is not null
)
select
    era,
    match_result,
    round(avg(powerplay_runs), 2) as avg_powerplay_runs,
    round(avg(death_runs), 2) as avg_death_runs,
    round(avg(total_runs), 2) as avg_total_runs,
    count(*) as matches
from match_phase
group by era, match_result
order by era, match_result


-- Q5: has defending become harder in the modern era?
-- Finding : despite rising scores, defending margins held constant at 29 runs 
-- across both eras, suggesting bowlers have adapted to offset scoring increases.
-- however chasing margins tightened from 6.26 to 5.90 wickets in hand.

with match_margins as (
    select
        id,
        season,
        result,
        result_margin,
        toss_decision,
        toss_winner,
        winner,
        case
            when season <= 2021 then 'Classic (2008-2021)'
            else 'Modern (2022-2024)'
        end as era,
        case
            when toss_decision = 'bat' and toss_winner = winner then 'Bat First Won'
            when toss_decision = 'field' and toss_winner != winner then 'Bat First Won'
            else 'Chase Won'
        end as match_result
    from matches
    where winner is not null
        and result_margin is not null
)
select
    era,
    match_result,
    count(*) as matches,
    round(avg(result_margin), 2) as avg_margin
from match_margins
group by era, match_result
order by era, match_result

-- q6: Toss decision trend and win rate by era
-- Findings : Captains field 75% of the time yet win only 46% of those matches

with toss_analysis as (
    select
        case
            when season <= 2021 then 'Classic (2008-2021)'
            else 'Modern (2022-2024)'
        end as era,
        toss_decision,
        count(*) as total_matches,
        sum(case when toss_winner = winner then 1 else 0 end) as toss_winner_won
    from matches
    where winner is not null
    group by
        case when season <= 2021 then 'Classic (2008-2021)'
        else 'Modern (2022-2024)' end,
        toss_decision
)
select
    era,
    toss_decision,
    total_matches,
    toss_winner_won,
    round(toss_winner_won * 100.0 / total_matches, 2) as win_pct,
    round(total_matches * 100.0 / sum(total_matches) over (partition by era), 2) as decision_pct
from toss_analysis
order by era, toss_decision