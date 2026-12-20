import "reflect-metadata";
import { DataSource } from "typeorm";
import dotenv from "dotenv";
import { Customer } from "../entities/Customer";
import { CustomerAddress } from "../entities/CustomerAddress";
import { Role } from "../entities/Role";

dotenv.config();

export const AppDataSource = new DataSource({
  type: "postgres",
  host: process.env.DATABASE_HOST,
  port: Number(process.env.DATABASE_PORT),
  username: process.env.DATABASE_USER,
  password: process.env.DATABASE_PASSWORD,
  database: process.env.DATABASE_NAME,
  synchronize: true,
  logging: false,
  entities: [Customer, CustomerAddress, Role],
  migrations: [],
  subscribers: []
});

export const initializeDatabase = async () => {
  if (!AppDataSource.isInitialized) {
    try {
      console.log("Connecting to the database...");
      await AppDataSource.initialize();
      console.log("Database connected.");
    } catch (error) {
      console.error("Database initialization failed:", error);
      process.exit(1); // Stop the service: it cannot run without its database
    }
  } else {
    console.log("Database already connected.");
  }
};