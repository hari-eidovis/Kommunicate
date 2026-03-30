//
//  KMChatDateSectionHeaderView.swift
//
//
//  Created by Mukesh Thawani on 04/05/17.
//

import UIKit

class KMChatDateSectionHeaderView: UIView {
    // MARK: - Variables and Types

    // MARK: ChatDate

    @IBOutlet var dateLabel: UILabel!
    @IBOutlet var dateView: UIView! {
        didSet {
            dateView.layer.cornerRadius = dateView.frame.size.height / 2.0
        }
    }

    // MARK: - Lifecycle

    class func instanceFromNib() -> KMChatDateSectionHeaderView {
        let nib = UINib(nibName: KMChatDateSectionHeaderView.nibName, bundle: Bundle.km)
        let objects = nib.instantiate(withOwner: nil, options: nil)
        // Search all top-level objects — handles potential module-prefix cast mismatches
        if let view = objects.first(where: { $0 is KMChatDateSectionHeaderView }) as? KMChatDateSectionHeaderView {
            return view
        }
        if let view = objects.first as? KMChatDateSectionHeaderView {
            return view
        }
        // Programmatic fallback — prevents a hard crash if the bundle/NIB lookup fails
        let fallback = KMChatDateSectionHeaderView()
        let dateViewContainer = UIView()
        let label = UILabel()
        dateViewContainer.addSubview(label)
        fallback.addSubview(dateViewContainer)
        fallback.dateLabel = label
        fallback.dateView = dateViewContainer
        return fallback
    }

    // MARK: - Methods of class

    // MARK: ChatDate

    func setupDate(withDateFormat date: String) {
        dateLabel.text = date
    }

    func setupViewStyle() {
        backgroundColor = UIColor.clear
        let dateCellStyle = KMChatMessageStyle.dateSeparator
        dateView.backgroundColor = dateCellStyle.background
        dateLabel.backgroundColor = dateCellStyle.background
        dateLabel.textColor = dateCellStyle.text
        dateLabel.setFont(dateCellStyle.font)
    }
}
