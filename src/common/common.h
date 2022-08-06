#include <list>
#include <unordered_map>

using namespace std;

template <class T>
struct QList{
    list<T> Ts;
    unordered_map<T, typename list<T>::const_iterator> TMap;

    void push_back(T value) {
        Ts.push_back(value);
        TMap[value] = --Ts.end();
    }
    void pop_back(){
        TMap.erase(Ts.back());
        Ts.pop_back();
    }
    void push_front(T value){
        Ts.push_front(value);
        TMap[value] = Ts.begin();
    }

    typename list<T>::const_iterator remove(T value){
        typename list<T>::const_iterator it = Ts.erase(TMap[value]);
        TMap.erase(value);
        return it;
    }

    typename list<T>::const_iterator insert(typename list<T>::const_iterator pos, const T& value){
        typename list<T>::const_iterator it = Ts.insert(pos, value);
        TMap[value] = it;
        return it;
    }

    typename list<T>::const_iterator erase(typename list<T>::const_iterator pos){
        TMap.erase(*pos);
        return Ts.erase(pos);
    }

    typename list<T>::const_iterator begin() const{
        return Ts.begin();
    }


    typename list<T>::const_iterator end() const{
        return Ts.end();
    }

    T start(){
        return Ts.front();
    }

    T back(){
        return Ts.back();
    }

    bool empty() const{
        return Ts.empty();
    }

    uint32_t size() const{
        return Ts.size();
    }
<<<<<<< HEAD

    void clear(){
        Ts.clear();
        TMap.clear();
    }
=======
>>>>>>> 3fc761bc45c82337c60b9e777a5bb6bccee36025
};
