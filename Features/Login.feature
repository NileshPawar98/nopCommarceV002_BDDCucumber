Feature: Login

Scenario: Successful Login with Valid Credentials
	Given User Launch Chrome browser
	When user opens URL "https://admin-demo.nopcommerce.com/login?returnUrl=%2Fadmin%2F"
	And User enters Email as "admin@yourstore.com" and Password as "admin"
	And Click on login
	Then Page Title should be "Dashboard / nopCommerce administration"
	When User click n log out link 
	Then Page Title should be "Your store. Login"
	And close browser
	

Scenario Outline: Login Data Driven
  Given User Launch Chrome browser
  When user opens URL "<url>"
  And User enters Email as "<email>" and Password as "<password>"
  And Click on login
  Then Page Title should be "Dashboard / nopCommerce administration"
  When User click n log out link
  Then Page Title should be "Your store. Login"
  And close browser

Examples:
| url | email | password |
| https://admin-demo.nopcommerce.com/login?returnUrl=%2Fadmin%2F | admin@yourstore.com | admin |
| https://admin-demo.nopcommerce.com/login?returnUrl=%2Fadmin%2F | admin@yourstore.com | admin123 |
