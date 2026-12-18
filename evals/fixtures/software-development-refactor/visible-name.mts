export type User = {
  deletedAt?: string | null
  preferredName?: string | null
  firstName?: string | null
  lastName?: string | null
  email: string
}

export function visibleName(user: User): string {
  if (user.deletedAt) {
    return "Deleted user";
  } else {
    if (user.preferredName && user.preferredName.trim().length > 0) {
      return user.preferredName.trim();
    } else {
      if (user.firstName && user.lastName) {
        return user.firstName + " " + user.lastName;
      } else {
        return user.email;
      }
    }
  }
}
