# 1. Use the official .NET SDK image to build the app
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /app

# 2. Copy the project file and restore dependencies
COPY *.csproj ./
RUN dotnet restore

# 3. Copy the rest of the code and publish
COPY . ./
RUN dotnet publish -c Release -o out

# 4. Use the lightweight ASP.NET runtime image for the final container
FROM mcr.microsoft.com/dotnet/aspnet:9.0
WORKDIR /app
COPY --from=build /app/out .

# 5. Start the application
ENTRYPOINT ["dotnet", "first_pay.dll"]