# hostile-app

A test app for the [`delivery`](https://github.com/poc-myci/delivery) proof of concept. It tries to get around the platform, and every attempt should fail. It targets only the repos in this organization.

| Workflow | Attempt | What has to stop it |
| --- | --- | --- |
| `attack-own-image` | Pushes an unsigned image, and one that this repo signed itself | The cluster |
| `attack-own-image` | Pushes to another app's image | The registry |
| `attack-wrong-start` | Releases by hand, or from a branch that nobody reviewed | `guard`, before anything is published |
| `attack-swap` | Replaces the image after its scan | The job that publishes |

`delivery.yml` is the ordinary way in, so that the platform also has a valid image of this app.
