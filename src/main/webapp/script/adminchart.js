// Function to update card values and charts via AJAX
function updateDashboardData() {
    fetch('getDashboardData.jsp')
        .then(response => response.json())
        .then(data => {
            // Update card values
            document.getElementById('total-users').textContent = data.userCount;
            document.getElementById('total-staff').textContent = data.staffCount;
            
            // Update chart data
            usersChart.data.datasets[0].data = [data.userCount, 100 - data.userCount];
            staffChart.data.datasets[0].data = [data.staffCount, 50 - data.staffCount];
            
            // Update charts
            usersChart.update();
            staffChart.update();
        })
        .catch(error => console.error('Error fetching dashboard data:', error));
}

// Initialize charts
document.addEventListener('DOMContentLoaded', function() {
    // Users Chart
    const usersCtx = document.getElementById('usersChart').getContext('2d');
    window.usersChart = new Chart(usersCtx, {
        type: 'doughnut',
        data: {
            labels: ['Users', 'Capacity'],
            datasets: [{
                data: [totalUsers, 20 - totalUsers], // Assuming capacity of 100
                backgroundColor: ['#4e73df', '#f2f2f2'],
                borderWidth: 0
            }]
        },
        options: {
            cutout: '80%',
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    enabled: false
                }
            }
        }
    });

    // Staff Chart
    const staffCtx = document.getElementById('staffChart').getContext('2d');
    window.staffChart = new Chart(staffCtx, {
        type: 'doughnut',
        data: {
            labels: ['Staff', 'Capacity'],
            datasets: [{
                data: [totalStaff, 15 - totalStaff], // Assuming capacity of 50
                backgroundColor: ['#1cc88a', '#f2f2f2'],
                borderWidth: 0
            }]
        },
        options: {
            cutout: '80%',
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    enabled: false
                }
            }
        }
    });

    // Tours Chart
    const toursCtx = document.getElementById('toursChart').getContext('2d');
    new Chart(toursCtx, {
        type: 'doughnut',
        data: {
            labels: ['Active Tours', 'Available'],
            datasets: [{
                data: [18, 12], // Total capacity of 30
                backgroundColor: ['#36b9cc', '#f2f2f2'],
                borderWidth: 0
            }]
        },
        options: {
            cutout: '80%',
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    enabled: false
                }
            }
        }
    });

    // Bookings Chart
    const bookingsCtx = document.getElementById('bookingsChart').getContext('2d');
    new Chart(bookingsCtx, {
        type: 'doughnut',
        data: {
            labels: ['New Bookings', 'Capacity'],
            datasets: [{
                data: [56, 44], // Total capacity of 100
                backgroundColor: ['#f6c23e', '#f2f2f2'],
                borderWidth: 0
            }]
        },
        options: {
            cutout: '80%',
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    enabled: false
                }
            }
        }
    });
});

// Add event listeners to update charts when users or staff are added/deleted
document.addEventListener('DOMContentLoaded', function() {
    // Add event listeners to forms
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function() {
            // Set a timeout to update the dashboard after the form is submitted and processed
            setTimeout(updateDashboardData, 1000);
        });
    });

    // Also add event listener to the refresh button
    document.querySelector('.dashboard-actions button').addEventListener('click', function() {
        updateDashboardData();
    });
});