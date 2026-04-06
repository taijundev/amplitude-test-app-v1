import { useState } from 'react';
import { Plus, Trash2, Settings, ChevronDown } from 'lucide-react';
import { Button } from './components/ui/button';
import { Input } from './components/ui/input';
import { Label } from './components/ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './components/ui/select';
import { Card, CardContent, CardHeader, CardTitle } from './components/ui/card';
import { ArrayInput } from './components/ArrayInput';
import { Collapsible, CollapsibleContent, CollapsibleTrigger } from './components/ui/collapsible';

type DataType = 'String' | 'Number' | 'Boolean' | 'Array';

interface EventProperty {
  id: string;
  name: string;
  dataType: DataType;
  value: string | string[];
}

function App() {
  const [userId, setUserId] = useState('');
  const [userPropertyName, setUserPropertyName] = useState('');
  const [userPropertyType, setUserPropertyType] = useState<DataType>('String');
  const [userPropertyValue, setUserPropertyValue] = useState<string | string[]>('');
  
  const [eventName, setEventName] = useState('');
  const [eventProperties, setEventProperties] = useState<EventProperty[]>([]);

  const [userIdOpen, setUserIdOpen] = useState(false);
  const [userPropertyOpen, setUserPropertyOpen] = useState(false);
  const [eventOpen, setEventOpen] = useState(false);

  const handleSetUserId = () => {
    console.log('Set User ID:', userId);
    alert(`User ID 설정: ${userId}`);
  };

  const handleSetUserProperty = () => {
    console.log('Set User Property:', {
      name: userPropertyName,
      type: userPropertyType,
      value: userPropertyValue
    });
    alert(`User Property 설정:\n이름: ${userPropertyName}\n타입: ${userPropertyType}\n값: ${userPropertyValue}`);
  };

  const handleAddEventProperty = () => {
    const newProperty: EventProperty = {
      id: Date.now().toString(),
      name: '',
      dataType: 'String',
      value: ''
    };
    setEventProperties([...eventProperties, newProperty]);
  };

  const handleRemoveEventProperty = (id: string) => {
    setEventProperties(eventProperties.filter(prop => prop.id !== id));
  };

  const handleUpdateEventProperty = (id: string, field: keyof EventProperty, value: string | DataType | string[]) => {
    setEventProperties(eventProperties.map(prop => 
      prop.id === id ? { ...prop, [field]: value } : prop
    ));
  };

  const handleSendEvent = () => {
    console.log('Send Event:', {
      eventName,
      properties: eventProperties
    });
    alert(`Event 전송:\nEvent Name: ${eventName}\nProperties: ${JSON.stringify(eventProperties, null, 2)}`);
  };

  return (
    <div className="min-h-screen bg-gray-50">
      {/* 배너 */}
      <div className="bg-gradient-to-r from-purple-600 to-blue-600 text-white p-6 shadow-lg">
        <h1 className="text-2xl font-bold text-center">Amplitude Test UI</h1>
        <p className="text-center text-purple-100 mt-1">Analytics & Experiment</p>
      </div>

      <div className="p-4 space-y-4 max-w-2xl mx-auto pb-8">
        {/* User ID 세팅 */}
        <Collapsible open={userIdOpen} onOpenChange={setUserIdOpen}>
          <Card>
            <CollapsibleTrigger asChild>
              <CardHeader className="cursor-pointer hover:bg-gray-50 transition-colors">
                <div className="flex items-center justify-between">
                  <CardTitle>User ID</CardTitle>
                  <ChevronDown className={`w-5 h-5 transition-transform ${userIdOpen ? 'rotate-180' : ''}`} />
                </div>
              </CardHeader>
            </CollapsibleTrigger>
            <CollapsibleContent>
              <CardContent className="space-y-3">
                <div>
                  <Label htmlFor="userId">User ID</Label>
                  <Input
                    id="userId"
                    placeholder="Enter User ID"
                    value={userId}
                    onChange={(e) => setUserId(e.target.value)}
                    className="mt-1"
                  />
                </div>
                <Button onClick={handleSetUserId} className="w-full bg-blue-600 hover:bg-blue-700">
                  Set
                </Button>
              </CardContent>
            </CollapsibleContent>
          </Card>
        </Collapsible>

        {/* User Property 세팅 */}
        <Collapsible open={userPropertyOpen} onOpenChange={setUserPropertyOpen}>
          <Card>
            <CollapsibleTrigger asChild>
              <CardHeader className="cursor-pointer hover:bg-gray-50 transition-colors">
                <div className="flex items-center justify-between">
                  <CardTitle>User Property</CardTitle>
                  <ChevronDown className={`w-5 h-5 transition-transform ${userPropertyOpen ? 'rotate-180' : ''}`} />
                </div>
              </CardHeader>
            </CollapsibleTrigger>
            <CollapsibleContent>
              <CardContent className="space-y-3">
                <div>
                  <Label htmlFor="userPropName">Property Name</Label>
                  <Input
                    id="userPropName"
                    placeholder="Property name"
                    value={userPropertyName}
                    onChange={(e) => setUserPropertyName(e.target.value)}
                    className="mt-1"
                  />
                </div>
                <div>
                  <Label htmlFor="userPropType">Data Type</Label>
                  <Select value={userPropertyType} onValueChange={(value) => {
                    setUserPropertyType(value as DataType);
                    // Reset value when changing type
                    setUserPropertyValue(value === 'Array' ? [] : '');
                  }}>
                    <SelectTrigger id="userPropType" className="mt-1">
                      <SelectValue />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="String">String</SelectItem>
                      <SelectItem value="Number">Number</SelectItem>
                      <SelectItem value="Boolean">Boolean</SelectItem>
                      <SelectItem value="Array">Array</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                <div>
                  <Label htmlFor="userPropValue">Property Value</Label>
                  {userPropertyType === 'Array' ? (
                    <ArrayInput
                      value={Array.isArray(userPropertyValue) ? userPropertyValue : []}
                      onChange={(value) => setUserPropertyValue(value)}
                      placeholder="Add array item"
                    />
                  ) : userPropertyType === 'Boolean' ? (
                    <Select 
                      value={typeof userPropertyValue === 'string' ? userPropertyValue : ''} 
                      onValueChange={(value) => setUserPropertyValue(value)}
                    >
                      <SelectTrigger className="mt-1">
                        <SelectValue placeholder="Select true or false" />
                      </SelectTrigger>
                      <SelectContent>
                        <SelectItem value="true">true</SelectItem>
                        <SelectItem value="false">false</SelectItem>
                      </SelectContent>
                    </Select>
                  ) : (
                    <Input
                      id="userPropValue"
                      placeholder="Property value"
                      value={typeof userPropertyValue === 'string' ? userPropertyValue : ''}
                      onChange={(e) => setUserPropertyValue(e.target.value)}
                      className="mt-1"
                    />
                  )}
                </div>
                <Button onClick={handleSetUserProperty} className="w-full bg-blue-600 hover:bg-blue-700">
                  Set
                </Button>
              </CardContent>
            </CollapsibleContent>
          </Card>
        </Collapsible>

        {/* Event 전송 */}
        <Collapsible open={eventOpen} onOpenChange={setEventOpen}>
          <Card>
            <CollapsibleTrigger asChild>
              <CardHeader className="cursor-pointer hover:bg-gray-50 transition-colors">
                <div className="flex items-center justify-between">
                  <CardTitle>Event</CardTitle>
                  <ChevronDown className={`w-5 h-5 transition-transform ${eventOpen ? 'rotate-180' : ''}`} />
                </div>
              </CardHeader>
            </CollapsibleTrigger>
            <CollapsibleContent>
              <CardContent className="space-y-4">
                <div>
                  <Label htmlFor="eventName">Event Name</Label>
                  <Input
                    id="eventName"
                    placeholder="Enter event name"
                    value={eventName}
                    onChange={(e) => setEventName(e.target.value)}
                    className="mt-1"
                  />
                </div>

                {/* Event Properties */}
                <div className="space-y-3">
                  <div className="flex items-center justify-between">
                    <Label>Event Properties</Label>
                    <Button
                      onClick={handleAddEventProperty}
                      size="sm"
                      variant="outline"
                      className="flex items-center gap-1"
                    >
                      <Plus className="w-4 h-4" />
                      Add Property
                    </Button>
                  </div>

                  {eventProperties.length === 0 ? (
                    <div className="text-center py-8 text-gray-400 text-sm border-2 border-dashed rounded-lg">
                      No event properties added yet
                    </div>
                  ) : (
                    <div className="space-y-3">
                      {eventProperties.map((property) => (
                        <div key={property.id} className="border rounded-lg p-3 space-y-2 bg-gray-50">
                          <div className="flex items-center justify-between mb-2">
                            <span className="text-sm font-medium text-gray-700">Property</span>
                            <Button
                              onClick={() => handleRemoveEventProperty(property.id)}
                              size="sm"
                              variant="ghost"
                              className="h-6 w-6 p-0"
                            >
                              <Trash2 className="w-4 h-4 text-red-500" />
                            </Button>
                          </div>
                          
                          <div>
                            <Label className="text-xs">Property Name</Label>
                            <Input
                              placeholder="Property name"
                              value={property.name}
                              onChange={(e) => handleUpdateEventProperty(property.id, 'name', e.target.value)}
                              className="mt-1"
                            />
                          </div>

                          <div>
                            <Label className="text-xs">Data Type</Label>
                            <Select 
                              value={property.dataType} 
                              onValueChange={(value) => {
                                handleUpdateEventProperty(property.id, 'dataType', value as DataType);
                                // Reset value when changing type
                                handleUpdateEventProperty(property.id, 'value', value === 'Array' ? [] : '');
                              }}
                            >
                              <SelectTrigger className="mt-1">
                                <SelectValue />
                              </SelectTrigger>
                              <SelectContent>
                                <SelectItem value="String">String</SelectItem>
                                <SelectItem value="Number">Number</SelectItem>
                                <SelectItem value="Boolean">Boolean</SelectItem>
                                <SelectItem value="Array">Array</SelectItem>
                              </SelectContent>
                            </Select>
                          </div>
                          <div>
                            <Label className="text-xs">Property Value</Label>
                            {property.dataType === 'Array' ? (
                              <ArrayInput
                                value={Array.isArray(property.value) ? property.value : []}
                                onChange={(value) => handleUpdateEventProperty(property.id, 'value', value)}
                                placeholder="Add array item"
                              />
                            ) : property.dataType === 'Boolean' ? (
                              <Select 
                                value={typeof property.value === 'string' ? property.value : ''} 
                                onValueChange={(value) => handleUpdateEventProperty(property.id, 'value', value)}
                              >
                                <SelectTrigger className="mt-1">
                                  <SelectValue placeholder="Select true or false" />
                                </SelectTrigger>
                                <SelectContent>
                                  <SelectItem value="true">true</SelectItem>
                                  <SelectItem value="false">false</SelectItem>
                                </SelectContent>
                              </Select>
                            ) : (
                              <Input
                                placeholder="Value"
                                value={typeof property.value === 'string' ? property.value : ''}
                                onChange={(e) => handleUpdateEventProperty(property.id, 'value', e.target.value)}
                                className="mt-1"
                              />
                            )}
                          </div>
                        </div>
                      ))}
                    </div>
                  )}
                </div>

                <Button onClick={handleSendEvent} className="w-full bg-blue-600 hover:bg-blue-700">
                  Send
                </Button>
              </CardContent>
            </CollapsibleContent>
          </Card>
        </Collapsible>
      </div>

      {/* Settings 버튼 */}
      <button
        className="fixed bottom-6 right-6 bg-blue-600 hover:bg-blue-700 text-white p-4 rounded-full shadow-lg transition-all hover:scale-110"
        onClick={() => alert('Settings')}
      >
        <Settings className="w-6 h-6" />
      </button>
    </div>
  );
}

export default App;