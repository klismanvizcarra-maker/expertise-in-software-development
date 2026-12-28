# Referencia Técnica: React Native + Expo

> Checklist y patrones rápidos para navegación, almacenamiento, rendimiento y releases con EAS Build.

## 1. Navegación y Layout (Expo Router)

- Evitar redirecciones en `useEffect` antes de que el layout esté montado; usar `<Redirect href="..." />` o comprobar `rootNavigationState?.key`.
- Respetar safe areas con `useSafeAreaInsets()` en header y footer (incluyendo barra de estado translúcida en Android).
- Usar `useWindowDimensions()` en lugar de `Dimensions.get('window')` para soportar rotación y pantalla dividida.

## 2. Estado, Almacenamiento y Seguridad

- Usar `Expo SecureStore` exclusivamente para tokens/secretos; nunca guardar JWT en `AsyncStorage` ni `MMKV` sin cifrar.
- Configurar `TanStack Query` con `retry` acotado, `staleTime` explícito e invalidación al volver a foreground (`AppState`).
- Mantener listas largas en `FlashList`/`FlatList` con `keyExtractor` estable y sin funciones anónimas pesadas por fila.

## 3. Build, Variables y Publicación (EAS)

- Toda variable pública en cliente debe llevar prefijo `EXPO_PUBLIC_` y nunca contener secretos privados.
- Definir perfiles separados (`development`, `preview`, `production`) en `eas.json`.
- Verificar compatibilidad de módulos nativos con New Architecture antes de actualizar el SDK de Expo.
