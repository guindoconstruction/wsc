'use client';

import { useState } from 'react';
import { Map, Clock, DollarSign, TrendingUp, Leaf, FileText } from 'lucide-react';

const navigationItems = [
  { name: 'Zone', icon: Map, href: '#zone' },
  { name: 'Timeline', icon: Clock, href: '#timeline' },
  { name: 'Coûts', icon: DollarSign, href: '#costs' },
  { name: 'Financier', icon: TrendingUp, href: '#financial' },
  { name: 'ESG', icon: Leaf, href: '#esg' },
  { name: 'Plans', icon: FileText, href: '#plans' },
];

export default function Navigation() {
  const [activeTab, setActiveTab] = useState('Zone');

  return (
    <nav className="bg-white shadow-sm border-b border-gray-200">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between h-16">
          <div className="flex items-center">
            <h1 className="text-xl font-semibold text-gray-900">
              Retour à la ville · Secteur Nord-Est
            </h1>
          </div>
          
          <div className="flex items-center space-x-1">
            {navigationItems.map((item) => {
              const Icon = item.icon;
              return (
                <button
                  key={item.name}
                  onClick={() => setActiveTab(item.name)}
                  className={`px-4 py-2 rounded-md text-sm font-medium transition-colors ${
                    activeTab === item.name
                      ? 'bg-blue-100 text-blue-700'
                      : 'text-gray-500 hover:text-gray-700 hover:bg-gray-50'
                  }`}
                >
                  <div className="flex items-center space-x-2">
                    <Icon className="w-4 h-4" />
                    <span>{item.name}</span>
                  </div>
                </button>
              );
            })}
          </div>

          <div className="flex items-center">
            <button className="px-3 py-1 text-sm font-medium text-gray-700 bg-gray-100 rounded-md">
              FR
            </button>
          </div>
        </div>
      </div>
    </nav>
  );
}
