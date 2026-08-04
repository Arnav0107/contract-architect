import os
from pathlib import Path
from langchain_core.documents import Document
from langchain_text_splitters import RecursiveCharacterTextSplitter
from langchain_huggingface import HuggingFaceEmbeddings
from langchain_community.vectorstores import FAISS

CORPUS_DIR = Path("data/corpus")
INDEX_DIR = Path("data/faiss_index")
SKIP_FILES = {"SOURCES.md"}

def load_corpus():
    docs = []
    for filepath in sorted(CORPUS_DIR.iterdir()):
        if filepath.name in SKIP_FILES or not filepath.is_file():
            continue
        text = filepath.read_text(encoding="utf-8")
        docs.append(Document(
            page_content=text,
            metadata={"source": filepath.name}
        ))
    return docs

def main():
    print("Loading corpus...")
    raw_docs = load_corpus()
    print(f"Loaded {len(raw_docs)} files: {[d.metadata['source'] for d in raw_docs]}")

    print("Chunking...")
    splitter = RecursiveCharacterTextSplitter(
        chunk_size=800,
        chunk_overlap=100,
        separators=["\n\n", "\n", " ", ""]
    )
    chunks = splitter.split_documents(raw_docs)
    print(f"Created {len(chunks)} chunks")

    print("Loading embedding model (all-MiniLM-L6-v2)...")
    embeddings = HuggingFaceEmbeddi ngs(model_name="sentence-transformers/all-MiniLM-L6-v2")

    print("Building FAISS index...")
    vectorstore = FAISS.from_documents(chunks, embeddings)
    vectorstore.save_local(str(INDEX_DIR))
    print(f"Saved FAISS index to {INDEX_DIR}")

if __name__ == "__main__":
    main()
