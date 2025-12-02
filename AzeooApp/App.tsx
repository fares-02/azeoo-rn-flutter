/**
 * AZEOO App - Integration React Native avec Flutter SDK
 *
 * Cette application démontre l'intégration du SDK Flutter AZEOO
 * dans une application React Native avec une navigation par onglets.
 */

import React, { useState } from 'react';
import { StatusBar, Text } from 'react-native';
import { NavigationContainer } from '@react-navigation/native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { UserIdInputScreen } from './src/screens/UserIdInputScreen';
import { ProfileScreen } from './src/screens/ProfileScreen';

const Tab = createBottomTabNavigator();

function App() {
  const [userId, setUserId] = useState(1);
  const [navigationRef, setNavigationRef] = useState<any>(null);

  const handleSaveUserId = (newUserId: number) => {
    setUserId(newUserId);
  };

  const handleNavigateToProfile = () => {
    navigationRef?.navigate('Profile');
  };

  return (
    <SafeAreaProvider>
      <StatusBar barStyle="dark-content" backgroundColor="#fff" />
      <NavigationContainer ref={setNavigationRef}>
        <Tab.Navigator
          screenOptions={{
            tabBarActiveTintColor: '#FF9500',
            tabBarInactiveTintColor: '#999',
            headerShown: true,
            headerStyle: {
              backgroundColor: '#FF9500',
            },
            headerTintColor: '#fff',
            headerTitleStyle: {
              fontWeight: 'bold',
            },
          }}
        >
          <Tab.Screen
            name="Configuration"
            options={{
              tabBarLabel: 'Configuration',
              tabBarIcon: ({ color }) => (
                <TabIcon icon="⚙️" color={color} />
              ),
            }}
          >
            {() => (
              <UserIdInputScreen
                currentUserId={userId}
                onSaveUserId={handleSaveUserId}
                onNavigateToProfile={handleNavigateToProfile}
              />
            )}
          </Tab.Screen>
          <Tab.Screen
            name="Profile"
            options={{
              tabBarLabel: 'Profil',
              tabBarIcon: ({ color }) => (
                <TabIcon icon="👤" color={color} />
              ),
            }}
          >
            {() => <ProfileScreen userId={userId} />}
          </Tab.Screen>
        </Tab.Navigator>
      </NavigationContainer>
    </SafeAreaProvider>
  );
}

// Composant simple pour les icônes d'onglets
const TabIcon: React.FC<{ icon: string; color: string }> = ({ icon }) => (
  <Text style={{ fontSize: 24 }}>{icon}</Text>
);

export default App;
