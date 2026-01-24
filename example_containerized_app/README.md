# Example for Containerization
- This little example shows how to containerize an arbitrary bash script.
- It contains
    - a bash script (could also be some other kind of application),
    - a Dockerfile
    - and a .dockerignore file

## The bash Script
The contained bash script in this example is the application, which will be containerized.

## The Dockerfile
This pattern works for most shell-based applications:

1.) Start with Ubuntu (or another base)
2.) Install system packages you need
3.) Copy your scripts
4.) Make them executable
5.) Set the default command

## The .dockerfile
To avoid copying unnessary or secret files by accident into the built container, a '.dockerignore'-file can be used.

## Steps for Building and Running the Container
- Build the image: `docker build -t greetings:1.0.0`
- Run the container: `docker run greetings:1.0.0`
- Run with setting environment variables: `docker run -e GREETING=Hi NAME=Docker greetings:1.0.0`
- Tag the image: `docker tag backup:1.0.0 ghcr.io/yourusername/greetings:1.0.0`
- Push to github registry: `docker push ghcr.io/yourusername/greetings:1.0.0`

