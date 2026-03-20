extends Node

# -------------------------------------------------------------------------
# WELCOME TO THE GAME MANAGER! (A Beginner's Guide)
# 
# What does this file do?
# Think of this script as the "Invisible Referee" that sits at the top 
# of your game. It never gets deleted when you change levels, and it 
# runs continuously in the background. 
# 
# Why do we need it?
# In Godot, usually, when you switch from a "Main Menu" to the "Game Level", 
# everything in the menu gets destroyed. But what if we need to remember 
# who is playing? Or what their score is? That's what this script is for!
# 
# How does it work?
# Because it is set as an "AutoLoad" in Godot's project settings, you can 
# access it from ANY other script just by typing `GameManager.something`.
# -------------------------------------------------------------------------

# This dictionary (like a list, but uses IDs instead of numbers) 
# keeps track of everyone currently playing.
# Example: { 1: "Player One's Info", 2: "Player Two's Info" }
var current_players = {}

# This tells us what the game is currently doing.
# Are we at the title screen? In a lobby waiting? Or actually playing?
# We start in the MENU.
var game_state = "MENU"

# The _ready() function runs automatically the VERY FIRST TIME this script starts.
func _ready():
	print("GameManager is awake and watching over the game!")

# -------------------------------------------------------------------------
# MULTIPLAYER HELPERS
# These are functions (little blocks of code) that other parts of the game 
# will use to tell the referee what is happening.
# -------------------------------------------------------------------------

# When a new player joins the game, we use this to add them to our list.
# 'id' is their unique network number.
# 'info' is any extra details about them (like their cat's name or color).
func register_player(id: int, info: Dictionary):
	# Add them to our list
	current_players[id] = info
	
	# Print a message so we (the developers) can see it working in the console
	print("A new cat has entered the neighborhood! Player ID: ", id)

# When a player leaves the game (disconnects or quits), we use this to remove them.
func remove_player(id: int):
	# First, check if they are actually in our list...
	if current_players.has(id):
		# ...if they are, erase them from the list.
		current_players.erase(id)
		
		# Print a message so we know they left
		print("A cat has gone home. Player ID removed: ", id)
