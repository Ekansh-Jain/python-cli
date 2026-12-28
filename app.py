import argparse
import json
import sys

import requests


def get_data(api_url):
    '''
    Function to perform API Calls
    '''
    try:
        r = requests.get(api_url, timeout=100) 
        if r.status_code == 200:
            response = r.json()
            print(json.dumps(response))
            sys.exit(0)
        print(json.dumps({"target": api_url, "status_code": r.status_code, "healthy": False}))
        sys.exit(1)
    except requests.exceptions.RequestException:
        print(json.dumps({"target": api_url, "status_code": -1, "healthy": False}))
        sys.exit(1)

def main():
    """
    Main function
    """
    arg = argparse.ArgumentParser()
    arg.add_argument("-target", "--target", required=True)
    args = arg.parse_args()
    get_data(args.target)

if __name__ == "__main__":
    main()
