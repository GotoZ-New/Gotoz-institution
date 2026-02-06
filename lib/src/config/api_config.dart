Map environmentList = {
  'local': 'http://192.168.29.50:4020/',
  'develop': 'https://api.gotoz.app/',
  'production': 'http://192.168.29.50:4020/'
};
String environment = "local";

var hostConfig = {"api_url": environmentList[environment]};
var awsImageBaseUrl = "https://gotoz.s3.ap-south-1.amazonaws.com/";
