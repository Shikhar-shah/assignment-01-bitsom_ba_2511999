## Architecture Recommendation

For a food delivery startup collecting GPS logs, customer reviews, payment transactions, and restaurant menu images, I'd go with a Data Lakehouse architecture.

A pure data warehouse doesn't work here because the data isn't all structured. Warehouses like Redshift or BigQuery in traditional mode expect everything to arrive in a defined schema. Payment transactions fit that fine, but GPS logs are semi-structured streams, customer reviews are unstructured text, and menu images are binary files. You'd either have to throw away a lot of data or build complex preprocessing pipelines before anything can even be stored. That's too much overhead for a startup moving fast.

A pure data lake avoids that problem, you can dump everything in raw form but then you lose the ability to run reliable queries on it. Without any structure or transactional guarantees, running a BI report on a data lake is slow, inconsistent, and error-prone. Data lakes also tend to turn into data swamps pretty quickly when teams are moving fast and not enforcing any conventions.

The lakehouse gives you both. You store everything in its raw format on object storage, but you layer a table format like Delta Lake on top of it. That gives you ACID transactions, schema enforcement where you need it, and the ability to run SQL queries directly, so the same storage layer that holds raw GPS logs can also serve clean aggregated tables to a Looker dashboard.

There are three specific reasons this fits the startup well. First, it handles all four data types without forcing a pre-processing step before storage. Second, the ML and analytics teams can both work from the same data without maintaining separate copies. Training a delivery ETA model and generating a weekly revenue report can both read from the same lakehouse. Third, it scales cheaply object storage is inexpensive, and the startup isn't paying for a heavyweight warehouse cluster to store data it's not actively querying.
