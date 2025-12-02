import React, { useEffect } from 'react';
import {
  requireNativeComponent,
  UIManager,
  Platform,
  ViewStyle,
  NativeModules,
} from 'react-native';

interface FlutterProfileViewProps {
  userId: number;
  style?: ViewStyle;
}

// Component natif Flutter
const NativeFlutterProfileView = requireNativeComponent<FlutterProfileViewProps>(
  'FlutterProfileView'
);

// Module natif pour les méthodes
const { FlutterProfileModule } = NativeModules;

/**
 * Composant React Native qui affiche le profil utilisateur via Flutter
 */
export const FlutterProfileView: React.FC<FlutterProfileViewProps> = ({
  userId,
  style,
}) => {
  useEffect(() => {
    // Initialiser Flutter au premier montage
    FlutterProfileModule?.initializeFlutter()
      .then(() => {
        console.log('Flutter initialized successfully');
      })
      .catch((error: Error) => {
        console.error('Failed to initialize Flutter:', error);
      });
  }, []);

  useEffect(() => {
    // Charger le profil quand userId change
    if (userId) {
      FlutterProfileModule?.loadProfile(userId)
        .then(() => {
          console.log(`Profile loaded for userId: ${userId}`);
        })
        .catch((error: Error) => {
          console.error('Failed to load profile:', error);
        });
    }
  }, [userId]);

  return (
    <NativeFlutterProfileView
      userId={userId}
      style={[{ flex: 1 }, style]}
    />
  );
};
