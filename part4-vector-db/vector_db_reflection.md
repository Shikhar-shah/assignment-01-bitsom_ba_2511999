## Vector DB Use Case

A traditional keyword search would not work well here, and I think it falls apart pretty quickly once you think about how lawyers actually search through contracts.

Keyword search matches on exact terms. If a lawyer asks "What are the termination clauses?" the system looks for rows or documents containing the words "termination" and "clauses". But in a real 500-page contract, the same concept might be written as "grounds for dissolution", "conditions for early exit", "cancellation provisions", or just tucked inside a section called "Remedies". A keyword search misses all of that. The lawyer would have to already know the exact phrasing used in the contract to find what they're looking for, which defeats the whole point of having a search system.

There's also the query side. A lawyer might ask something like "what happens if either party goes bankrupt?", that question shares almost no words with how an insolvency clause is actually written in a legal document. Keyword search has nothing to work with there.

This is exactly the problem vector databases are built to solve. The idea is to run all the contract text through an embedding model, something like sentence transformers or a legal domain model, which converts each paragraph or clause into a numerical vector that captures its meaning. These vectors get stored in something like Pinecone, Weaviate, or ChromaDB. When a lawyer types a plain English question, that question also gets embedded into a vector, and the system finds whichever stored vectors are closest to it in meaning — regardless of the specific words used.

In practice you'd pair this with an LLM in a RAG setup. The vector database retrieves the most relevant clauses and passes them to the model, which then generates a direct answer citing the right sections. That combination handles the "500 pages, plain English questions" requirement far better than any keyword approach could. For a law firm specifically, where the cost of missing a clause could be a lost case or a bad deal, the semantic accuracy that vector search provides is not a nice-to-have, it's the whole point.
