export type Token = Readonly<{
  id: string
  ownerId: string
  expiresAt: number | null
  revoked: boolean
}>

export function expiringTokenIds(
  tokens: readonly Token[],
  userId: string,
  now: number,
  days: number
): string[] {
  return []
}
