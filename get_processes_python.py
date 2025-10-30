import psutil
import random
import string
import os

def generate_random_filename(extension="txt"):
    """Generate a random filename with the specified extension."""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_chars}.{extension}"

def get_processes_and_save():
    """Get a list of processes and save to a file with a random name."""
    # Get list of all running processes
    processes = []
    for proc in psutil.process_iter(['pid', 'name', 'username']):
        try:
            processes.append(proc.info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Handle processes that might have terminated or are inaccessible
            pass
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Write the process information to the file
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write(f"{'PID':<10} {'Name':<30} {'Username':<20}\n")
        f.write("-" * 60 + "\n")
        for proc in processes:
            pid = str(proc['pid']) if proc['pid'] is not None else 'N/A'
            name = proc['name'] if proc['name'] is not None else 'N/A'
            username = proc['username'] if proc['username'] is not None else 'N/A'
            f.write(f"{pid:<10} {name:<30} {username:<20}\n")
    
    print(f"Process list saved to {filename}")
    return filename

if __name__ == "__main__":
    get_processes_and_save()