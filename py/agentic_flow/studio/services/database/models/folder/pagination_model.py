from fastapi_pagination import Page

from studio.helpers.base_model import BaseModel
from studio.services.database.models.flow.model import Flow
from studio.services.database.models.folder.model import FolderRead


class FolderWithPaginatedFlows(BaseModel):
    folder: FolderRead
    flows: Page[Flow]
