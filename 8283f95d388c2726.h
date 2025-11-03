// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "8283f95d388c2726.generated.h"

UCLASS()
class A8283f95d388c2726 : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	A8283f95d388c2726();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void StartJump();
	void StopJump();

private:
	// Variable to track if jump is pressed
	uint8 bPressedJump : 1;
};