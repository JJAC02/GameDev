extends Control
const discount := 0.8
const fare := 15
@export var myChange := 0
@onready var change_display: Label = $changeDisplay
@onready var passenger_fare: Label = $passengerFare
var count = 0;
var maxPass = 0;

var passFare: Array[int] = []
#test cases, also thinking of storing the passengers in an array
#keep the giving of change more organized
var passengers = [
	{
		"amount": 30,
		"type": "Student"
	},
	{
		"amount": 40,
		"type": "Regular"
	},
	{
		"amount": 50,
		"type": "PWD"
	},
	{
		"amount": 15,
		"type": "Regular"
	},
	{
		"amount": 15,
		"type": "Senior"
	}
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_display.text = "Change: " + str(myChange)
	for passenger in passengers:
		print(passenger)
		#print(passengers[key].amount)
		var passChange = calcChange(passenger);
		passFare.append(passChange)
		print(passChange)
		
	maxPass = passFare.size()
	displayFare()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func calcChange(passenger: Dictionary):
	var result:= 0
	if passenger.type == "Regular":
		result = passenger.amount - fare
	else:
		var discountedFare = fare * discount
		result = passenger.amount - discountedFare
	return result


#Button Functions in the MoneyManager
#increase myChange
func _on_1peso_pressed() -> void:
	myChange += 1
	print(myChange)
	displayChange()

func _on_5pesos_pressed() -> void:
	myChange += 5
	print(myChange)
	displayChange()

func _on_10pesos_pressed() -> void:
	myChange += 10
	print(myChange)
	displayChange()

func _on_20pesos_pressed() -> void:
	myChange += 20
	print(myChange)
	displayChange()

func _on_50pesos_pressed() -> void:
	myChange += 50
	print(myChange)
	displayChange()

#decrease myChange
func _on_rem1peso_pressed() -> void:
	myChange -= 1
	print(myChange)
	displayChange()

func _on_rem5pesos_pressed() -> void:
	myChange -= 5
	print(myChange)
	displayChange()

func _on_rem10pesos_pressed() -> void:
	myChange -= 10
	print(myChange)
	displayChange()


func _on_rem20pesos_pressed() -> void:
	myChange -= 20
	print(myChange)
	displayChange()


func _on_rem50pesos_pressed() -> void:
	myChange -= 50
	print(myChange)
	displayChange()

#other Functions
func _on_compare_pressed() -> void:
	print(maxPass)
	print(passFare[count])
	if myChange == passFare[count]:
		print("correct")
	else:
		print("wrong")
	
	if count < maxPass - 1:
		count += 1
	else:
		print("need to figure this one out")
	displayFare()
	myChange = 0
	displayChange()

func _on_clear_pressed() -> void:
	print(myChange)
	myChange = 0
	displayChange()

func valueChecker() -> void:
	if myChange < 0:
		print("Don't got a negative on cash")
		myChange = 0

func displayChange():
	valueChecker()
	change_display.text = "Change: " + str(myChange)
	
func displayFare():
	var passType = passengers[count].type
	var passAmt =  passengers[count].amount
	passenger_fare.text = "plite: 15\ndiscount for (student,senior,PWD): 20%%\nPassenger type: %s\nMoney given: %d\n" % [passType,passAmt]
