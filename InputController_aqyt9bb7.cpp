// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "Components/SceneComponent.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;

    // Create and set the root component
    RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("RootComponent"));
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();

    // Setup input bindings
    SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Handle continuous input processing here if needed
}

// Function to handle forward movement input
void APlayerInputHandler::HandleMoveForward(float Value)
{
    MoveForwardValue = Value;
    // Add movement logic here based on the value
    // For example, move the character forward/backward
}

// Function to handle right movement input
void APlayerInputHandler::HandleMoveRight(float Value)
{
    MoveRightValue = Value;
    // Add movement logic here based on the value
    // For example, move the character right/left
}

// Function to handle jump input
void APlayerInputHandler::HandleJump()
{
    // Add jump logic here
    // For example, make the character jump
}

// Function to handle fire input
void APlayerInputHandler::HandleFire()
{
    // Add fire/shooting logic here
    // For example, shoot a projectile
}

// Internal function to setup input bindings
void APlayerInputHandler::SetupInputBindings()
{
    // This would typically be done in the PlayerController or in a dedicated InputComponent
    // The actual input bindings would be set up in the project's input settings
}