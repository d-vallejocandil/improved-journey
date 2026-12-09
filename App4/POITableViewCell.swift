//
//  POITableViewCell.swift
//  App4
//
//  Created by Turno Mananas on 09/12/2026.
//

import UIKit

class POITableViewCell: UITableViewCell {
    @IBOutlet weak var name: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    func render(poi: POI) {
        name.text = poi.name
    }
}
