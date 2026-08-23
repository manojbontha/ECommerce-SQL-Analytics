/*
====================================================
E-Commerce SQL Analytics
01 - Create Database
Database: ECommerceAnalytics
====================================================
*/

IF DB_ID('ECommerceAnalytics') IS NULL
BEGIN
    CREATE DATABASE ECommerceAnalytics;
END;
GO

USE ECommerceAnalytics;
GO