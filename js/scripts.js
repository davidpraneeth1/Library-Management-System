/* ============================================================
   Employee Management System - shared front-end behaviour
   No backend calls here - this only decorates existing links
   (findAll / delete?id= / edituser / findByEmail) that the
   compiled servlets already expose.
   ============================================================ */

/**
 * Wires up the "Delete" links in the employee table to open a
 * Bootstrap confirmation modal instead of deleting immediately.
 * Call this once on DOMContentLoaded.
 */
function emsInitDeleteModal() {
  const modalEl = document.getElementById('deleteConfirmModal');
  if (!modalEl) return;
  const modal = new bootstrap.Modal(modalEl);
  const nameSpan = document.getElementById('deleteConfirmName');
  const confirmBtn = document.getElementById('deleteConfirmBtn');

  document.querySelectorAll('.ems-delete-trigger').forEach(function (link) {
    link.addEventListener('click', function (e) {
      e.preventDefault();
      nameSpan.textContent = link.getAttribute('data-emp-name') || 'this employee';
      confirmBtn.setAttribute('href', link.getAttribute('href'));
      modal.show();
    });
  });
}

/**
 * Live, client-side filter for the employee table.
 * Filters rows whose text content matches the search box value.
 */
function emsInitLiveSearch(inputId, tableBodyId) {
  const input = document.getElementById(inputId);
  const tbody = document.getElementById(tableBodyId);
  if (!input || !tbody) return;

  input.addEventListener('input', function () {
    const term = input.value.trim().toLowerCase();
    Array.from(tbody.rows).forEach(function (row) {
      const text = row.textContent.toLowerCase();
      row.style.display = text.includes(term) ? '' : 'none';
    });
    emsRefreshPagination(tableBodyId);
  });
}

/**
 * Minimal client-side pagination over whatever rows are currently
 * visible (so it plays nicely with the live search above).
 */
const EMS_PAGE_SIZE = 8;
const emsPaginationState = {};

function emsInitPagination(tableBodyId, paginationId) {
  emsPaginationState[tableBodyId] = { page: 1, paginationId: paginationId };
  emsRefreshPagination(tableBodyId);
}

function emsRefreshPagination(tableBodyId) {
  const state = emsPaginationState[tableBodyId];
  if (!state) return;
  const tbody = document.getElementById(tableBodyId);
  const pagination = document.getElementById(state.paginationId);
  if (!tbody || !pagination) return;

  const visibleRows = Array.from(tbody.rows).filter(r => r.style.display !== 'none');
  const totalPages = Math.max(1, Math.ceil(visibleRows.length / EMS_PAGE_SIZE));
  if (state.page > totalPages) state.page = totalPages;

  visibleRows.forEach(function (row, idx) {
    const onPage = Math.floor(idx / EMS_PAGE_SIZE) + 1;
    row.classList.toggle('d-none', onPage !== state.page);
  });

  pagination.innerHTML = '';
  for (let p = 1; p <= totalPages; p++) {
    const li = document.createElement('li');
    li.className = 'page-item' + (p === state.page ? ' active' : '');
    const a = document.createElement('a');
    a.className = 'page-link';
    a.href = '#';
    a.textContent = p;
    a.addEventListener('click', function (e) {
      e.preventDefault();
      state.page = p;
      emsRefreshPagination(tableBodyId);
    });
    li.appendChild(a);
    pagination.appendChild(li);
  }
}

document.addEventListener('DOMContentLoaded', function () {
  emsInitDeleteModal();
});
