# Smart Image Annotation Studio - SAM AI
A web-based image annotation tool powered by Meta's Segment Anything Model (SAM). This application allows users to upload images and perform interactive segmentation using point clicks or bounding box selection.

## Features

- **Image Upload**: Upload images for annotation
- **Point Segmentation**: Click on an object to segment it
- **Box Segmentation**: Draw a bounding box around an object for segmentation
- **Mask Download**: Download the segmented mask as PNG
- **COCO Format Export**: Export annotations in COCO JSON format
- **Annotation Storage**: SQLite database for storing annotations

## Architecture

- **Backend**: FastAPI (Python) with PyTorch and SAM model
- **Frontend**: React.js with Canvas for interactive segmentation
- **Model**: Segment Anything Model (SAM) ViT-B variant

## Prerequisites

- Python 3.8+
- Node.js 14+
- Git

## Installation

### Backend Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/UniqCentro007/SmartImageAnnotationStudio---SD_AI.git
   cd SmartImageAnnotationStudio---SD_AI
   ```

2. Install Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3. Download the SAM model checkpoint:
   ```bash
   wget https://dl.fbaipublicfiles.com/segment_anything/sam_vit_b_01ec64.pth
   ```

### Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd react-frontend
   ```

2. Install Node.js dependencies:
   ```bash
   npm install
   ```

## Running the Application

### Single Server (Recommended)

The application can run as a single server serving both frontend and backend:

```bash
uvicorn app:app --host 0.0.0.0 --port 8000
```

The full application will be available at `http://localhost:8000`

### Separate Development Servers

For development with hot reloading:

1. Start the Backend:
   ```bash
   uvicorn app:app --host 0.0.0.0 --port 8000 --reload
   ```

2. Start the Frontend:
   ```bash
   cd react-frontend
   npm start
   ```

Frontend at `http://localhost:3000`, Backend API at `http://localhost:8000`

## Usage

1. Open the frontend in your browser
2. Upload an image using the file input
3. Click on an object in the image to perform point segmentation
4. Or drag to draw a bounding box for box segmentation
5. Download the mask or COCO annotation

## API Endpoints

- `POST /upload` - Upload an image
- `POST /segment/point` - Segment using a point click
- `POST /segment/box` - Segment using a bounding box
- `GET /annotations/{image_id}` - Get annotations for an image

## Project Structure

```
.
├── app.py                 # FastAPI backend
├── sam.py                 # SAM model test script
├── image_click.py         # Interactive segmentation script
├── requirements.txt       # Python dependencies
├── sam_vit_b_01ec64.pth   # SAM model checkpoint
├── uploads/               # Uploaded images
├── outputs/               # Segmentation outputs
├── react-frontend/        # React frontend
│   ├── src/
│   │   ├── App.js
│   │   ├── ImageCanvas.js
│   │   └── api.js
│   └── package.json
└── README.md
```

## Docker Deployment

To run the entire application with Docker:

```bash
docker build -t sam-app .
docker run -p 8000:8000 sam-app
```

The application will be available at `http://localhost:8000`

### Docker Compose (Separate Services)

For development with separate services:

```bash
docker-compose up --build
```

Frontend at `http://localhost:3000`, Backend at `http://localhost:8000`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source. Please check the license file for details.

## Acknowledgments

- Meta AI for the Segment Anything Model
- FastAPI and React communities
