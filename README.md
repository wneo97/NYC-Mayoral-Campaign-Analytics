# NYC Quality of Life Dashboard : Data-Driven Mayoral Campaign Strategy

📌 **Project Overview**

This project analyses New York City's quality of life datasets to identify key pain points and opportunities for a mayoral candidate's election campaign. 

By examining service requests, traffic safety, and environmental quality across all five boroughs, this analysis uncovers the pressing issues facing New Yorkers — and provides a data-driven framework for:

- **Identifying** systemic problems in city services
- **Highlighting** the ineffectiveness of current policies under existing leadership  
- **Proposing** targeted solutions that resonate with what New Yorkers actually need

I used:

- **Big Query Public Datasets** for NYC complaint, collision, and environmental datasets
- **GCP (Big Query and Looker Studio)** to surface trends, hotspots, and service gaps

---

## 🎯 Problem Statement

**Scenario:** A mayoral candidate needs to craft a campaign platform grounded in real data about New Yorkers' daily struggles.

**Key questions:**

- What are the most urgent complaints from residents?
- Which city agencies are failing to deliver timely responses?
- Where are the traffic safety blackspots?
- How do quality of life issues vary by borough?
- What policy gaps can the candidate exploit to differentiate from incumbent leadership?

---

## 📊 Dashboard Pages

### 1️⃣ **NYC Service Request Performance**

**Filters:** Year, Month, Quarter, Borough, Complaint Type

**Key Metrics:**
- Total Complaints: **250K** (March 2021) | **+70.2K YoY**
- Average Resolution Time: **7.3 days** | **-5.5 days YoY improvement**
- Complaint Resolution Rate: **96.9%** | **-0.8% YoY decline**
- Unresolved Complaints: **8K** | **+4K YoY increase**

**Visualisations:**
- NYC Complaint Heatmap — geographic concentration of issues
- Quarterly Complaint Trends per 1,000 Residents by Borough
- Top 5 Complaint Types by Borough (stacked bar chart)
  - Heat/Hot Water, Noise - Residential, Illegal Parking, Request Large Bulky Item Collection, Blocked Driveway
- Top Complaint Types: Volume vs Resolution Time (dual-axis chart)

**Campaign Insights:**
- **Pain Point:** Despite faster average resolution times, unresolved complaints are rising — suggesting system strain
- **Geographic Disparity:** Some boroughs experience far higher complaint densities than others
- **Policy Angle:** "My opponent brags about speed, but 4,000 more New Yorkers are left waiting. We need accountability, not just averages."

---

### 2️⃣ **Service Responsiveness Analysis**

**Filters:** Year, Month, Service Request Type

**Key Metrics:**
- Total Service Requests: **233,449** (February 2022)

**Complaint Resolution Performance by Time Range:**
- < 7 Days: **189K requests** ✅
- 7–30 Days: **26.7K requests**
- 31–90 Days: **15.6K requests** ⚠️
- \> 90 Days: **2.6K requests** 🚨

**Service Request Volume by Agency:**
- Department of Sanitation: **61.8K**
- Dept of Housing Preservation & Development: **37.9K**
- Operations Unit - Dept of Homeless Services: **28 requests**
- Dept of Environmental Protection: **11.6K**
- Dept of Information Technology: **7 requests**

**Top 5 Slowest Agencies by Avg Resolution Time:**
1. Economic Development Corporation: **33 days**
2. Department of Buildings: **22 days**
3. Taxi & Limousine Commission: **22 days**
4. Dept of Parks & Recreation: **19 days**
5. Dept of Housing Preservation & Development: **12 days**

**Campaign Insights:**
- **Systemic Failure:** Economic Development Corp takes 33 days on average — nearly 5x the city average
- **Housing Crisis Tie-In:** HPD handles the 2nd highest volume BUT is also among the slowest responders
- **Policy Angle:** "When your heat breaks in winter, you can't wait 12 days. I'll hold agencies accountable with public performance scorecards and consequences for delays."

---

### 3️⃣ **Traffic Safety Overview**

**Filters:** Year, Borough, Factor, Incident Type

**Key Metrics (2016 baseline):**
- Total Collisions: **154K** | **-5.5% YoY**
- Total Injuries: **38K** | **+0.2% YoY** 🚨
- Total Fatalities: **125** | **-29.8% YoY** ✅
- Pedestrian Injuries: **9K** | **-1.4% YoY**
- Cyclist Injuries: **4K** | **-5.1% YoY**

**Collision Statistics by Borough:**

| Borough | Collisions | Fatalities | Injuries |
|---------|-----------|------------|----------|
| Brooklyn | 48K | 32 | 13.4K |
| Queens | 42K | 32 | 10.9K |
| Manhattan | 37K | 33 | 6.2K |
| Bronx | 22K | 19 | 6K |
| Staten Island | 7K | 9 | 1.5K |

**Top Accident Factors by Borough:**
- Driver Inattention/Distraction
- Failure to Yield Right-of-Way  
- Backing Unsafely

