const express = require('express');
const router = express.Router();

const multer = require('multer');
const path = require('path');
const fs = require('fs');

const {
    createUser,
    loginUser,
    updateUser,
    deleteUser,
    getUser
} = require('../controllers/userController');

const uploadDir = path.join(__dirname, '..', 'uploads');
fs.mkdirSync(uploadDir, { recursive: true });

const storage = multer.diskStorage({
    destination: (req, file, cb) => cb(null, uploadDir),
    filename: (req, file, cb) => {
        const ext = path.extname(file.originalname).toLowerCase();
        cb(null, `${Date.now()}-${Math.round(Math.random() * 1e9)}${ext}`);
    }
});

const upload = multer({
    storage,
    limits: { fileSize: 5 * 1024 * 1024 }, // 5 MB
    fileFilter: (req, file, cb) => {
        const allowed = ['image/jpeg', 'image/png', 'image/webp'];
        if (allowed.includes(file.mimetype)) {
            cb(null, true);
        } else {
            cb(new Error('Formato immagine non supportato'));
        }
    }
});

function uploadImmagine(req, res, next) {
    upload.single('immagine')(req, res, (err) => {
        if (err) {
            return res.status(400).json({ error: err.message || 'Errore durante il caricamento immagine' });
        }
        next();
    });
}

// ---------------------------------------------------------------------------
//                              GESTIONE UTENTE
// ---------------------------------------------------------------------------

router.post('/user', uploadImmagine, createUser);
router.post('/user/login', loginUser);
router.put('/user/:id', uploadImmagine, updateUser);
router.delete('/user/:id', deleteUser);
router.get('/user/:id', getUser);

module.exports = router;