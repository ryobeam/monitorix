# Monitorix on Docker

This project allows you to easily start and run **Monitorix** in a Docker container.

## 🚀 Quick Start

To start Monitorix, simply clone the repository and run `docker compose up -d`.

1.  **Clone the Repository:**

    ```bash
    git clone https://github.com/ryobeam/monitorix.git
    cd your-repo-name
    ```

2.  **Start the Containers:**

    ```bash
    docker compose up -d
    ```

Once the container is running, you can access the Monitorix web interface by default at `http://localhost:18080/monitorix`.

## ⚙️ Configuration

Monitorix configuration files should be placed in the following directory:

## Access

http://{IP Address}:18080/monitorix

**Monitorix is absolutely necessary as the last step.**

### Adding Custom Configuration Files

* Place your custom configuration files (e.g., `custom.conf`) inside the **`conf.d/`** directory.
* These files will be automatically included in the Monitorix configuration directory upon container startup.

### Changing the Access Port

To change the access port for the Monitorix web interface, edit the following file:

1.  Open **`conf.d/10-httpd.conf`**.
2.  Find the following line and change `18080` to your desired port number:

    ```ini
    port = 18080 
    ```

    *Example: To change it to 8080*
    ```ini
    port = 8080 
    ```

3.  After changing the configuration, restart the container:

    ```bash
    docker compose down
    docker compose up -d
    ```

---

