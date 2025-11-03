#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public AActor
{
    GENERATED_BODY()

public:
    // Sets default values for this actor's properties
    APlayerInputHandler();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Function to handle player movement input
    UFUNCTION(BlueprintCallable, Category = "Player Input")
    void HandleMoveForward(float Value);

    UFUNCTION(BlueprintCallable, Category = "Player Input")
    void HandleMoveRight(float Value);

    // Function to handle player actions
    UFUNCTION(BlueprintCallable, Category = "Player Input")
    void HandleJump();

    UFUNCTION(BlueprintCallable, Category = "Player Input")
    void HandleFire();

    // Variables to store input values
    float MoveForwardValue;
    float MoveRightValue;

private:
    // Internal functions for input handling
    void SetupInputBindings();
};