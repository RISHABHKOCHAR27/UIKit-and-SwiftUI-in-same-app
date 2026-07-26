//
//  NoteslistVC.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

import UIKit
import SwiftUI
import Combine

final class NoteslistVC: UIViewController {
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let store = NoteStore.shared
    private var cancellables = Set<AnyCancellable>()//To keep the subscription(combine) alive for as long as you need it and automatically cancel it when it’s deallocated.
    private var notes: [Note] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Notes"
        view.backgroundColor = .systemBackground
        setupNavBar()
        setupTableView()
        bindStore()
    }
    
    private func setupNavBar() {
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always

        let addButton = UIBarButtonItem(
            barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        navigationItem.rightBarButtonItem = addButton

        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
    }
    
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func bindStore() {
        //Bridge - subscrive to SwiftUI store from UIKit using combine
        store.$notes
            .receive(on: DispatchQueue.main)
            .sink { [weak self] notes in
                self?.notes = notes
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
    }
    
    @objc private func addTapped() {
        pushEditor(for: nil, title: "New Note")
    }

    // Push the SwiftUI editor, wrapped in UIHostingController.
    private func pushEditor(for note: Note?, title: String) {
        let editor = AddEditNoteView(note: note) { [weak self] in
            self?.navigationController?.popViewController(animated: true)
        }
        let host = UIHostingController(rootView: editor)
        host.title = title
        navigationController?.pushViewController(host, animated: true)
    }
}

extension NoteslistVC: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        notes.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let note = notes[indexPath.row]

        var config = cell.defaultContentConfiguration()
        config.text = (note.title?.isEmpty ?? true) ? "Untitled" : note.title
        config.secondaryText = note.body
        config.secondaryTextProperties.numberOfLines = 1
        if let data = note.imageData, let image = UIImage(data: data) {
            config.image = image
            config.imageProperties.maximumSize = CGSize(width: 40, height: 40)
            config.imageProperties.cornerRadius = 6
        }
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        pushEditor(for: notes[indexPath.row], title: "Edit Note")
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            store.delete(id: notes[indexPath.row].id)
        }
    }
}
