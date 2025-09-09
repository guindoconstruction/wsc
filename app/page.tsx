import Navigation from '@/components/Navigation';
import StatCard from '@/components/StatCard';
import { 
  Mountain, 
  Building2, 
  Building, 
  BarChart3, 
  Users, 
  Briefcase, 
  Handshake, 
  HardHat, 
  UserCheck, 
  Users2, 
  TreePine, 
  Road, 
  Car, 
  Bike, 
  Wifi 
} from 'lucide-react';

export default function Home() {
  const stats = [
    { icon: Mountain, label: 'Hectares totaux', value: '47', unit: 'ha' },
    { icon: Building2, label: 'Constructible', value: '14.1', unit: 'ha' },
    { icon: Building, label: 'Surface bâtie', value: '472 000', unit: 'm²' },
    { icon: BarChart3, label: 'Densité', value: '6 090', unit: 'm²/ha' },
    { icon: Users, label: 'Population max', value: '15 200' },
    { icon: Briefcase, label: 'Emplois directs', value: '1 860' },
    { icon: Handshake, label: 'Emplois indirects', value: '3 720' },
    { icon: HardHat, label: 'Pic emplois chantier', value: '850' },
    { icon: UserCheck, label: 'Emplois', value: '1 860' },
    { icon: Users2, label: 'Visiteurs mensuels', value: '2 500' },
    { icon: TreePine, label: 'Espaces verts', value: '33', unit: 'ha' },
    { icon: Road, label: 'Voirie', value: '6', unit: 'km' },
    { icon: Car, label: 'Places parking', value: '3 300' },
    { icon: Bike, label: 'Pistes cyclables', value: '3,6', unit: 'km' },
    { icon: Wifi, label: 'Capteurs IoT', value: '120' },
  ];

  return (
    <div className="min-h-screen bg-gray-50">
      <Navigation />
      
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="mb-8">
          <h2 className="text-3xl font-bold text-gray-900 mb-2">
            🏞️ Vue d'ensemble du projet
          </h2>
          <p className="text-gray-600">
            Statistiques complètes du développement urbain du secteur Nord-Est
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5 gap-6">
          {stats.map((stat, index) => (
            <StatCard
              key={index}
              icon={stat.icon}
              label={stat.label}
              value={stat.value}
              unit={stat.unit}
            />
          ))}
        </div>

        <div className="mt-12 bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <h3 className="text-xl font-semibold text-gray-900 mb-4">
            À propos du projet
          </h3>
          <p className="text-gray-600 leading-relaxed">
            Ce projet de développement urbain vise à créer un quartier moderne et durable 
            dans le secteur Nord-Est. Avec 47 hectares au total dont 14.1 hectares constructibles, 
            le projet prévoit une surface bâtie de 472 000 m² pouvant accueillir jusqu'à 15 200 habitants 
            et générer 1 860 emplois directs. Le projet intègre également des espaces verts (33 ha), 
            des infrastructures de transport (6 km de voirie, 3.6 km de pistes cyclables, 3 300 places de parking) 
            et des technologies intelligentes avec 120 capteurs IoT pour un monitoring en temps réel.
          </p>
        </div>
      </main>
    </div>
  );
}
