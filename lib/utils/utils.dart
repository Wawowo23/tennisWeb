class Utils {
  
  static String conviertePuntos(int puntos) {
    switch(puntos){
      case 0:
        return '00';
        
      case 1:
        return '15';
        
      case 2:
        return '30';
      case 3:
        return '40';
      case 4:
        return 'V';

      case _:
        return '';
      
    }

  }
}