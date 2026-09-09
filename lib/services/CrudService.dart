abstract class CrudService<E> {
  Future<E> save(E e) ;
  Future<List<E>> findAll();
  Future<int> removeById(int id);
  Future<int> removeEntity(E e);
  Future<int> updateEntity(E e);
}
