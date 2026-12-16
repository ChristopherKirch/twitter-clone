# Starter files
Follow the [lab instructions](https://csci40.rtealwitter.com/backend/lab.html).


# Community name
CMC Twitter

# Render link
https://twitter-clone-l3zf.onrender.com

# Features to grade
Pagination (5 points), markdown (5 points), search (5 points), profiles (4 points)

# Command
~~~
python -m pip install -r requirements.txt
python -m uvicorn app:app --reload
python -m pytest test_app.py
~~~

# Recreate demo data
- All demo data in schema.sql created automatically on start and reset 
- Database created automatically through schema.sql
- Tests use seperate database
- Demo data consists of 3 accounts, 3 posts, and 114 sample posts
- Demo login: quail, acorn