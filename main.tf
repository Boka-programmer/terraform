terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "7.6.0"
    }
  }
}

provider "google" {
  project = "chat-app-b9acb"
  region  = "europe-west10"
}

module "emailservice" {
    source = "./modules/cloud_build"
    name = "emailservice"
    dir = "src/emailservice"
}

module "currencyservice" {
    source = "./modules/cloud_build"
    name = "currencyservice"
    dir = "src/currencyservice"
}

module "paymentservice" {
    source = "./modules/cloud_build"
    name = "paymentservice"
    dir = "scr/paymentservice"
}


module "loadgenerator" {
    source = "./modules/cloud_build"
    name = "loadgenerator"
    dir = "src/loadgenerator"
}


module "productcatalogservice" {
    source = "./modules/cloud_build"
    name = "productcatalogservice"
    dir = "src/productcatalogservice"
}


module "recommendationservice" {
    source = "./modules/cloud_build"
    name = "recommendationservice"
    dir = "src/recommendationservice"
}


module "shippingservice" {
    source = "./modules/cloud_build"
    name = "shippingservice"
    dir = "src/shippingservice"
}

module "cartservice" {
    source = "./modules/cloud_build"
    name = "cartservice"
    dir = "src/cartservice/src"
}

module "adservice" {
    source = "./modules/cloud_build"
    name = "adservice"
    dir = "src/adservice"
}

module "frontend" {
    source = "./modules/cloud_build"
    name = "frontend"
    dir = "src/frontend"
}