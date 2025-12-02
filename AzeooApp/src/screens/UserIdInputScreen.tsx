import React, { useState } from 'react';
import {
  View,
  Text,
  TextInput,
  TouchableOpacity,
  StyleSheet,
  Alert,
  ScrollView,
} from 'react-native';

interface UserIdInputScreenProps {
  currentUserId: number;
  onSaveUserId: (userId: number) => void;
  onNavigateToProfile: () => void;
}

export const UserIdInputScreen: React.FC<UserIdInputScreenProps> = ({
  currentUserId,
  onSaveUserId,
  onNavigateToProfile,
}) => {
  const [inputValue, setInputValue] = useState(currentUserId.toString());

  const handleSave = () => {
    const userId = parseInt(inputValue, 10);

    if (isNaN(userId) || userId <= 0) {
      Alert.alert('Erreur', 'Veuillez entrer un ID valide (nombre positif)');
      return;
    }

    onSaveUserId(userId);
    onNavigateToProfile();
  };

  return (
    <ScrollView style={styles.container} contentContainerStyle={styles.contentContainer}>
      <View style={styles.header}>
        <Text style={styles.title}>Configuration du profil</Text>
        <Text style={styles.subtitle}>Entrez l'ID de l'utilisateur à afficher</Text>
      </View>

      <View style={styles.inputSection}>
        <Text style={styles.label}>User ID</Text>
        <TextInput
          style={styles.input}
          value={inputValue}
          onChangeText={setInputValue}
          keyboardType="number-pad"
          placeholder="Ex: 1 ou 3"
          placeholderTextColor="#999"
          textAlign="center"
        />

        <TouchableOpacity
          style={styles.saveButton}
          onPress={handleSave}
          activeOpacity={0.8}
        >
          <Text style={styles.saveButtonText}>Sauvegarder</Text>
        </TouchableOpacity>
      </View>

      <View style={styles.currentUserBox}>
        <Text style={styles.currentUserText}>
          User ID actuel : {currentUserId}
        </Text>
      </View>
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#fff',
  },
  contentContainer: {
    padding: 24,
  },
  header: {
    alignItems: 'center',
    marginTop: 40,
    marginBottom: 40,
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#333',
    marginBottom: 8,
  },
  subtitle: {
    fontSize: 16,
    color: '#666',
    textAlign: 'center',
  },
  inputSection: {
    marginBottom: 32,
  },
  label: {
    fontSize: 14,
    color: '#666',
    marginBottom: 8,
    fontWeight: '500',
  },
  input: {
    borderWidth: 2,
    borderColor: '#FF9500',
    borderRadius: 12,
    padding: 16,
    fontSize: 24,
    fontWeight: 'bold',
    color: '#333',
    marginBottom: 24,
  },
  saveButton: {
    backgroundColor: '#FF9500',
    borderRadius: 12,
    padding: 16,
    alignItems: 'center',
    elevation: 2,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
  },
  saveButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: '600',
  },
  currentUserBox: {
    backgroundColor: '#F5F5F5',
    borderRadius: 8,
    padding: 12,
    alignItems: 'center',
  },
  currentUserText: {
    color: '#4CAF50',
    fontWeight: '500',
    fontSize: 14,
  },
});
