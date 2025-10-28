#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the enhanced input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the input mapping context
		Subsystem->AddMappingContext(InputMappingContext, 0);
	}
}

void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Set up gameplay key bindings
	UEnhancedInputComponent* PlayerInputComponent = Cast<UEnhancedInputComponent>(InputComponent);
	if (PlayerInputComponent)
	{
		// Binding the actions
		PlayerInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		PlayerInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
		PlayerInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::Jump);
		PlayerInputComponent->BindAction(ShootAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Shoot);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	// Add movement in the forward direction
	AddMovementInput(GetActorForwardVector(), Value);
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Add movement in the right direction
	AddMovementInput(GetActorRightVector(), Value);
}

void APlayerInputHandler::Jump()
{
	// Handle jump action
	// This would typically trigger a jump if the character is on the ground
	// Implementation depends on the specific character class
	// Example: ACharacter* Character = Cast<ACharacter>(GetPawn());
	// if (Character) { Character->Jump(); }
}

void APlayerInputHandler::Shoot()
{
	// Handle shoot action
	// Implementation would depend on the weapon system used
	// This could trigger weapon firing, spell casting, etc.
}