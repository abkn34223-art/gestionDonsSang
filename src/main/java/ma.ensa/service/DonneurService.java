package ma.ensa.service;

import ma.ensa.dao.DonneurDAO;
import ma.ensa.dao.UtilisateurDAO;
import ma.ensa.dao.RendezVousDAO;
import ma.ensa.model.Donneur;
import ma.ensa.model.Utilisateur;
import ma.ensa.model.RendezVous;
import java.util.List;
import ma.ensa.model.Role;
import org.mindrot.jbcrypt.BCrypt;
import java.time.Period;
import java.time.LocalDate;

public class DonneurService {
    private DonneurDAO donneurDAO = new DonneurDAO();
    private UtilisateurDAO utilisateurDAO = new UtilisateurDAO();
    private RendezVousDAO rendezVousDAO = new RendezVousDAO();
    public List<Donneur> listerDonneurs() {return donneurDAO.findAll();}

    public Donneur chercherDonneur(Long id) {return donneurDAO.findById(id);}

    public void ajouterDonneur(String nom, String prenom, String email,
                               String motDePasse, LocalDate dateNaissance,
                               String telephone, String groupeSanguin,
                               String adresse) {
        if (nom == null || nom.trim().isEmpty() || prenom == null || prenom.trim().isEmpty()) {
            throw new RuntimeException("Le nom et le prénom sont obligatoires !");}
        if (email == null || email.trim().isEmpty()) {throw new RuntimeException("L'email est obligatoire !");}
        if (motDePasse == null || motDePasse.length() < 8) {
            throw new RuntimeException("Le mot de passe doit contenir au moins 8 caractères !");}
        if (dateNaissance == null || Period.between(dateNaissance, LocalDate.now()).getYears() < 18) {
            throw new RuntimeException("Le donneur doit avoir au moins 18 ans !");}
        if (utilisateurDAO.findByEmail(email.trim()) != null) {
            throw new RuntimeException("Cette adresse email existe déjà !");}
        Utilisateur utilisateur = new Utilisateur();
        utilisateur.setNom(nom.trim());
        utilisateur.setPrenom(prenom.trim());
        utilisateur.setEmail(email.trim());
        utilisateur.setMotDePasse(BCrypt.hashpw(motDePasse, BCrypt.gensalt()));
        utilisateur.setRole(Role.DONNEUR);
        Donneur donneur = new Donneur();
        donneur.setDateNaissance(dateNaissance);
        donneur.setTelephone(telephone);
        donneur.setGroupeSanguin(groupeSanguin);
        donneur.setAdresse(adresse);
        donneurDAO.ajouterAvecUtilisateur(utilisateur, donneur);
    }

    public void modifierDonneur(
            Long id,
            String nom,
            String prenom,
            String email,
            String telephone,
            String groupeSanguin,
            String adresse) {
        Donneur donneur = donneurDAO.findById(id);

        if (donneur == null) {throw new RuntimeException("Donneur introuvable !");}
        Utilisateur utilisateur = donneur.getUtilisateur();
        if (email == null || email.trim().isEmpty()) {
            throw new RuntimeException("L'email est obligatoire !");}
        if (utilisateurDAO.emailExiste(email, utilisateur.getId())) {
            throw new RuntimeException("Cet email est déjà utilisé par un autre utilisateur !");}

        utilisateur.setNom(nom);
        utilisateur.setPrenom(prenom);
        utilisateur.setEmail(email);
        donneur.setTelephone(telephone);
        donneur.setGroupeSanguin(groupeSanguin);
        donneur.setAdresse(adresse);
        utilisateurDAO.update(utilisateur);
        donneurDAO.update(donneur);
    }

    public boolean possedeDesRendezVous(Long donneurId) {
        List<RendezVous> rendezVous = rendezVousDAO.listerParDonneur(donneurId);
        return !rendezVous.isEmpty();
    }

    public void supprimerDonneur(Long id) {
        Donneur donneur = donneurDAO.findById(id);
        if (donneur == null) {throw new RuntimeException("Donneur n'existe pas !");}
        // Vérifier qu'il ne possède aucun rendez-vous
        if (possedeDesRendezVous(id)) {
            throw new RuntimeException("Impossible de supprimer ce donneur : il possède des rendez-vous !");
        }
        //  Supprimer le donneur et son compte utilisateur
        donneurDAO.supprimerDonneurEtUtilisateur(id);
    }
    public Donneur chercherParUtilisateurId(Long utilisateurId) {
        return donneurDAO.findByUtilisateurId(utilisateurId);
    }
}