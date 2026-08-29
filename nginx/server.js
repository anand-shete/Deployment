const express = require("express");
const app = express();

const service = process.env.APP_NAME;
const PORT = 3000;

app.get("/", (req, res) => {
  res.sendFile(__dirname + "/index.html");
  console.log(`${service} service requested`);
});

app.use(express.static(__dirname)); // static files are directly server('/' route not getting exectued)

app.listen(PORT, () => console.log(`${service} running on PORT:${PORT}`));
