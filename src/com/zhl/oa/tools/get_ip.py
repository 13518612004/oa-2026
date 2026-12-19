import requests
from bs4 import BeautifulSoup
import re
from urllib.request import urlopen

# # resp = requests.get("https://www.ipshudi.com/222.174.183.166.htm")
# url = "https://pagead2.googlesyndication.com/getconfig/sodar?sv=200&tid=gda&tv=r20230308&st=env"
# header = {
# # accept-encoding: gzip, deflate, br
# 'accept-language': 'zh-CN,zh;q=0.9,en;q=0.8,ru;q=0.7',
# 'origin': 'https://www.ipshudi.com',
# 'referer': 'https://www.ipshudi.com/222.174.183.166.htm',
# 'sec-fetch-dest': 'empty',
# 'sec-fetch-mode': 'cors',
# 'sec-fetch-site': 'cross-site',
# 'user-agent': 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/86.0.4240.198 Safari/537.36'
# }
# resp = requests.get(url, headers=header)
# print(resp)
#
# url = 'https://www.ipshudi.com/222.174.183.166.htm'
# resp = urlopen(url)
# print(resp)



# url = 'https://www.ipshudi.com/222.174.183.166.htm'
# url = 'https://www.ipshudi.com/222.174.153.166.htm'
def get_ip(ip):
  url = 'https://www.ipshudi.com/%s.htm' % ip
  header = {
  # 'Cookie':
  # 	'Hm_lvt_c375abc2df71accdca3ace57d488f925=1678607154; Hm_lpvt_c375abc2df71accdca3ace57d488f925=1678607323; __gads=ID=ef1f770e65047098-225e0fc1f4db0054:T=1678607161:RT=1678607161:S=ALNI_MY0KRA4mFO7Ts9A3b1uaogBH3yThg; __gpi=UID=00000bd7b5691614:T=1678607161:RT=1678607161:S=ALNI_MYeIem6VGPocRdWO0lwHz8BO908rw',
  'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/86.0.4240.198 Safari/537.36'
  }

  res = requests.get(url, headers=header)
  bs = BeautifulSoup(res.text, 'html.parser')
  print(bs.find_all('span'))
  list_span = bs.find_all('span')
  print(list_span[1].text, list_span[2].text)

if __name__ == '__main__':
  # get_ip('223.104.187.78')
  get_ip('223.104.104.197')

