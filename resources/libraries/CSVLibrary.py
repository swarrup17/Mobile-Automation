import csv
from robot.api.deco import keyword


class CSVLibrary:
    """Library for handling CSV operations in Robot Framework"""

    @keyword
    def read_csv_file_to_list(self, file_path):
        """Read CSV file and return as list of dictionaries"""
        data = []
        with open(file_path, 'r', encoding='utf-8') as csvfile:
            reader = csv.DictReader(csvfile)
            for row in reader:
                data.append(dict(row))
        return data

    @keyword
    def read_csv_as_list_of_lists(self, file_path):
        """Read CSV file and return as list of lists"""
        data = []
        with open(file_path, 'r', encoding='utf-8') as csvfile:
            reader = csv.reader(csvfile)
            for row in reader:
                data.append(row)
        return data

    @keyword
    def get_csv_row_count(self, file_path):
        """Get number of rows in CSV file (excluding header)"""
        with open(file_path, 'r', encoding='utf-8') as csvfile:
            reader = csv.reader(csvfile)
            next(reader)  # Skip header
            return sum(1 for row in reader)