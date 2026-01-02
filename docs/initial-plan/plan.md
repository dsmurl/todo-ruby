### Project Plan: Ruby on Rails + React Todo App

#### 1. Setup Phase
- Initialize a new Ruby on Rails application.
- Integrate React using `jsbundling-rails` or `vite-rails`.
- Set up Tailwind CSS for styling.

#### 2. Authentication Phase
- Install and configure Devise.
- Create User model with email and password.
- Set up API-friendly sessions or use standard Rails session handling for the SPA.

#### 3. Backend Development
- Generate `Todo` model (content: string, completed: boolean, user: references).
- Create `TodosController` to handle API requests (Index, Create, Update, Destroy).
- Implement basic validation and scoping to ensure users only see their own todos.

#### 4. Frontend Development (React)
- Create a `TodoApp` React component.
- Implement `LoginForm` component.
- Implement `TodoList` and `TodoItem` components.
- Use `fetch` or `axios` to communicate with the Rails API.

#### 5. Integration and Testing
- Ensure the React components are correctly served by Rails.
- Verify user isolation (one user cannot see another user's todos).
- Test locally using `bin/dev`.

#### 6. Documentation
- Provide instructions on how to start the app.
