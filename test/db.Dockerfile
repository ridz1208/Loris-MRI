# C-BIG override: match the deployed database version.
FROM mariadb:10.6.19

# C-BIG override: use the deployed schema and compatible synthetic seeds without a core checkout.
COPY test/cbig/schema.sql test/cbig/seed.sql ./

# Override the LORIS core Raisinbread schema with the versions maintained by LORIS-MRI.
COPY test/RB_SQL/*.sql ./raisinbread/

# Usually, MariaDB creates the SQL user and database at runtime. Since we want to embed the
# database in the image, we instead create them manually at build time.
ARG DATABASE_NAME
ARG DATABASE_USER
ARG DATABASE_PASS
ARG INCLUDE_MINC=false

# Compile the SQL instructions into a single file that will be sourced by MariaDB.
RUN ( \
        echo "CREATE DATABASE $DATABASE_NAME; USE $DATABASE_NAME;" && \
        echo "CREATE USER '$DATABASE_USER'@'%' IDENTIFIED BY '$DATABASE_PASS';" && \
        echo "GRANT SELECT,INSERT,UPDATE,DELETE,DROP,CREATE TEMPORARY TABLES ON $DATABASE_NAME.* TO '$DATABASE_USER'@'%';" && \
        # C-BIG override: seed the snapshot before applying the shared imaging fixtures.
        cat \
        schema.sql seed.sql \
        raisinbread/*.sql \
    ) > source.sql

# Copy the LORIS-MRI database installation script and add it to the compiled SQL file.
COPY install/install_database.sql /tmp/install_database.sql
RUN case "$INCLUDE_MINC" in \
        false) minc_dir= ;; \
        true) minc_dir=/opt/minc/1.9.18 ;; \
        *) echo "INCLUDE_MINC must be 'true' or 'false'" >&2; exit 2 ;; \
    esac \
    && echo "SET @email := 'root@localhost'; SET @project := 'loris'; SET @minc_dir = '$minc_dir';" >> source.sql
RUN cat /tmp/install_database.sql >> source.sql

# By default, MariaDB runs the SQL files provided by the user at the time of the first startup of
# the image. However, we want to populate the database at build time, we therefore need to manually
# initialize the database and source the SQL files.
RUN mariadb-install-db
RUN docker-entrypoint.sh mariadbd & \
    sleep 15 && \
    mariadb < source.sql && \
    killall mariadbd
