# URL Shortener Deployment


Proof for the tests are in the different text files. Each test has its own file with the content within that was copied and then pasted to the file.

SSH keys, ip addresses, and passwords are not provided for the sake of privacy.

## Docker: Build and Run

First you should clone the repository.

To build the image use the command:
docker build -t url-shortener .

To run the container use the command:
docker run -d --name url-shortener -p 3000:3000 url-shortener

## Ansible Configuration

To run the docker build and run commands you need to install the required `community.docker` collection via the command:
ansible-galaxy collection install community.docker

Configure `inventory.ini` with your VM's external IP:
[webservers]
<VM_EXTERNAL_IP>

## Execute the Playbook

Add, commit, and push all changes to GitHub.
Next you need SSH into the VM and then run the command (make sure your first VM has ansible installed already):

ansible-playbook -i inventory.ini deploy.yml

For this to work make sure that the SSH key to bind the VM has absolutely NO password because ansible is unable to write the SSH key.

## Verify with `curl`

Next you need SSH into the VM and run the following five tests:

1. curl -i http://localhost:3000/

Expected Result:
An HTTP '200 OK' response
HTML conbtaining the application's frontend

2. curl -i -X POST http://localhost:3000/api/shorten \
  -H 'Content-Type: application/json' \
  -d '{"url":"https://example.com"}'

Expected result:
HTTP `201 Created` when submitting a URL that has not been
shortened previously. Your generated identifier and base URL may differ from the example.

3. curl -i -X POST http://localhost:3000/api/shorten \
  -H 'Content-Type: application/json' \
  -d '{"url":"https://example.com"}'

Expected result:
- HTTP `200 OK`.
- The same shortened URL returned by the previous request.
- The `existing` property is `true`.

4. curl -i http://localhost:3000/<id> | replace `<id>` with the ID from Test 2

Expected response headers:
```http
HTTP/1.1 302 Found
Location: https://example.com/
```
The `Location` header identifies the website to which the application redirects
users. You do not need to follow the redirect to verify it.

5. curl -i -X POST http://localhost:3000/api/shorten \
  -H 'Content-Type: application/json' \

Expected result:
HTTP `400 Bad Request` and a JSON error message.

## LLM Usage Disclosure

Claude `deploy.yml` and to help troubleshoot setup errors.

