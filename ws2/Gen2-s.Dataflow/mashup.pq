[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Append"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Fabric.Warehouse([CreateNavigationProperties = false]){[workspaceId = "7dd85790-2e04-4e40-90a7-f20f50640ed8"]}[Data]{[warehouseId = "49db267b-ebf2-42ee-9b17-57e1dd51c658"]}[Data];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Suppliers_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared Suppliers = let
  Source = OData.Feed("https://services.odata.org/v4/northwind/northwind.svc/", null, [Implementation = "2.0"]),
  #"Navigation 1" = Source{[Name = "Suppliers", Signature = "table"]}[Data]
in
  #"Navigation 1";
shared Suppliers_DataDestination = let
  Pattern = FabricSql.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false]),
  Navigation_1 = Pattern{[workspaceId = "7dd85790-2e04-4e40-90a7-f20f50640ed8"]}[Data],
  Navigation_2 = Navigation_1{[sqlId = "2584a0dc-8ff5-4c22-82e2-8d9f17c1868f"]}[Data],
  TableNavigation = Navigation_2{[Item = "Suppliers", Schema = "dbo"]}?[Data]?
in
  TableNavigation;
