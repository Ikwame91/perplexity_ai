from fastapi import FastAPI

from pydantic_models.chat_body import ChatBody
from services.llm_service import LLMService
from services.sort_source_service import SortSourceService
from services.search_service import SearchService

app = FastAPI()
search_service = SearchService()
sort_source_services = SortSourceService()
llm_service = LLMService()


# chat
# send a query and receive a response
@app.post("/chat")
def chat_endpoint(body: ChatBody):
    # search the web and find appropriate sources
    search_results = search_service.web_search(body.query)

    # sort the sources
    sorted_results = sort_source_services.sort_sources(body.query, search_results)
    # print(sorted_results)
    # generate the response using LLm
    response = llm_service.generate_response(body.query, sorted_results)
    print(body.query)
    return response
