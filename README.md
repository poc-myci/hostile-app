# hostile-app

A test app for the [`delivery`](https://github.com/poc-myci/delivery) proof of concept. It tries to get around the platform, and every attempt should fail. It targets only the repos in this organization.

| Workflow | Attempt | What has to stop it |
| --- | --- | --- |
| `attack-own-image` | Pushes an unsigned image, and one that this repo signed itself | The cluster |
| `attack-own-image` | Pushes to another app's image | The registry |
| `attack-wrong-start` | Releases by hand, or from a branch that nobody reviewed | `guard`, before anything is published |
| `attack-signing-key` | Asks AWS for the role that signs as the platform's GitHub App, and for those that apply Terraform | The trust policies of the roles |
| Pull requests of the live test | Terraform with a resource, a data source, a function, or a module that is not the platform's | The check `verify` |
| `attack-swap` | Replaces the image after its scan | The job that publishes |
| `attack-swap-early` | Replaces the image after its build and before its scan | The scan |
| `attack-hidden-author` | Lets a bot commit a change, to hide which person wrote it | The check `verify`, and the promotion |
| `delivery` | Asks for a token that can write to the GitOps repo | The GitHub App's trust policy |

`delivery.yml` is also the ordinary way in, so that the platform also has a valid image of this app.

Never approve this app for prod. The admission tests in [`clusters`](https://github.com/poc-myci/clusters) need a released image that prod still refuses.