**Visualisations:**
- Collision Heatmap — shows dangerous intersections/corridors
- Accident Factors by Borough (grouped bar chart)

**Campaign Insights:**
- **Troubling Trend:** Collisions down, but injuries are FLAT/UP — suggests crashes are more severe
- **Brooklyn/Queens Crisis:** Combined 90K collisions — these boroughs need immediate Vision Zero 2.0
- **Distracted Driving Epidemic:** Leading cause across all boroughs — enforcement is clearly inadequate
- **Policy Angle:** "Vision Zero isn't working. Injuries aren't declining. I'll expand automated enforcement, redesign the 50 deadliest intersections, and crack down on distracted driving with real consequences."

---

### 4️⃣ **Environmental Quality & Green Spaces Analysis**

**Filters:** Borough, Health Category

**Key Metrics:**
- Total Tree Count: **684K**
- Trees per 1,000 Residents (Citywide): **96**

**Trees per 1,000 Residents by Borough:**
- Staten Island: **212** 🌳 (2.2x city average)
- Queens: **104**
- Brooklyn: **65**
- Bronx: **58**
- Manhattan: **39** 🚨 (41% of city average)

**Tree Health Distribution by Borough:**
- Categories: Good, Fair, Poor, Stump/Dead

**Environmental Equity Gaps:**
- Tree Problem Rate: **32%**
- Sidewalk Damage Rate: **26%**

**Visualisations:**
- Trees per 1,000 Residents (bar chart with citywide average line)
- Tree Health by Borough (stacked 100% bar chart)
- Unhealthy Trees Heatmap — geographic distribution of tree problems

**Campaign Insights:**
- **Environmental Injustice:** Manhattan has 60% fewer trees per capita than the citywide average — and it's the densest, hottest borough
- **Quality of Life Impact:** 1 in 3 trees has problems; 1 in 4 sidewalks are damaged by roots — neglect is visible
- **Health Equity Angle:** Low tree coverage = urban heat islands = higher asthma, heat stress in working-class neighborhoods
- **Policy Angle:** "Green spaces aren't a luxury — they're public health infrastructure. I'll plant 100K trees in underserved neighbourhoods and fix sidewalks so every New Yorker can breathe easier."

---

## 🔑 Key Takeaways

### For the Mayoral Candidate:

1. **Service Delivery is Breaking Down**
   - Unresolved complaints are rising even as averages improve
   - Slowest agencies (EDC, Buildings, HPD) need leadership overhaul
   - **Message:** "City Hall is cooking the books with averages while thousands wait months for basic services."

2. **Traffic Safety Progress Has Stalled**
   - Injuries aren't declining despite fewer crashes
   - Distracted driving is a systemic, unenforced epidemic
   - Brooklyn/Queens bear a disproportionate burden
   - **Message:** "Vision Zero was supposed to end traffic deaths. It's failing. We need enforcement with teeth, not press releases."

3. **Environmental Inequality is Stark**
   - Manhattan has 60% fewer trees per resident than the citywide average
   - 32% of trees are unhealthy/dead — visible neighbourhood neglect
   - **Message:** "Every neighbourhood deserves shade, clean air, and safe sidewalks. The current mayor has abandoned environmental justice."

4. **Geographic Disparities Demand Targeted Solutions**
   - One-size-fits-all policies ignore borough-specific pain points
   - Data shows where to focus resources for maximum voter impact
   - **Message:** "I'll govern with a dashboard, not a press team. Transparency, accountability, and borough equity."

---

## ⚙️ Tech Stack

- **Data Source:** Google Big Query: NYC Data (311 Service Requests, NYPD MV Collisions, Tree Census)
- **Visualisation:** Looker Studio (filter-enabled, interactive heatmaps)
- **Analysis Framework:** Temporal trends, geographic clustering, agency performance benchmarking

---

## 🚀 Campaign Application Framework

### How to Use This Data:

1. **Identify Pain Points** — Let New Yorkers see their complaints mapped and quantified
2. **Contrast Leadership** — Show how metrics are worsening under the current administration
3. **Propose Solutions** — Use geographic hotspots to target infrastructure, enforcement and greening investments
4. **Build Trust** — Commit to publishing this dashboard monthly if elected — radical transparency

### Sample Campaign Messaging:

> *"The current mayor says response times are down. But unresolved complaints are up 4,000. The Economic Development Corporation takes 33 days to respond. Housing Preservation takes 12 days — while families freeze without heat.*
>
> *Vision Zero? Traffic injuries haven't budged. Manhattan has 60% fewer trees than it should. And every New Yorker can see it — broken sidewalks, dead trees, dangerous intersections.*
>
> *I won't govern by press release. I'll govern by dashboard. Every agency, every borough, every month — transparent, accountable, and measured. Because New Yorkers deserve a city that works."*

---

## 👤 Author

**Analysis by Neo Wayne**  
Data-driven campaign strategy | NYC Open Data | Policy + Performance Analytics

🔗 [LinkedIn](https://www.linkedin.com/in/wayneneo/) 
