from typing import List
from sentence_transformers import SentenceTransformer
import numpy as np


class SortSourceService:
    def __init__(self):
        self.embedding_model = SentenceTransformer("all-MiniLM-L6-v2")
        # based on the search result we are going to do the similarity check

    def sort_sources(self, query: str, search_results: List[dict]):
        try:
            relevant_docs = []
            query_embedding = self.embedding_model.encode(query)

            for res in search_results:
                if res["content"]:
                    res_embedding = self.embedding_model.encode(res["content"])

                    similarity =float( np.dot(query_embedding, res_embedding) / (
                        np.linalg.norm(query_embedding) * np.linalg.norm(res_embedding)
                    ))
                    # print(similarity)
                else:
                    print("Skipping result with empty content")

                    res["relevance_score"] = similarity
                    if similarity > 0.3:
                        relevant_docs.append(res)
            return sorted(relevant_docs, key=lambda x: x["relevance_score"],reverse=True)
        except Exception as e:
            print("Error in sorting sources", e)

# similarity search -- how much the query relates and the search results have in similarity
# embedding and vectorization
# higer dimensional matrix--
# [0.5,5,3,5,3,]
# sentence transformers pre-trained models
