import json
from robot.api.deco import keyword


class JSONLibrary:
    """Library for handling JSON operations in Robot Framework"""

    @keyword
    def load_json_from_file(self, file_path):
        """Load JSON data from file"""
        with open(file_path, 'r', encoding='utf-8') as jsonfile:
            data = json.load(jsonfile)
        return data

    @keyword
    def get_json_value(self, json_data, key_path):
        """Get value from JSON using dot notation path"""
        keys = key_path.split('.')
        value = json_data
        for key in keys:
            if isinstance(value, list):
                value = value[int(key)]
            else:
                value = value[key]
        return value

    @keyword
    def save_json_to_file(self, data, file_path):
        """Save data to JSON file"""
        with open(file_path, 'w', encoding='utf-8') as jsonfile:
            json.dump(data, jsonfile, indent=2)