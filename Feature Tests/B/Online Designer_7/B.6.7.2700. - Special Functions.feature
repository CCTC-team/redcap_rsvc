Feature: B.6.7.2700. User Interface: The system shall support special functions in calculated fields, including datediff, round, if, mean and length.
    As a REDCap end user
    I want to see that Special Functions are functioning as expected

    Scenario: B.6.7.2700.100 Calculated fields using datediff, round, if, mean and length
        #SETUP
        Given I login to REDCap with the user "Test_User1"
        And I create a new project named "B.6.7.2700.100" by clicking on "New Project" in the menu bar, selecting "Practice / Just for fun" from the dropdown, choosing file "Project_1.xml", and clicking the "Create Project" button

        ##ACTION: Create calculated fields that use special functions
        When I click on the link labeled "Designer"
        And I click on the link labeled "Data Types"
        Then I should see a field named "Calculated Field"

        Given I click on the Add Field input button below the field named "Calculated Field"
        And I select "Calculated Field" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Calc Datediff" into the Field Label of the open "Add New Field" dialog box
        And I enter "calc_datediff" into the Variable Name of the open "Add New Field" dialog box
        And I enter the equation "datediff([date_ymd], '2024-07-15', 'd')" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Calc Datediff"

        Given I click on the Add Field input button below the field named "Calculated Field"
        And I select "Calculated Field" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Calc Round" into the Field Label of the open "Add New Field" dialog box
        And I enter "calc_round" into the Variable Name of the open "Add New Field" dialog box
        And I enter the equation "round([number]/3, 1)" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Calc Round"

        Given I click on the Add Field input button below the field named "Calculated Field"
        And I select "Calculated Field" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Calc If" into the Field Label of the open "Add New Field" dialog box
        And I enter "calc_if" into the Variable Name of the open "Add New Field" dialog box
        And I enter the equation "if([integer] > 1, 100, 200)" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Calc If"

        Given I click on the Add Field input button below the field named "Calculated Field"
        And I select "Calculated Field" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Calc Mean" into the Field Label of the open "Add New Field" dialog box
        And I enter "calc_mean" into the Variable Name of the open "Add New Field" dialog box
        And I enter the equation "mean([integer], [number], [number_1_period])" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Calc Mean"

        Given I click on the Add Field input button below the field named "Calculated Field"
        And I select "Calculated Field" from the Field Type dropdown of the open "Add New Field" dialog box
        And I enter "Calc Length" into the Field Label of the open "Add New Field" dialog box
        And I enter "calc_length" into the Variable Name of the open "Add New Field" dialog box
        And I enter the equation "length([notesbox])" into Calculation Equation of the open "Add New Field" dialog box
        And I click on the button labeled "Save"
        Then I should see a field named "Calc Length"

        ##VERIFY: Results from the default values (Integer 1, Notes box "note box")
        When I click on the link labeled "Add / Edit Records"
        And I click on the button labeled "Add new record for the arm selected above"
        And I click on the icon in the column labeled "Event 1" and the row labeled "Data Types"
        Then I should see "Adding new Record ID 5"
        And I should see "200" in the data entry form field "Calc If"
        And I should see "8" in the data entry form field "Calc Length"

        ##ACTION: Enter new values (within the suggested ranges set in Project_1)
        When I clear field and enter "2024-07-01" into the data entry form field labeled "date YMD"
        And I clear field and enter "2" into the data entry form field labeled "Integer"
        And I clear field and enter "2" into the data entry form field labeled "Numbers"
        And I clear field and enter "0.5" into the data entry form field labeled "Numbers 1 decimal place - period as decimal"
        And I clear field and enter "Hello World" into the data entry form field labeled "Notes box"

        ##VERIFY: Results from the new values
        Then I should see "14" in the data entry form field "Calc Datediff"
        And I should see "0.7" in the data entry form field "Calc Round"
        And I should see "100" in the data entry form field "Calc If"
        And I should see "1.5" in the data entry form field "Calc Mean"
        And I should see "11" in the data entry form field "Calc Length"

        When I click on the button labeled "Save & Exit Form"
        Then I should see "Record Home Page"
        And I logout

# Written by Cambridge University Hospitals - Cambridge Cancer Trials Centre
