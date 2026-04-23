import SwiftUI

struct VaultListView: View {
    @ObservedObject var vaultVM: VaultViewModel
    @ObservedObject var authVM: AuthViewModel
    @State private var showAddSheet = false
    @State private var entryToEdit: VaultEntry?
    @State private var showDeleteAlert = false
    @State private var entryToDelete: VaultEntry?

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            VStack(spacing: 0) {
                header
                searchBar
                categoryFilter
                entriesList
            }

            addButton

            if vaultVM.showToast, let msg = vaultVM.toastMessage {
                VStack {
                    ToastView(msg)
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .padding(.top, 8)
                    Spacer()
                }
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: vaultVM.showToast)
                .zIndex(100)
            }
        }
        .sheet(isPresented: $showAddSheet) {
            AddEditEntryView(vaultVM: vaultVM, entry: nil)
                .sheetBackground(Color("bgSheet"))
        }
        .sheet(item: $entryToEdit) { entry in
            AddEditEntryView(vaultVM: vaultVM, entry: entry)
                .sheetBackground(Color("bgSheet"))
        }
        .overlay {
            if showDeleteAlert, let entry = entryToDelete {
                CyberAlert(
                    title: "Delete Entry",
                    message: "Are you sure you want to delete \"\(entry.title)\"? This action cannot be undone.",
                    primaryButton: "Delete",
                    secondaryButton: "Cancel",
                    destructive: true,
                    onPrimary: {
                        vaultVM.deleteEntry(entry)
                        showDeleteAlert = false
                        entryToDelete = nil
                    },
                    onSecondary: {
                        showDeleteAlert = false
                        entryToDelete = nil
                    }
                )
                .transition(.opacity)
            }
        }
        .animation(.spring(), value: showDeleteAlert)
    }

    private var header: some View {
        HStack {
            Text("My Vault")
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))

            Spacer()

            Button {
                authVM.lock()
            } label: {
                Image(systemName: "lock.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(Color("accentBlue"))
                    .frame(width: 44, height: 44)
                    .background(Color("bgSecondary"))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 8)
    }

    private var searchBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color("textTertiary"))

            TextField("", text: $vaultVM.searchText)
                .font(.bodyRegular)
                .foregroundColor(Color("textPrimary"))
                .placeholder(when: vaultVM.searchText.isEmpty) {
                    Text("Search vault...")
                        .font(.bodyRegular)
                        .foregroundColor(Color("textTertiary"))
                }

            if !vaultVM.searchText.isEmpty {
                Button {
                    vaultVM.searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(Color("textTertiary"))
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color("bgTertiary"))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(VaultCategory.allCases) { category in
                    CategoryPill(
                        title: category.displayName,
                        isActive: vaultVM.selectedCategory == category
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            vaultVM.selectedCategory = category
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 12)
    }

    private var entriesList: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: 10) {
                if vaultVM.filteredEntries.isEmpty {
                    emptyState
                } else {
                    ForEach(vaultVM.filteredEntries) { entry in
                        NavigationLink {
                            EntryDetailView(entry: entry, vaultVM: vaultVM)
                        } label: {
                            VaultEntryRow(entry: entry, vaultVM: vaultVM)
                        }
                        .contextMenu {
                            Button {
                                entryToEdit = entry
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            Button(role: .destructive) {
                                entryToDelete = entry
                                showDeleteAlert = true
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
        .scrollContentBackground(.hidden)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer().frame(height: 60)

            Image(systemName: "shield.slash")
                .font(.system(size: 50, weight: .light))
                .foregroundColor(Color("textTertiary"))

            Text("No Entries Found")
                .font(.heading3)
                .foregroundColor(Color("textSecondary"))

            Text("Tap + to add your first password")
                .font(.bodyRegular)
                .foregroundColor(Color("textTertiary"))
        }
    }

    private var addButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button {
                    showAddSheet = true
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(Color("textOnBlue"))
                        .frame(width: 58, height: 58)
                        .background(Color("accentBlue"))
                        .clipShape(Circle())
                        .shadow(color: Color("accentBlue").opacity(0.4), radius: 12, x: 0, y: 4)
                }
                .padding(.trailing, 24)
                .padding(.bottom, 100)
            }
        }
    }
}
