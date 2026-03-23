## Database Recommendation

I will choose MySQL for healthcare startup, at least for the core patient management system. Healthcare deals with medication records, treatment histories, prescriptions, stuff where a half written transaction can cause tragedy. MySQL guarantees that if a write fails halfway through, the whole thing rolls back cleanly. You never end up with a patient record that shows a medication was updated but the dosage wasn't, or vice versa. MongoDB works on a BASE model (basically available, soft state, eventually consistent) which is fine for a lot of applications but not when a doctor is checking a patient's allergy list before prescribing something.

From a CAP theorem , MySQL sits in the CP camp, it prioritizes consistency and partition tolerance over availability. For medical records, that's exactly what you want.

There's also the schema side of it. Patient data isn't that unpredictable — appointments, diagnoses, prescriptions, billing all have well understood structures that map cleanly to relational tables. MongoDB's schema flexibility is a selling point when your data shapes vary a lot, but for this use case it's not really needed, and it removes the structured query capabilities that make reporting and compliance audits straightforward.

Now, would the answer change if they added a fraud detection module? Yes, probably. Fraud detection is a different kind of problem, you're looking at patterns across large volumes of behavioral data (login times, transaction amounts) and you need to run that analysis fast. That workload is more analytical than transactional, tolerates eventual consistency, and benefits from horizontal scaling. MongoDB handles this better.

The practical recommendation would be a hybrid — MySQL for the patient management core where ACID matters, and a separate analytical store for fraud detection. Two systems doing what they're each good at.
