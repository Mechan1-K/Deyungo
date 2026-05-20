document.addEventListener('DOMContentLoaded', () => {
    const itemWrappers = document.querySelectorAll('.item-wrapper');
    const sidebarTitle = document.getElementById('sidebar-title');
    const sidebarDesc = document.getElementById('sidebar-desc');
    const sidebarIcon = document.getElementById('sidebar-icon');
    const sidebarPlaceholder = document.getElementById('sidebar-icon-placeholder');

    itemWrappers.forEach(wrapper => {
        wrapper.addEventListener('mouseenter', () => {
            const name = wrapper.getAttribute('data-name');
            const desc = wrapper.getAttribute('data-description');
            const imageUrl = wrapper.getAttribute('data-image');

            sidebarTitle.textContent = name;
            sidebarDesc.textContent = desc;

            if (imageUrl && imageUrl.trim() !== '') {
                sidebarIcon.src = imageUrl;
                sidebarIcon.style.display = 'block';
                sidebarPlaceholder.style.display = 'none';
            } else {
                sidebarIcon.style.display = 'none';
                sidebarPlaceholder.style.display = 'block';
            }
        });
    });
});
