echo "Running Data Driven Tests..."
echo ""

echo "1. Running CSV Login Tests..."
robot --outputdir results/csv_login tests/data_driven/login_tests_csv.robot

echo ""
echo "2. Running JSON Login Tests..."
robot --outputdir results/json_login tests/data_driven/login_tests_json.robot

echo ""
echo "3. Running JSON Product Tests..."
robot --outputdir results/json_products tests/data_driven/product_tests_json.robot

echo ""
echo "4. Running CSV Checkout Tests..."
robot --outputdir results/csv_checkout tests/data_driven/checkout_tests_csv.robot

echo ""
echo "All tests completed!"