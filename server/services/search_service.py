from config import Settings
from tavily import TavilyClient
import trafilatura

settings = Settings()
tavily_client = TavilyClient(api_key=settings.TAVILY_API_KEY)


class SearchService:
    def web_search(self, query: str):
        try:
            results = []
            response = tavily_client.search(query, max_results=10)
            search_results = response.get("results", [])

            for result in search_results:
                # getting the entire content of the webpage to give to gemeni
                download = trafilatura.fetch_url(result.get("url"))  # main content
                content = trafilatura.extract(download, include_comments=False)
                if content:
                    results.append(
                        {
                            "title": result.get("title", ""),
                            "url": result.get("url", ""),
                            "content": content or "",
                            # adding url and title displaying stuff on the internet we are going to add the sources becaus they give additional context to gemeni
                        }
                    )
            return results
        except Exception as e:
            print("Error in web search", e)
