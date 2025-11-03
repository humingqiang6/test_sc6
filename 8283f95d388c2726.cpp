// Fill out your copyright notice in the Description page of Project Settings.

#include "8283f95d388c2726.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Engine/Engine.h"

// Sets default values
A8283f95d388c2726::A8283f95d388c2726()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
 PrimaryActorTick.bCanEverTick = true;

 // Enable input
 EnableInput(GetWorld()->GetFirstPlayerController());
}

// Called when the game starts or when spawned
void A8283f95d388c2726::BeginPlay()
{
 Super::BeginPlay();
 
}

// Called every frame
void A8283f95d388c2726::Tick(float DeltaTime)
{
 Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void A8283f95d388c2726::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
 Super::SetupPlayerInputComponent(PlayerInputComponent);

 // Bind movement events
 PlayerInputComponent->BindAxis("MoveForward", this, &A8283f95d388c2726::MoveForward);
 PlayerInputComponent->BindAxis("MoveRight", this, &A8283f95d388c2726::MoveRight);

 // Bind action events
 PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &A8283f95d388c2726::StartJump);
 PlayerInputComponent->BindAction("Jump", IE_Released, this, &A8283f95d388c2726::StopJump);
}

void A8283f95d388c2726::MoveForward(float Value)
{
 if (Value != 0.0f)
 {
  // Add movement in the forward direction
  AddMovementInput(GetActorForwardVector(), Value);
 }
}

void A8283f95d388c2726::MoveRight(float Value)
{
 if (Value != 0.0f)
 {
  // Add movement in the right direction
  AddMovementInput(GetActorRightVector(), Value);
 }
}

void A8283f95d388c2726::StartJump()
{
 bPressedJump = true;
}

void A8283f95d388c2726::StopJump()
{
 bPressedJump = false;
}