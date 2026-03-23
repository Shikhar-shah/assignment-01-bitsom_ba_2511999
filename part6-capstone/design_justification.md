## Storage Systems

The architecture diagram shows four data sources at the top — EHR System, Clinical Notes, ICU Devices, and Transactions. Each of these feeds into a different storage system based on what kind of data it is and how it will be used.

The EHR System and Transactions data flows into PostgreSQL for day-to-day operations like storing patient records, appointments, and billing. PostgreSQL is a relational database which is good for structured data that needs to be accurate and consistent at all times. This also connects to Snowflake through the Airflow + dbt ETL pipeline, which transforms and loads the data for analytical use like monthly reporting and ML model training.

Clinical Notes are unstructured text — doctor's observations, discharge summaries, etc. These get embedded into vectors and stored in Pinecone, which is a vector database. This is specifically used for Goal 2, where doctors want to search patient history using plain English. The LLM + RAG system at the output layer reads from Pinecone to answer those queries.

ICU Devices produce continuous real-time data like heart rate and blood pressure. This is streamed through Kafka and stored in InfluxDB, which is a time-series database built to handle high-frequency writes. The Real-time Alerts output reads from this layer to detect anomalies and trigger alerts instantly.

Snowflake acts as the central data warehouse (OLAP layer). The Airflow + dbt ETL pipeline loads cleaned data from PostgreSQL into Snowflake. Snowflake then feeds both the ML Model for readmission risk prediction and the Tableau dashboard for management reports.

## OLTP vs OLAP Boundary

Looking at the architecture diagram, the OLTP boundary includes everything in the middle storage row that handles live data — PostgreSQL, Kafka, and InfluxDB. These systems are used by doctors, nurses, and ICU monitors in real time. They need to be fast and always available.

The OLAP boundary starts at the Airflow + dbt ETL pipeline shown in the diagram. This pipeline runs on a schedule and moves data from PostgreSQL into Snowflake. Once the data is in Snowflake it is used only for analysis — training the ML model and generating Tableau reports. These two sides are kept separate so that heavy analytical queries don't slow down the systems that clinical staff are actively using.

## Trade-offs

The main trade-off in this design is that the ETL pipeline introduces a delay. Since Airflow + dbt runs on a scheduled basis, the data in Snowflake can be several hours old. This is fine for monthly management reports in Tableau, but it could be a problem for the ML model predicting readmission risk if a patient is admitted and discharged quickly within the same day.

To reduce this delay for critical tables like admissions and discharge events, a CDC (Change Data Capture) tool like Debezium can be added. This would stream changes from PostgreSQL into Snowflake in near real-time, reducing the lag from hours to just a few minutes for those specific tables. The rest of the data can still follow the regular batch schedule, keeping the system simple while solving the most important timing issue.
