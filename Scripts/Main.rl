from railroader import world
import log

let game = world.getPropertyObject("_game")

let locospannames = ["borden-mow.borden-mow-load","summerside-engines.summerside-engines","charlottetown-mow.charlottetown-mow-load","carshops.repairtrack"]

let locospans = []

for span in locospannames {
	locospans.add(world.ops.getIndustryComponent(span).trackSpans[0])
}

func placeTrainAtSpan(carTypes, span) { // thank you to Desert Rails
	let trainTarget = world.track.locationByMoving(span.upper, span.length, true, true)
	return world.placeTrain(trainTarget, carTypes)

}



func setupworld () {
	game["balance"] = 40000
	for track in locospans {
		placeTrainAtSpan(["rr/ls-260-g25","rr/ls-260-g25"],track)
	}
}

if game["mode"] == 1 {
	log.debug("hello 1")
	if game["balance"] == null {
		log.debug("hello 2")
		if game["playTime"] == null {
			log.debug("hello 3")
			setupworld()
		}
	}
}