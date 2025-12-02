import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, NativeModules, Alert } from 'react-native';

interface ProfileScreenProps {
  userId: number;
}

const { FlutterLauncher } = NativeModules;

export const ProfileScreen: React.FC<ProfileScreenProps> = ({ userId }) => {
  const openFlutterProfile = async () => {
    try {
      if (!FlutterLauncher) {
        Alert.alert('Erreur', 'Module Flutter non disponible');
        return;
      }

      await FlutterLauncher.openProfile(userId);
    } catch (error) {
      console.error('Error opening Flutter profile:', error);
      Alert.alert(
        'Erreur',
        'Impossible d\'ouvrir le profil Flutter'
      );
    }
  };

  return (
    <View style={styles.container}>
      <View style={styles.content}>
        <Text style={styles.title}>Profil Utilisateur</Text>
        <Text style={styles.subtitle}>User ID: {userId}</Text>

        <TouchableOpacity style={styles.button} onPress={openFlutterProfile}>
          <Text style={styles.buttonText}>Ouvrir le profil</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#fff',
  },
  content: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 24,
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#333',
    marginBottom: 8,
  },
  subtitle: {
    fontSize: 18,
    color: '#666',
    marginBottom: 32,
  },
  button: {
    backgroundColor: '#FF9500',
    paddingHorizontal: 32,
    paddingVertical: 16,
    borderRadius: 12,
    elevation: 2,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
  },
  buttonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: '600',
  },
});
