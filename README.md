# Container-Arch-Linux

The repository holds the dockerfile definition of the image using `Arch-Linx` as its base image

- Image tag used : `base-20250223.0.312761`
- Note : `Arch-Linux` has a `rolling release` format for packages that are installed through `pacman`
- __Reference__ - [Docker Hub : Arch Linux](https://hub.docker.com/_/archlinux/)
- __Reference__ - [AUR package list](https://aur.archlinux.org/packages)

## Packages available in the image

| Packages |    Version    |
| -------: | :-----------: |
|      gcc | `LTS` - `AUR` |
|    conan | `LTS` - `PIP` |
|    cmake | `LTS` - `AUR` |
|      git | `LTS` - `AUR` |
|    ninja | `LTS` - `AUR` |
|  openssh | `LTS` - `AUR` |
|  openssl | `LTS` - `AUR` |
|   python | `LTS` - `AUR` |
|     curl | `LTS` - `AUR` |

## Build information - User configuration

- __Reference__ - [Docker Build : Secret mounts](https://docs.docker.com/build/building/secrets/#secret-mounts)
- `Username` and `User Credentials` are passed as a secret to the image during build and are thus not baked into the image.
- For local builds the credentials can be during the build stage as follows

  - For username : Pass the username as a build argument

  ```bash
  --build-arg CONTAINER_USER=<username>
  ```

  - For password : Set an environment variable in your shell session and pass that environment variable as a secret

    - Environment variable - `Windows Powershell`

    ```powershell
    $env:PASSWORD="<password>"
    ```

    - Environment variable - `Unix`

    ```bash
    export PASSWORD="<password>"
    ```

    - Passing password at build time

    ```bash
    --secret id=USER_PASSWORD,env=PASSWORD
    ```

  - Complete build command

  ```bash
  docker build --build-arg CONTAINER_USER=<username> --secret id=USER_PASSWORD,env=PASSWORD -t <IMAGE_TAG> .
  ```
