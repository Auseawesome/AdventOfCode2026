package dev.perxenic

static void main(String[] args) {
    LocationDict.parseLocation("C is -91,+60 from D")
    println LocationDict.unsolvedLocations["C"].stream().findAny().get()
}