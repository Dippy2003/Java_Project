const nav = document.querySelector(".nav");
const searchIcon = document.querySelector("#searchIcon");
const navOpenBtn = document.querySelector(".navOpenBtn");
const navCloseBtn = document.querySelector(".navCloseBtn");

// Search functionality
searchIcon.addEventListener("click", () => {
  nav.classList.toggle("openSearch");
  nav.classList.remove("openNav");
});

// Mobile menu functionality
navOpenBtn.addEventListener("click", () => {
  nav.classList.add("openNav");
  nav.classList.remove("openSearch");
});

navCloseBtn.addEventListener("click", () => {
  nav.classList.remove("openNav");
});

// Scroll effect for navbar
window.addEventListener("scroll", () => {
  if (window.scrollY > 20) {
    nav.classList.add("scrolled");
  } else {
    nav.classList.remove("scrolled");
  }
});

// Close mobile menu when clicking on a link
document.querySelectorAll('.nav-links a').forEach(link => {
  link.addEventListener('click', () => {
    nav.classList.remove("openNav");
  });
});


//backgroound

document.addEventListener("DOMContentLoaded", () => {
  let tours = [
    { image: "images/exp.jpg", title: "Explore Heritage" },
    { image: "images/mama.jpg", title: "Ancient Temples & Culture" },
    { image: "images/wildlife.jpg", title: "Wildlife Adventure" },
    { image: "images/beautiful.jpg", title: "Beach Paradise" }
  ];
  let index = 0;
  const hero = document.querySelector(".hero");
  const heroTitle = document.querySelector(".hero-content h1");

  // Set initial background image when page loads
  hero.style.backgroundImage = `url(${tours[index].image})`;
  
  function updateHero() {
    // Store current background for transition effect
    const currentBg = getComputedStyle(hero).backgroundImage;
    
    // Add changing class for transition
    hero.classList.add("changing");
    hero.style.setProperty('--previous-bg', currentBg);
    
    // Set new background and update title with animation
    setTimeout(() => {
      hero.style.backgroundImage = `url(${tours[index].image})`;
      hero.classList.remove("changing");
      
      // Animate title change
      heroTitle.style.opacity = "0";
      heroTitle.style.transform = "translateY(20px)";
      
      setTimeout(() => {
        heroTitle.innerText = tours[index].title;
        heroTitle.style.transition = "opacity 0.8s ease, transform 0.8s ease";
        heroTitle.style.opacity = "1";
        heroTitle.style.transform = "translateY(0)";
        
        setTimeout(() => {
          heroTitle.style.transition = "";
        }, 100);
      }, 100);
    }, 100);
  }

  document.querySelector(".arrow").addEventListener("click", () => {
    index = (index + 1) % tours.length;
    updateHero();
  });

  // Add ripple effect to buttons
  const buttons = document.querySelectorAll('.btn');
  buttons.forEach(button => {
    button.addEventListener('mousedown', function(e) {
      const x = e.clientX - e.target.getBoundingClientRect().left;
      const y = e.clientY - e.target.getBoundingClientRect().top;
      
      const ripple = document.createElement('span');
      ripple.style.position = 'absolute';
      ripple.style.width = '100px';
      ripple.style.height = '100px';
      ripple.style.borderRadius = '50%';
      ripple.style.backgroundColor = 'rgba(255, 255, 255, 0.4)';
      ripple.style.transform = 'translate(-50%, -50%)';
      ripple.style.left = `${x}px`;
      ripple.style.top = `${y}px`;
      ripple.style.animation = 'ripple 0.8s linear';
      
      button.style.overflow = 'hidden';
      button.appendChild(ripple);
      
      setTimeout(() => {
        ripple.remove();
      }, 800);
    });
  });
  
  // Add keyframes for ripple effect
  const style = document.createElement('style');
  style.innerHTML = `
    @keyframes ripple {
      0% {
        width: 0;
        height: 0;
        opacity: 0.5;
      }
      100% {
        width: 200px;
        height: 200px;
        opacity: 0;
      }
    }
  `;
  document.head.appendChild(style);
});


// Add this to your script.js file or create a new one

// Function to animate counting up
function animateCounter(element, start, end, duration) {
  let startTimestamp = null;
  const step = (timestamp) => {
    if (!startTimestamp) startTimestamp = timestamp;
    const progress = Math.min((timestamp - startTimestamp) / duration, 1);
    const currentCount = Math.floor(progress * (end - start) + start);
    element.textContent = currentCount;
    if (progress < 1) {
      window.requestAnimationFrame(step);
    } else {
      element.textContent = end; // Ensure we end exactly at the target number
    }
  };
  window.requestAnimationFrame(step);
}

// Intersection Observer to trigger counter when scrolled into view
document.addEventListener('DOMContentLoaded', function() {
  const statCounters = document.querySelectorAll('.stat-counter');
  
  // Create observer
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      // If element is in view
      if (entry.isIntersecting) {
        const counter = entry.target;
        const countTo = parseInt(counter.getAttribute('data-count'));
        // Animate from 0 to the target number over 2000ms (2 seconds)
        animateCounter(counter, 0, countTo, 2000);
        // Unobserve after animation is triggered once
        observer.unobserve(counter);
      }
    });
  }, { threshold: 0.5 }); // Trigger when 50% of element is visible
  
  // Observe all counter elements
  statCounters.forEach(counter => {
    observer.observe(counter);
  });
});



// JavaScript for FAQ accordion functionality
document.addEventListener('DOMContentLoaded', function() {
  const faqItems = document.querySelectorAll('.faq-item');
  
  faqItems.forEach(item => {
    const question = item.querySelector('.faq-question');
    
    question.addEventListener('click', () => {
      // Close all other items
      faqItems.forEach(otherItem => {
        if (otherItem !== item && otherItem.classList.contains('active')) {
          otherItem.classList.remove('active');
        }
      });
      
      // Toggle current item
      item.classList.toggle('active');
    });
  });
  
  // Form validation
  const contactForm = document.querySelector('.contact-form form');
  if (contactForm) {
    contactForm.addEventListener('submit', function(event) {
      event.preventDefault();
      
      // Simple validation
      const name = document.getElementById('name').value;
      const email = document.getElementById('email').value;
      const message = document.getElementById('message').value;
      
      if (!name || !email || !message) {
        alert('Please fill in all required fields.');
        return;
      }
      
      // Email validation
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailRegex.test(email)) {
        alert('Please enter a valid email address.');
        return;
      }
      
      // Form submission would go here
      alert('Thank you for your message! We will get back to you soon.');
      contactForm.reset();
    });
  }
});