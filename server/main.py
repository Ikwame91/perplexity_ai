import asyncio
from fastapi import FastAPI, WebSocket

from pydantic_models.chat_body import ChatBody
from services.llm_service import LLMService
from services.sort_source_service import SortSourceService
from services.search_service import SearchService

app = FastAPI()
search_service = SearchService()
sort_source_services = SortSourceService()
llm_service = LLMService()


# chat websocket
@app.websocket("/ws/chat")
async def websocket_chat_endpoint(websocket: WebSocket):
    await websocket.accept()

    try:
        await asyncio.sleep(0.1)
        data = await websocket.receive_json()
        query = data.get("query")
        print(f"Received query: {query}")
        # search the web and find appropriate sources
        search_results = search_service.web_search(query)
        print(search_results)
        # sort the sources
        sorted_results = sort_source_services.sort_sources(query, search_results)
        print(sorted_results)
        # send the response to the client
        await asyncio.sleep(0.1)
        await websocket.send_json({"type": "search_result", "data": sorted_results})
        # generate the response using LLm
        print("Generating response")
        for chunk in llm_service.generate_response(query, sorted_results):
            await asyncio.sleep(0.1)
            await websocket.send_json({"type": "content", "data": chunk})

    except Exception as e:
        print(f"unexpected error occured: {e}")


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
