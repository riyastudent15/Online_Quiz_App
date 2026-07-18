document.addEventListener('DOMContentLoaded', () => {
    // State
    let state = {
        isLoginMode: true,
        user: null,
        selectedSubject: null,
        questions: [],
        currentQuestionIndex: 0,
        score: 0
    };

    // DOM Elements
    const elements = {
        authSection: document.getElementById('auth-section'),
        authForm: document.getElementById('auth-form'),
        authBtn: document.getElementById('auth-btn'),
        toggleAuth: document.getElementById('toggle-auth'),
        usernameInput: document.getElementById('username'),
        passwordInput: document.getElementById('password'),
        authMessage: document.getElementById('auth-message'),
        
        loadingSection: document.getElementById('loading-section'),
        
        subjectSection: document.getElementById('subject-section'),
        subjectCards: document.querySelectorAll('.subject-card'),
        
        quizSection: document.getElementById('quiz-section'),
        questionTracker: document.getElementById('question-tracker'),
        scoreTracker: document.getElementById('score-tracker'),
        progressBar: document.getElementById('progress-bar'),
        questionText: document.getElementById('question-text'),
        optionsContainer: document.getElementById('options-container'),
        controls: document.getElementById('controls'),
        nextBtn: document.getElementById('next-btn'),
        
        resultsSection: document.getElementById('results-section'),
        finalScore: document.getElementById('final-score'),
        resultMessage: document.getElementById('result-message'),
        saveMessage: document.getElementById('save-message'),
        restartBtn: document.getElementById('restart-btn'),
        logoutBtn: document.getElementById('logout-btn')
    };

    // --- Authentication ---
    elements.toggleAuth.addEventListener('click', () => {
        state.isLoginMode = !state.isLoginMode;
        elements.authBtn.textContent = state.isLoginMode ? 'Login to Start' : 'Create Account';
        elements.toggleAuth.textContent = state.isLoginMode ? 'Need an account? Register here' : 'Already have an account? Login here';
        elements.authMessage.classList.add('hidden');
    });

    elements.authForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        const username = elements.usernameInput.value;
        const password = elements.passwordInput.value;
        const action = state.isLoginMode ? 'login' : 'register';

        elements.authBtn.disabled = true;
        elements.authBtn.textContent = 'Processing...';

        try {
            const response = await fetch('auth.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ action, username, password })
            });
            const data = await response.json();

            showMessage(elements.authMessage, data.message, data.success);

            if (data.success && action === 'login') {
                state.user = data.user;
                setTimeout(() => {
                    showSubjectSelection();
                }, 1000);
            } else if (data.success && action === 'register') {
                // switch to login automatically
                state.isLoginMode = true;
                elements.authBtn.textContent = 'Login to Start';
                elements.toggleAuth.textContent = 'Need an account? Register here';
                elements.passwordInput.value = '';
            }
        } catch (error) {
            showMessage(elements.authMessage, 'An error occurred. Please try again.', false);
        } finally {
            elements.authBtn.disabled = false;
            if(!state.isLoginMode) elements.authBtn.textContent = 'Create Account';
            else if(!state.user) elements.authBtn.textContent = 'Login to Start';
        }
    });

    // --- Subject Selection ---
    function showSubjectSelection() {
        switchSection(elements.authSection, elements.subjectSection);
        switchSection(elements.resultsSection, elements.subjectSection); // in case restarting
        elements.loadingSection.classList.add('hidden');
    }

    elements.subjectCards.forEach(card => {
        card.addEventListener('click', (e) => {
            state.selectedSubject = e.target.dataset.subject;
            startQuizFlow(state.selectedSubject);
        });
    });

    // --- Quiz Logic ---
    async function startQuizFlow(subject) {
        switchSection(elements.subjectSection, elements.loadingSection);
        
        try {
            const response = await fetch(`api.php?action=questions&subject=${encodeURIComponent(subject)}`);
            const data = await response.json();
            
            if (data.success && data.questions.length > 0) {
                state.questions = data.questions;
                state.currentQuestionIndex = 0;
                state.score = 0;
                
                loadQuestion();
                switchSection(elements.loadingSection, elements.quizSection);
            } else {
                alert(`No questions found for ${subject}.`);
                switchSection(elements.loadingSection, elements.subjectSection);
            }
        } catch (error) {
            alert('Failed to load questions.');
            switchSection(elements.loadingSection, elements.subjectSection);
        }
    }

    function loadQuestion() {
        const q = state.questions[state.currentQuestionIndex];
        
        elements.questionTracker.textContent = `Question ${state.currentQuestionIndex + 1} of ${state.questions.length}`;
        elements.scoreTracker.textContent = `Score: ${state.score}`;
        
        const progress = ((state.currentQuestionIndex) / state.questions.length) * 100;
        elements.progressBar.style.width = `${progress}%`;

        elements.questionText.textContent = q.question_text;
        elements.optionsContainer.innerHTML = '';
        elements.controls.classList.add('hidden');

        const options = [
            { key: 'A', text: q.option_a },
            { key: 'B', text: q.option_b },
            { key: 'C', text: q.option_c },
            { key: 'D', text: q.option_d }
        ];

        options.forEach(opt => {
            const div = document.createElement('div');
            div.className = 'option';
            div.dataset.key = opt.key;
            
            const prefix = document.createElement('div');
            prefix.className = 'option-prefix';
            prefix.textContent = opt.key;
            
            const textDiv = document.createElement('div');
            textDiv.className = 'option-text';
            textDiv.textContent = opt.text;
            
            div.appendChild(prefix);
            div.appendChild(textDiv);
            
            div.addEventListener('click', () => selectOption(opt.key, div));
            elements.optionsContainer.appendChild(div);
        });
    }

    async function selectOption(selectedKey, optionElement) {
        // Disable all options
        const allOptions = elements.optionsContainer.querySelectorAll('.option');
        allOptions.forEach(opt => opt.classList.add('disabled'));

        const q = state.questions[state.currentQuestionIndex];
        
        try {
            // Verify with backend
            const response = await fetch(`api.php?action=check_answer&id=${q.id}`);
            const data = await response.json();
            
            if (data.success) {
                const correctKey = data.correct_option;
                
                if (selectedKey === correctKey) {
                    optionElement.classList.add('correct');
                    state.score++;
                    elements.scoreTracker.textContent = `Score: ${state.score}`;
                } else {
                    optionElement.classList.add('wrong');
                    // Highlight correct answer
                    allOptions.forEach(opt => {
                        if (opt.dataset.key === correctKey) {
                            opt.classList.add('correct');
                        }
                    });
                }
                
                elements.controls.classList.remove('hidden');
            }
        } catch (error) {
            console.error('Error verifying answer', error);
        }
    }

    elements.nextBtn.addEventListener('click', () => {
        state.currentQuestionIndex++;
        if (state.currentQuestionIndex < state.questions.length) {
            loadQuestion();
        } else {
            endQuiz();
        }
    });

    async function endQuiz() {
        elements.progressBar.style.width = `100%`;
        switchSection(elements.quizSection, elements.resultsSection);
        
        elements.finalScore.textContent = `${state.score} / ${state.questions.length}`;
        
        if (state.score === state.questions.length) {
            elements.resultMessage.textContent = "Perfect score! You're a tech genius!";
        } else if (state.score >= state.questions.length / 2) {
            elements.resultMessage.textContent = "Good job! You have solid tech knowledge.";
        } else {
            elements.resultMessage.textContent = "Keep learning! There's always room for improvement.";
        }

        // Save score to database
        try {
            const response = await fetch('api.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    action: 'save_score',
                    user_id: state.user.id,
                    score: state.score,
                    total_questions: state.questions.length
                })
            });
            const data = await response.json();
            showMessage(elements.saveMessage, data.message, data.success);
        } catch (error) {
            showMessage(elements.saveMessage, "Failed to save score.", false);
        }
    }

    // --- General Actions ---
    elements.restartBtn.addEventListener('click', () => {
        elements.saveMessage.classList.add('hidden');
        showSubjectSelection();
    });

    elements.logoutBtn.addEventListener('click', () => {
        state.user = null;
        elements.authForm.reset();
        elements.authMessage.classList.add('hidden');
        switchSection(elements.resultsSection, elements.authSection);
    });

    // --- Helpers ---
    function switchSection(hideSection, showSection) {
        hideSection.classList.add('hidden');
        showSection.classList.remove('hidden');
    }

    function showMessage(element, message, isSuccess) {
        element.textContent = message;
        element.className = 'alert ' + (isSuccess ? 'alert-success' : 'alert-error');
        element.classList.remove('hidden');
    }
});
