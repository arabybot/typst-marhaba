// Every address the package writes, compared with what it must be.
// The numbers are the ones Ofcom keeps free for films and books.
#import "/src/address.typ": chat-url, person

#let is(app, contact, wanted, ..args) = assert.eq(chat-url(app, contact, ..args), wanted)
#is("whatsapp", "+44 20 7946 0958", "https://wa.me/442079460958")
#is("WhatsApp", "+44 (20) 7946-0958", "https://wa.me/442079460958")
#is("whatsapp", "0044 20 7946 0958", "https://wa.me/442079460958")
#is("whatsapp", "442079460958", "https://wa.me/442079460958")
#is("whatsapp", "020 7946 0958", "https://wa.me/442079460958", country: "44")
#is("whatsapp", "020 7946 0958", "https://wa.me/442079460958", country: 44)
#is("whatsapp", "020 7946 0958", "https://wa.me/442079460958", country: "+44")
#is("whatsapp", "+44 20 7946 0958", "https://wa.me/442079460958", country: "20")
#is("whatsapp", "+٤٤ ٢٠ ٧٩٤٦ ٠٩٥٨", "https://wa.me/442079460958")
#is("whatsapp", "٠٢٠ ٧٩٤٦ ٠٩٥٨", "https://wa.me/442079460958", country: "44")
#is("whatsapp", "+۴۴ ۲۰ ۷۹۴۶ ۰۹۵۸", "https://wa.me/442079460958")
#is("whatsapp", "\u{202A}+44 20 7946 0958\u{202C}", "https://wa.me/442079460958")
#is(
  "whatsapp",
  "+442079460958",
  "https://wa.me/442079460958?text=Hello%20%231%20%26%205%25%0ABye",
  message: "Hello #1 & 5%\nBye",
)
#is(
  "whatsapp",
  "+442079460958",
  "https://wa.me/442079460958?text=%D9%85%D8%B1%D8%AD%D8%A8%D8%A7%20%F0%9F%91%8B",
  message: "مرحبا 👋",
)
#is("telegram", "@some_name", "https://t.me/some_name")
#is("telegram", "some_name", "https://t.me/some_name?text=Hi", message: "Hi")
#is("telegram", "+44 20 7946 0958", "https://t.me/+442079460958")
#is("signal", "+44 20 7946 0958", "https://signal.me/#p/+442079460958")
#is("messenger", "some.page", "https://m.me/some.page?text=Hi%20there", message: "Hi there")
#is("instagram", "@some.page", "https://ig.me/m/some.page")
#is("sms", "+44 20 7946 0958", "sms:+442079460958?body=Hi", message: "Hi")
#is("phone", "+44 20 7946 0958", "tel:+442079460958")

#assert.eq(person("whatsapp", "020 7946 0958", "44"), "+442079460958")
#assert.eq(person("telegram", "some_name", none), "@some_name")
Done
