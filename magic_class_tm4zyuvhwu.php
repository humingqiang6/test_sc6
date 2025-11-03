<?php

/**
 * A PHP class demonstrating magic properties and methods
 */
class MagicClass
{
    // Regular properties
    private $data = [];
    
    // Magic property - allows dynamic property access
    public function __get($name)
    {
        echo "Getting property: $name\n";
        if (array_key_exists($name, $this->data)) {
            return $this->data[$name];
        }
        return null;
    }
    
    // Magic method to set dynamic properties
    public function __set($name, $value)
    {
        echo "Setting property: $name to $value\n";
        $this->data[$name] = $value;
    }
    
    // Magic method to check if a property exists
    public function __isset($name)
    {
        echo "Checking if property exists: $name\n";
        return isset($this->data[$name]);
    }
    
    // Magic method to unset a property
    public function __unset($name)
    {
        echo "Unsetting property: $name\n";
        unset($this->data[$name]);
    }
    
    // Magic method for calling undefined methods
    public function __call($name, $arguments)
    {
        echo "Calling undefined method: $name with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from __call for method: $name";
    }
    
    // Magic method for static calls to undefined methods
    public static function __callStatic($name, $arguments)
    {
        echo "Calling undefined static method: $name with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from __callStatic for method: $name";
    }
    
    // Magic method called when object is treated as string
    public function __toString()
    {
        return "This is an instance of MagicClass with data: " . json_encode($this->data);
    }
    
    // Magic method called during serialization
    public function __sleep()
    {
        echo "Object is being serialized\n";
        return array_keys($this->data);
    }
    
    // Magic method called after unserialization
    public function __wakeup()
    {
        echo "Object has been unserialized\n";
        if (!isset($this->data)) {
            $this->data = [];
        }
    }
    
    // Magic method called when object is cloned
    public function __clone()
    {
        echo "Object is being cloned\n";
        // Create a new copy of the data array
        $this->data = unserialize(serialize($this->data));
    }
    
    // Magic method called when object is created from array
    public function __set_state($properties)
    {
        echo "Setting object state from array\n";
        $obj = new self();
        $obj->data = $properties['data'];
        return $obj;
    }
    
    // Magic method to get all properties as array
    public function __debugInfo()
    {
        return [
            'properties' => $this->data,
            'property_count' => count($this->data)
        ];
    }
}

// Example usage:
/*
$obj = new MagicClass();

// Using magic __set
$obj->dynamicProperty = "Hello World";

// Using magic __get
echo $obj->dynamicProperty;

// Using magic __call
$obj->someUndefinedMethod("arg1", "arg2");

// Using magic __toString
echo $obj;
*/
?>