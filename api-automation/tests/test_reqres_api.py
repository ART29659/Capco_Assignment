import requests

BASE_URL = "https://jsonplaceholder.typicode.com"


def test_get_posts_success():
    response = requests.get(f"{BASE_URL}/posts")

    assert response.status_code == 200

    body = response.json()
    assert isinstance(body, list)
    assert len(body) > 0
    assert "userId" in body[0]


def test_create_post_success():
    payload = {
        "title": "foo",
        "body": "bar",
        "userId": 1
    }

    response = requests.post(f"{BASE_URL}/posts", json=payload)

    assert response.status_code == 201

    body = response.json()
    assert body["title"] == "foo"
    assert body["body"] == "bar"
    assert body["userId"] == 1

def test_create_and_get_post():
    # Step 1: Create post
    payload = {
        "title": "chained title",
        "body": "chained body",
        "userId": 1
    }

    create_response = requests.post(f"{BASE_URL}/posts", json=payload)
    assert create_response.status_code == 201

    post_id = create_response.json()["id"]

    get_response = requests.get(f"{BASE_URL}/posts/{post_id}")

    # JSONPlaceholder does not persist data
    assert get_response.status_code == 404

def test_get_post_not_found():
    response = requests.get(f"{BASE_URL}/posts/0")

    assert response.status_code == 404