vagrant@chef-rails-dev-box:~$
host $ ls
README.md   Vagrantfile puppet
host $ git clone git@github.com:rails/rails.git
vagrant@chef-rails-dev-box:~$ ls
/vagrant/chef  rails  README.md  Vagrantfile

# chef-rails-dev-box

## Introduction

This project automates the setup of a development environment for Ruby on Rails core development, using ChefDK and modern containerization tools.

## Requirements

* [Docker](https://www.docker.com/)
* [Docker Compose](https://docs.docker.com/compose/)
* [Kind](https://kind.sigs.k8s.io/) (optional, for running Kubernetes clusters)
* [Codesandbox](https://codesandbox.io/) (optional, for cloud-based development)
* [VirtualBox](https://www.virtualbox.org) and [Vagrant](http://vagrantup.com) (legacy VM setup)

## Quick Start: Docker & Compose

1. Clone the repository:
	```bash
	git clone https://github.com/banyan/chef-rails-dev-box.git
	cd chef-rails-dev-box
	```
2. Build and start the Rails app and PostgreSQL database:
	```bash
	docker-compose up --build
	```
3. Access the Rails app at [http://localhost:3000](http://localhost:3000)

### Rails Console
```bash
docker-compose run web rails console
```

### Database Migrations
```bash
docker-compose run web rails db:migrate
```

## Kind & Codesandbox

You can use [Kind](https://kind.sigs.k8s.io/) to run Kubernetes clusters locally for advanced orchestration. For cloud-based development, import this repo into [Codesandbox](https://codesandbox.io/) and use the Dockerfile for instant setup.

## Vagrant (Legacy)

> **Note:** Vagrant setup is maintained for legacy support. The recommended workflow is Docker-based.

1. Install VirtualBox and Vagrant.
2. Build the VM:
	```bash
	bundle install
	cd chef
	bundle exec librarian-chef install
	cd ../
	vagrant up
	```
3. SSH into the VM:
	```bash
	vagrant ssh
	```

### VM Management
```bash
vagrant suspend   # log out
vagrant resume    # resume
vagrant halt      # shutdown
vagrant up        # boot
vagrant status    # check status
vagrant destroy   # DANGER: all is gone
```

## What's In The Box

* Git
* Ruby 3.3.0 via rbenv (Vagrant) or Docker
* Bundler
* SQLite3, MySQL, and Postgres
* System dependencies for nokogiri, sqlite3, mysql, mysql2, and pg
* Databases and users for Active Record test suite
* Node.js for asset pipeline
* Memcached
* ChefDK

## Contributing

PRs welcome! For issues, please open a ticket.
