import google.generativeai as genai

from config import Settings

settings = Settings()


class LLMService:
    def __init__(self):
        genai.configure(api_key=settings.GEMINI_API_KEY)
        self.model = genai.GenerativeModel("gemini-2.0-flash-exp")

    def generate_response(self, query: str, search_results: list[dict]):
        filtered_results = [
            res
            for res in search_results
            if res["content"] and len(res["content"].split()) > 50
        ]
        # Source 1: <url>
        # <content>
        # Source 2: <url>
        # <content>
        context_text = "\n\n".join(
            [
                f"Source {i+1} ({result['url']}):\n{result['content'][:500]}"
                for i, result in enumerate(filtered_results)
            ]
        )

        full_prompt = f"""
            Use the following context from web search results to answer the user's query:

            Context from web search:
            {context_text}

            Query: {query}

            Please answer the query by primarily relying on the context above.
            If the context is incomplete, only then fill gaps with your general knowledge.
            When using information from the context, refer to the source (e.g., 'Source 1 states...').
            Avoid stating that the context is missing unless absolutely necessary.
            """

        try:
            response = self.model.generate_content(full_prompt, stream=True)
            for chunk in response:
                if hasattr(chunk, "text") and chunk.text.strip():
                    print(f"Chunk: {chunk.text}")
                    yield chunk.text
                else:
                    print("Empty chunk received")
        except Exception as e:
            print(f"Error generating response: {e}")
