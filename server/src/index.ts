import { handleRequests } from "./routes/routes.js";
import { setupFirebase } from "./firebaseSetup.js";
import express from "express";
import argParse from "./argparse.js";
import * as path from "node:path";

const { staticDir, secretServiceAccountPath, port, serverIp } = argParse();

const staticDirResolved = path.resolve(staticDir);

const app = setupFirebase(secretServiceAccountPath);

const exp = express();
handleRequests(exp, app, staticDirResolved);
exp.listen(port, serverIp, () => {
  console.log("Express started on", `http://${serverIp}:${port}`);
  console.log("serving on-disk resources from", staticDirResolved);
});
