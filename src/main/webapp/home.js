document.addEventListener('DOMContentLoaded', function() {
    // Chat functionality
    const chatBtn = document.querySelector('.btn-chat');
    const closeChatBtn = document.querySelector('.close-chat');
    const chatWindow = document.querySelector('.chat-window');
    const chatInput = document.querySelector('.chat-input input');
    const sendBtn = document.querySelector('.chat-input button');
    
    // Open chat window
    chatBtn.addEventListener('click', function() {
        chatWindow.classList.add('active');
    });
    
    // Close chat window
    closeChatBtn.addEventListener('click', function() {
        chatWindow.classList.remove('active');
    });
    
    // Send message
    function sendMessage() {
        const message = chatInput.value.trim();
        if (message) {
            // Add user message
            const userMessage = document.createElement('div');
            userMessage.classList.add('message', 'user');
            userMessage.innerHTML = `<p>${message}</p>`;
            document.querySelector('.chat-messages').appendChild(userMessage);
            
            // Clear input
            chatInput.value = '';
            
            // Simulate agent response after a delay
            setTimeout(() => {
                const responses = [
                    "I understand your concern. Let me check that for you.",
                    "Thank you for your message. One moment please.",
                    "I'll connect you with the appropriate department.",
                    "Can you provide more details about your issue?",
                    "We'll get this resolved for you as quickly as possible."
                ];
                const randomResponse = responses[Math.floor(Math.random() * responses.length)];
                
                const agentMessage = document.createElement('div');
                agentMessage.classList.add('message', 'agent');
                agentMessage.innerHTML = `<p>${randomResponse}</p>`;
                document.querySelector('.chat-messages').appendChild(agentMessage);
                
                // Scroll to bottom
                document.querySelector('.chat-messages').scrollTop = document.querySelector('.chat-messages').scrollHeight;
            }, 1000);
            
            // Scroll to bottom
            document.querySelector('.chat-messages').scrollTop = document.querySelector('.chat-messages').scrollHeight;
        }
    }
    
    // Send message on button click
    sendBtn.addEventListener('click', sendMessage);
    
    // Send message on Enter key
    chatInput.addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            sendMessage();
        }
    });
    
    // Quick links animation
    const linkCards = document.querySelectorAll('.link-card');
    linkCards.forEach((card, index) => {
        card.style.transitionDelay = `${index * 0.1}s`;
    });
    
    // Smooth scrolling for navigation links
    document.querySelectorAll('nav a').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            e.preventDefault();
            
            const targetId = this.getAttribute('href');
            if (targetId === '#') return;
            
            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                window.scrollTo({
                    top: targetElement.offsetTop - 80,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // Current year for footer
    document.querySelector('.footer-bottom p').innerHTML = `&copy; ${new Date().getFullYear()} City General Hospital. All rights reserved.`;
    
    // Call button functionality
    document.querySelector('.btn-call').addEventListener('click', function() {
        alert('Calling hospital main line at (555) 123-4567');
    });
    
    // Email button functionality
    document.querySelector('.btn-email').addEventListener('click', function() {
        window.location.href = 'mailto:helpdesk@citygeneral.org';
    });
    
    // Search functionality
    const searchInput = document.querySelector('.search-box input');
    const searchBtn = document.querySelector('.search-box button');
    
    searchBtn.addEventListener('click', function() {
        performSearch();
    });
    
    searchInput.addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            performSearch();
        }
    });
    
    function performSearch() {
        const query = searchInput.value.trim();
        if (query) {
            alert(`Searching for: "${query}"\nThis would normally redirect to search results.`);
        } else {
            alert('Please enter a search term');
        }
    }
    
    // Mobile menu toggle (would need additional HTML)
    // This is a placeholder for potential mobile menu functionality
});