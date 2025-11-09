import '../data/daos/list_dao.dart';
import '../data/daos/task_dao.dart';
import '../model/list_model.dart';
import '../model/task_model.dart';


class TaskRepository {
  final ListDao _listDao;
  final TaskDao _taskDao;

  TaskRepository({ListDao? listDao, TaskDao? taskDao})
      : _listDao = listDao ?? ListDao(),
        _taskDao = taskDao ?? TaskDao();

  // Lists
  Future<int> createList(TaskListModel list) => _listDao.insert(list);
  Future<List<TaskListModel>> getLists() => _listDao.getAll();
  Future<int> renameList(TaskListModel list) => _listDao.update(list);
  Future<int> deleteList(int id) => _listDao.delete(id);

  // Tasks
  Future<int> addTask(TaskModel t) => _taskDao.insert(t);
  Future<List<TaskModel>> getTasksByList(int listId) => _taskDao.getByList(listId);
  Future<List<TaskModel>> searchTasks(String q) => _taskDao.search(q);
  Future<int> updateTask(TaskModel t) => _taskDao.update(t);
  Future<int> deleteTask(int id) => _taskDao.delete(id);
}
