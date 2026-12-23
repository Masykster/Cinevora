<?php

namespace App\Policies;

use App\Models\User;

/**
 * Panel access to records only a cinema admin may manage.
 *
 * Filament treats an ability without a policy method as allowed, so every
 * ability it asks about is listed here. The panel runs in strict mode, which
 * turns a missing one into an error.
 */
class CinemaAdminPolicy
{
    protected function allows(User $user): bool
    {
        return $user->isCinemaAdmin();
    }

    public function viewAny(User $user): bool { return $this->allows($user); }
    public function view(User $user): bool { return $this->allows($user); }
    public function create(User $user): bool { return $this->allows($user); }
    public function update(User $user): bool { return $this->allows($user); }
    public function delete(User $user): bool { return $this->allows($user); }
    public function deleteAny(User $user): bool { return $this->allows($user); }
    public function restore(User $user): bool { return $this->allows($user); }
    public function restoreAny(User $user): bool { return $this->allows($user); }
    public function forceDelete(User $user): bool { return $this->allows($user); }
    public function forceDeleteAny(User $user): bool { return $this->allows($user); }
    public function reorder(User $user): bool { return $this->allows($user); }
    public function replicate(User $user): bool { return $this->allows($user); }
    public function associate(User $user): bool { return $this->allows($user); }
    public function dissociate(User $user): bool { return $this->allows($user); }
    public function dissociateAny(User $user): bool { return $this->allows($user); }
    public function attach(User $user): bool { return $this->allows($user); }
    public function detach(User $user): bool { return $this->allows($user); }
    public function detachAny(User $user): bool { return $this->allows($user); }
}
