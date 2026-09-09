abstract class CrudRepository<E> {

  Future<E> addNewEntity(E e);
  Future<List<E>> findAll();
  Future<int> removeById(int id);

}