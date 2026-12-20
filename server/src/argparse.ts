import { parseArgs } from "node:util";

const PARAM_MESSAGE =
  "required params: port, static-dir, fb-secrets-file, server";

export default function argParse() {
  const { values } = parseArgs({
    options: {
      "port": { type: "string" },
      "static-dir": { type: "string" },
      "fb-secrets-file": { type: "string" },
      "server": { type: "string" },
    },
  });
  const portStr = values["port"];
  // TODO validate these are real directories
  const staticDir = values["static-dir"];
  const secretServiceAccountPath = values["fb-secrets-file"];
  const serverIp = values["server"];

  if (!portStr || !staticDir || !secretServiceAccountPath || !serverIp) {
    console.error(PARAM_MESSAGE);
    process.exit(1);
  }

  const port = Number(portStr);
  if (!Number.isInteger(port)) {
    console.error(PARAM_MESSAGE);
    console.error("port must be a number");
    process.exit(1);
  }

  const parsed = { port, staticDir, secretServiceAccountPath, serverIp };

  const allArgsStr = Object.entries(parsed)
    .map((e) => ` > ${e[0]} = ${e[1]}`)
    .join("\n");
  console.log("running with config:\n" + allArgsStr);

  return parsed;
}
