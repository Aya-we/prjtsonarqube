# PostgreSQL Dashboard

A complete dashboard application to view and manage PostgreSQL database content using Express.js and EJS, integrated with SonarQube for code quality analysis.

## Setup

1. Ensure PostgreSQL is running and create the database in pgAdmin (e.g., 'demodb').
2. Run the SQL schema: Execute the contents of `schema.sql` in pgAdmin to create tables, insert sample data, and create the view.
3. Install dependencies: `npm install`
4. Configure environment variables in `.env` (already set).
5. Run the server: `npm start`

## GitHub Integration

To link SonarQube with GitHub:

1. **Create a GitHub repository:**
   - Go to https://github.com and create a new repository.
   - Push your code: `git remote add origin https://github.com/yourusername/yourrepo.git`
   - `git push -u origin master`

2. **Set up SonarQube with GitHub:**
   - In SonarQube (http://localhost:9000), go to Administration > Configuration > General Settings > SCM > GitHub.
   - Create a GitHub App or use a Personal Access Token.
   - Configure the integration.

3. **GitHub Actions for SonarQube:**
   - The project includes a GitHub Actions workflow (`.github/workflows/sonar.yml`).
   - In your GitHub repo settings, add secrets:
     - `SONAR_TOKEN`: Your SonarQube token (from SonarQube > Account > Security)
     - `SONAR_HOST_URL`: http://your-sonarqube-server-url (or https://sonarcloud.io for cloud)
   - Push the workflow file to trigger automatic analysis on pushes/PRs.

For cloud SonarQube (SonarCloud), sign up at https://sonarcloud.io and link your GitHub account.

## Features

- Dashboard view with users, posts, and user post counts
- Responsive design using Bootstrap
- API endpoints for users and posts
- Code quality analysis with SonarQube

## Routes

- `GET /`: Redirects to dashboard
- `GET /dashboard`: Main dashboard page
- `GET /api/users`: JSON API for users
- `GET /api/posts`: JSON API for posts

## Database Schema

The `schema.sql` file contains:
- `users` table
- `posts` table
- Sample data
- `user_post_counts` view

## Environment Variables

- `DB_HOST`: Database host (default: localhost)
- `DB_PORT`: Database port (default: 5432)
- `DB_NAME`: Database name (demodb)
- `DB_USER`: Database user (postgres)
- `DB_PASSWORD`: Database password (ayasonar)