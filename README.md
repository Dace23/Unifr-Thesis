# Unifr Thesis Platform

This repository contains the source code of the prototype developed for the bachelor thesis:

**Development of an Interface using Decidim to Facilitate Students and Companies Collaboration**

## Installation on Ubuntu 24.04

The following instructions describe how to install and run the application on a fresh Ubuntu 24.04 system.

These instructions are intended for a local development/test installation. A production deployment would require additional configuration, such as a web server, HTTPS, and secure secret management for example.

## 0. Install system dependencies

```bash
sudo apt update
sudo apt upgrade -y

sudo apt install -y \
  build-essential curl git autoconf bison \
  libssl-dev libyaml-dev libreadline-dev zlib1g-dev \
  libncurses-dev libffi-dev libgdbm-dev \
  postgresql postgresql-contrib libpq-dev \
  imagemagick libvips pkg-config \
  libicu-dev \
  node-gyp
```

## 1. Install Ruby 3.1.1 with rbenv

```bash
sudo apt update
sudo apt install -y build-essential curl git libssl-dev zlib1g-dev libffi-dev libyaml-dev
git clone https://github.com/rbenv/rbenv.git ~/.rbenv
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc
git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
rbenv install 3.1.1
rbenv global 3.1.1
```

Also install bundler :

```bash
gem install bundler
```

## 2. Install PostgreSQL

```bash
sudo apt install -y postgresql libpq-dev
sudo -u postgres psql -c "CREATE USER decidim_app WITH SUPERUSER CREATEDB NOCREATEROLE PASSWORD 'thepassword'"
```
You need to change the password (in this example is "thepassword") and save it somewhere to configure it later with the application.

## 3. Install Node.js and Yarn

The project uses Node.js 18.17.1. One simple way to install it is with nvm.

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
source "$HOME/.nvm/nvm.sh"

nvm install 18.17.1
nvm use 18.17.1

node -v
```

The expected Node.js version is: v18.17.1

Install Yarn:

```bash
npm install -g yarn
yarn -v
```

## 4. Clone the repository

```bash
git clone https://github.com/Dace23/Unifr-Thesis.git
cd Unifr-Thesis
```

## 5. Install rbenv-vars

The project uses environment variables to configure the database connection.

```bash
git clone https://github.com/rbenv/rbenv-vars.git "$(rbenv root)"/plugins/rbenv-vars
```

## 6. Configure the database connection

Create a .rbenv-vars file in the parent directory of the application:


```bash
cd ~
printf "DATABASE_HOST=localhost\nDATABASE_USERNAME=decidim_app\nDATABASE_PASSWORD=thepassword\n" > .rbenv-vars
cat .rbenv-vars
cd ~/Unifr-Thesis
```
Replace "thepassword" with the PostgreSQL password chosen in step 2.

## 7. Install project dependencies

From the root of the project, install the Ruby and JavaScript dependencies:

```bash
bundle install
yarn install
```

## 8. Empty database installation

Run the migrations from the root of your project in the terminal.

```bash
bin/rails db:create db:migrate
```

## 9. Create a system administrator

Create a Decidim system administrator account:

```bash
bin/rails decidim_system:create_admin
```


## 10. Start the application

Start the Rails server:

```bash
bundle exec rails s
```

The default development URL is:

http://localhost:3000

If no organization exists yet, the platform redirects to the system panel. You can also access it directly at:

http://localhost:3000/system

Log in with the system administrator account created in the previous step.

## 11. Configure the Decidim organization

In the system panel, create a new Decidim organization.

For local development, use the following host:

localhost:3000

After creating the organization, log out of the system panel and open:

http://localhost:3000

You should now see the home page of the Decidim organization.

You can then log in with the organization administrator account created during the organization setup. If required, set the password for this administrator account before logging in.

You may need to accept the invitation sent when creating the organization. At the development environment, you have Letter opener available for viewing the emails that the system sends. You can access it through the /letter_opener URL within the domain where your Rails server is running at.

## 12. Configure the platform

Once connected as an administrator, you can configure the platform. You can either replicate the configuration choices described in the thesis or adapt the platform to your own needs.

More information on how to configure the website is available in the official Decidim documentation:

https://docs.decidim.org/



