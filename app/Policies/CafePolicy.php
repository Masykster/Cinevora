<?php

namespace App\Policies;

use App\Models\User;

/**
 * Panel access to the cafe menu, shared by cafe and cinema admins.
 */
class CafePolicy extends CinemaAdminPolicy
{
    protected function allows(User $user): bool
    {
        return $user->isCafeAdmin() || $user->isCinemaAdmin();
    }
}
