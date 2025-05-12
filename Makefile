# **************************************************************************** #
#                                                                              #
#                                                         ::::::::             #
#    Makefile                                           :+:    :+:             #
#                                                      +:+                     #
#    By: whaffman <whaffman@student.codam.nl>         +#+                      #
#                                                    +#+                       #
#    Created: 2025/05/12 15:33:56 by whaffman      #+#    #+#                  #
#    Updated: 2025/05/12 15:35:21 by whaffman      ########   odam.nl          #
#                                                                              #
# **************************************************************************** #

up:
	docker-compose up -d --build

down:
	docker-compose down

remove:
	docker-compose down --rmi all
	@docker volume rm $(shell docker volume ls -qf dangling=true) || true

