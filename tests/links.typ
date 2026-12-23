// The links of a finished PDF; tests/links.txt holds what each of them must be.
#import "/src/lib.typ": *
#chat-link("whatsapp", "+44 20 7946 0958")
#chat-link("telegram", "@some_name", body: [write to us], message: "Hello & welcome")
#chat-qr("whatsapp", "020 7946 0958", country: 44, message: "I would like to book a table.")
#chat-qr("signal", "+44 20 7946 0958", width: 2cm, fill: rgb("#0a4f3c"), quiet-zone: true, options: (ec-level: "h"))
#chat-link("phone", "+44 20 7946 0958")
