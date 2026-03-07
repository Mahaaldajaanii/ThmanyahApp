import UIKit

final class SearchCell: UICollectionViewCell {

    static let identifier = "SearchCell"

    // MARK: - IBOutlets

    @IBOutlet weak var coverImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var vieContent: UIView!
    // MARK: - Lifecycle

    override func awakeFromNib() {
        super.awakeFromNib()
        
        vieContent.backgroundColor = UIColor(white: 1, alpha: 0.08)
        vieContent.layer.cornerRadius = 12
        vieContent.clipsToBounds = true
        
        coverImageView.contentMode = .scaleAspectFill
        coverImageView.clipsToBounds = true
        coverImageView.layer.cornerRadius = 8
        
        titleLabel.textColor = .white
        titleLabel.font = AppFont.uiMedium(14)
    }
    // MARK: - Configure

    func configure(title: String, imageURL: String?) {
        titleLabel.text = title

        guard let imageURL,
              let url = URL(string: imageURL) else {
            coverImageView.image = UIImage(systemName: "waveform")
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let self = self,
                  let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.coverImageView.image = image
            }
        }.resume()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
        coverImageView.image = nil
    }
}
