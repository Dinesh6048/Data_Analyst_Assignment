# Convert minutes into hours and minutes

def convert_minutes(minutes):
    hours = minutes // 60
    remaining_minutes = minutes % 60

    return f"{hours} hrs {remaining_minutes} minutes"

minutes = int(input("Enter minutes: "))

result = convert_minutes(minutes)

print(result)