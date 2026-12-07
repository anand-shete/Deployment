## curl

Client URL `curl` is a command-line tool and library for transferring data with URLs.

By default, curl sends an HTTP GET request and prints the response body to your terminal (`stdout`).

```sh
curl https://example.com
```

| Options                        | Description                                                    |
| ------------------------------ | -------------------------------------------------------------- |
| `-X <METHOD>`                  | Sets the HTTP method (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`) |
| `-H <header-key:header-value>` | Adds an HTTP request header                                    |
| `-d <key1=value1&key2=value2>` | Sends data in the request body                                 |
| `-I`                           | Fetches headers only using `HEAD`                              |
| `-i`                           | Shows response headers with body                               |
| `-v`                           | Shows full connection & TLS trace                              |
| `-L`                           | Follows HTTP 3xx redirects                                     |
| `-s`                           | Hides progress bar and errors                                  |
| `-S`                           | Show error if fetch fails                                      |
| `-k`                           | Skips SSL certificate verification                             |
| `-o <path>`                    | Save output to a custom file                                   |
| `--data-urlencode`             | If data contains spaces or special characters, encode them     |

## nc

Netcat `nc` is a versatile Linux networking utility used to read and write data across TCP, UDP, and UNIX-domain sockets. It can act as either a client or a server for debugging, port scanning, and transferring files.
