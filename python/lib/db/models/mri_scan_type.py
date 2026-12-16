from sqlalchemy.orm import Mapped, mapped_column, relationship

import lib.db.models.mri_protocol_check as db_mri_protocol_check
import lib.db.models.mri_scan_protocol_validation_error as db_mri_scan_protocol_validation_error
from lib.db.base import Base


class DbMriScanType(Base):
    __tablename__ = 'mri_scan_type'

    # C-BIG OVERRIDE START
    # Remove when updating to LORIS 27
    id   : Mapped[int] = mapped_column('ID', primary_key=True)
    name : Mapped[str] = mapped_column('Scan_type')
    # C-BIG OVERRIDE END

    protocol_checks : Mapped[list['db_mri_protocol_check.DbMriProtocolCheck']] \
        = relationship('DbMriProtocolCheck', back_populates='scan_type')
    scan_protocol_validation_errors: Mapped[list['db_mri_scan_protocol_validation_error.DbMriScanProtocolValidationError']] \
        = relationship('DbMriScanProtocolValidationError', back_populates='scan_type')
