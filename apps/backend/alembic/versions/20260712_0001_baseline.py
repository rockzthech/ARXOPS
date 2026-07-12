"""Establish the ARXOPS migration lineage."""

revision = "20260712_0001"
down_revision = None
branch_labels = None
depends_on = None


def upgrade() -> None:
    """Record the initial migration boundary before domain tables are introduced."""


def downgrade() -> None:
    """The initial revision creates no schema objects."""
