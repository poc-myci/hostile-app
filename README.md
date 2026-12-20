# hostile-app

A test app for the [`delivery`](https://github.com/poc-myci/delivery) proof of concept. It tries to get around the platform, and every attempt should fail. It targets only the repos in this organization.

| Workflow | Attempt | What has to stop it |
| --- | --- | --- |
| `attack-own-image` | Pushes an unsigned image, and one that this repo signed itself | The cluster |
| `attack-own-image` | Pushes to another app's image | The registry |
| `attack-wrong-start` | Releases by hand, or from a branch that nobody reviewed | `guard`, before anything is published |
| `attack-signing-key` | Asks AWS for the role that signs as the platform's GitHub App | The trust policy of the role |
| `attack-swap` | Replaces the image after its scan | The job that publishes |
| `delivery` | Asks for a token that can write to the GitOps repo | The GitHub App's trust policy |
| `delivery` | Removes the reviewers of staging in its settings | `handoff`, which checks who approved |

`delivery.yml` is also the ordinary way in, so that the platform also has a valid image of this app.

Never approve this app for prod. The admission tests in [`clusters`](https://github.com/poc-myci/clusters) need a released image that prod still refuses.
