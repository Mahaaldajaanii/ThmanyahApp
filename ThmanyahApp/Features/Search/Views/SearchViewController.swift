//
//  SearchViewController.swift
//  ThmanyahApp
//
//  Created by Maha Aldajaani on 04/03/2026.
//

import UIKit

class SearchViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var collectionView: UICollectionView!
    
    // MARK: - Properties
    
    var viewModel = DIContainer.shared.makeSearchViewModel()
    
    private var sections: [SearchSection] = []
    private var originalSections: [SearchSection] = []
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        applyAppearance()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        applyAppearance()
        searchBar.delegate = self
        setupCollectionView()
        loadSections()
    }
    
    private func applyAppearance() {
        overrideUserInterfaceStyle = .dark
        tabBarController?.overrideUserInterfaceStyle = .dark
        tabBarController?.tabBar.overrideUserInterfaceStyle = .dark
        view.backgroundColor = .black
        searchBar.placeholder = "search_placeholder".localized
        searchBar.searchTextField.font = AppFont.uiRegular(16)
    }
    
    // MARK: - Setup
    
    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.collectionViewLayout = createLayout()
        collectionView.contentInsetAdjustmentBehavior = .never
        
        collectionView.register(
            UINib(nibName: "SearchCell", bundle: nil),
            forCellWithReuseIdentifier: SearchCell.identifier
        )
        
        collectionView.register(
            SearchSectionHeaderView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SearchSectionHeaderView.identifier
        )
    }
    
    // MARK: - Layout
    private func createLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .absolute(220),
            heightDimension: .absolute(140)
        )
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: itemSize, subitems: [item])
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.interGroupSpacing = 12
        section.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 16, bottom: 20, trailing: 16)
        
        let headerSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(40)
        )
        
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: headerSize,
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top
        )
        
        section.boundarySupplementaryItems = [header]
        
        return UICollectionViewCompositionalLayout(section: section)
    }
    
    // MARK: - Data
    
    private func loadSections() {
        Task {
            do {
                let result = try await viewModel.loadSections()
                
                originalSections = Array(result)
                sections = originalSections
                
                collectionView.reloadData()
                
            } catch {
                print("Failed to load sections:", error)
            }
        }
    }
}

// MARK: - CollectionView DataSource
extension SearchViewController: UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sections.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return sections[section].content.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: SearchCell.identifier,
            for: indexPath
        ) as! SearchCell
        
        let item = sections[indexPath.section].content[indexPath.item]
        
        cell.configure(
            title: item.name,
            imageURL: item.avatarURL
        )
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        
        let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: SearchSectionHeaderView.identifier,
            for: indexPath
        ) as! SearchSectionHeaderView
        
        header.configure(title: sections[indexPath.section].name ?? "")
        
        return header
    }
}

// MARK: - CollectionView Delegate

extension SearchViewController: UICollectionViewDelegate {}

// MARK: - Search

extension SearchViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        sections = viewModel.filterSections(originalSections, query: searchText)
        collectionView.reloadData()
    }
}

// MARK: - Section Header View

final class SearchSectionHeaderView: UICollectionReusableView {
    
    static let identifier = "SearchSectionHeaderView"
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = AppFont.uiBold(24)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func configure(title: String) {
        titleLabel.text = title
    }
}
