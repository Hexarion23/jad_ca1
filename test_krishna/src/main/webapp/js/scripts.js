/* ============================================
   SilverCare - Elderly Care Services
   JavaScript Functions (Eclipse-Safe Version)
   ============================================ */

// Form Validation for Registration
function validateRegistrationForm() {
	var fullName = document.getElementById('full_name').value.trim();
	var email = document.getElementById('email').value.trim();
	var password = document.getElementById('password').value;
	var phone = document.getElementById('phone').value.trim();
	
	console.log("Raw phone input:", phone);
	console.log("Phone after removing spaces:", phone.replace(/\s/g, ''));

	if (fullName.length < 2) {
		alert('Please enter your full name (at least 2 characters)');
		return false;
	}

	var emailRegex = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
	if (!emailRegex.test(email)) {
		alert('Please enter a valid email address (e.g. user@example.com)');
		return false;
	}

	if (password.length < 6) {
		alert('Password must be at least 6 characters long');
		return false;
	}

	var phoneRegex = /^(\+65\s?)?[689]\d{3}\s?\d{4}$/;
	if (!phoneRegex.test(phone)) {
	    alert('Please enter a valid Singapore phone number');
	    return false;
	}


	return true;
}

// Form Validation for Login
function validateLoginForm() {
	var email = document.getElementById('email').value.trim();
	var password = document.getElementById('password').value;

	if (!email || !password) {
		alert('Please enter both email and password');
		return false;
	}

	var emailRegex = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
	if (!emailRegex.test(email)) {
		alert('Please enter a valid email address');
		return false;
	}

	return true;
}

// Smooth scroll to section
function scrollToSection(sectionId) {
	var section = document.getElementById(sectionId);
	if (section) {
		section.scrollIntoView({ behavior: 'smooth', block: 'start' });
	}
}

// Mobile menu toggle
function toggleMobileMenu() {
	var mobileMenu = document.getElementById('mobile-menu');
	if (mobileMenu) {
		if (mobileMenu.classList.contains('active')) {
			mobileMenu.classList.remove('active');
		} else {
			mobileMenu.classList.add('active');
		}
	}
}

// Search services (simple fallback, no optional chaining)
function searchServices(query) {
	var searchInput = query.toLowerCase();
	var serviceCards = document.querySelectorAll('.service-card');

	for (var i = 0; i < serviceCards.length; i++) {
		var card = serviceCards[i];
		var titleElement = card.querySelector('h3');
		var descElement = card.querySelector('p');
		var title = titleElement ? titleElement.textContent.toLowerCase() : '';
		var desc = descElement ? descElement.textContent.toLowerCase() : '';

		if (title.indexOf(searchInput) !== -1 || desc.indexOf(searchInput) !== -1) {
			card.style.display = 'block';
		} else {
			card.style.display = 'none';
		}
	}
}

// Auto-hide alerts after 5 seconds
document.addEventListener('DOMContentLoaded', function() {
	var alerts = document.querySelectorAll('.alert');
	for (var i = 0; i < alerts.length; i++) {
		(function(alert) {
			setTimeout(function() {
				alert.style.transition = 'opacity 0.5s ease';
				alert.style.opacity = '0';
				setTimeout(function() {
					alert.style.display = 'none';
				}, 500);
			}, 5000);
		})(alerts[i]);
	}
});

// Confirm before deleting
function confirmDelete(itemName) {
	return confirm('Are you sure you want to delete: ' + itemName + '?');
}

// Format phone number
function formatPhoneNumber(input) {
    var value = input.value.replace(/\D/g, ''); // remove all non-digits

    if (value.startsWith('65')) {
        // remove the 65 prefix
        value = value.slice(2);
    }

    if (value.length === 8 && /^[689]/.test(value)) {
        input.value = '+65 ' + value.slice(0, 4) + ' ' + value.slice(4);
    } else {
        input.value = input.value.trim();
    }
}



// Date validation - prevent past dates
function validateDate(dateInput) {
	var selectedDate = new Date(dateInput.value);
	var today = new Date();
	today.setHours(0, 0, 0, 0);

	if (selectedDate < today) {
		alert('Please select a future date');
		dateInput.value = '';
		return false;
	}
	return true;
}

// Print functionality
function printPage() {
	window.print();
}

// Copy to clipboard
function copyToClipboard(text) {
	var tempInput = document.createElement('input');
	tempInput.value = text;
	document.body.appendChild(tempInput);
	tempInput.select();
	document.execCommand('copy');
	document.body.removeChild(tempInput);
	alert('Copied to clipboard: ' + text);
}

// Initialize basic tooltips
function initializeTooltips() {
	var tooltips = document.querySelectorAll('[data-tooltip]');
	for (var i = 0; i < tooltips.length; i++) {
		tooltips[i].addEventListener('mouseenter', function() {
			var tooltipText = this.getAttribute('data-tooltip');
			var tooltip = document.createElement('div');
			tooltip.className = 'custom-tooltip';
			tooltip.textContent = tooltipText;
			document.body.appendChild(tooltip);

			var rect = this.getBoundingClientRect();
			tooltip.style.position = 'fixed';
			tooltip.style.top = (rect.top - tooltip.offsetHeight - 5) + 'px';
			tooltip.style.left = (rect.left + rect.width / 2 - tooltip.offsetWidth / 2) + 'px';
		});

		tooltips[i].addEventListener('mouseleave', function() {
			var existing = document.querySelectorAll('.custom-tooltip');
			for (var j = 0; j < existing.length; j++) {
				existing[j].parentNode.removeChild(existing[j]);
			}
		});
	}
}

// Booking summary calculation
function calculateBookingSummary() {
	var quantity = document.querySelector('input[name="quantity"]');
	var priceElement = document.querySelector('.service-price');

	if (quantity && priceElement) {
		var unitPrice = parseFloat(priceElement.textContent.replace('$', ''));
		var total = unitPrice * parseInt(quantity.value || '1', 10);
		var gst = total * 0.08;
		var grandTotal = total + gst;

		var summaryElement = document.getElementById('booking-summary');
		if (summaryElement) {
			summaryElement.innerHTML =
				'<div>Subtotal: $' + total.toFixed(2) + '</div>' +
				'<div>Tax (8%): $' + gst.toFixed(2) + '</div>' +
				'<div><strong>Total: $' + grandTotal.toFixed(2) + '</strong></div>';
		}
	}
}

// Back to top visibility
window.addEventListener('scroll', function() {
	var backToTop = document.getElementById('back-to-top');
	if (backToTop) {
		if (window.pageYOffset > 300) {
			backToTop.style.display = 'block';
		} else {
			backToTop.style.display = 'none';
		}
	}
});

// Scroll to top
function scrollToTop() {
	window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Initialize
window.addEventListener('DOMContentLoaded', function() {
	console.log('SilverCare application loaded');
	initializeTooltips();
	calculateBookingSummary();
});

