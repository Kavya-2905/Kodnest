import type { NextConfig } from "next";

const config: NextConfig = {
  reactStrictMode: true,
  transpilePackages: ["@kodnest/db", "@kodnest/shared", "@kodnest/config"],
};

export default config;
