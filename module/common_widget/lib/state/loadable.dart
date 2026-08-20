class Loadable<T> {
  T? data;
  bool loading = true;
  bool error = false;

  Loadable();

  void setDataOrError(T? newData) {
    if (newData == null) {
      setError();
    } else {
      setData(newData);
    }
  }

  void setData(T newData) {
    data = newData;
    loading = false;
    error = false;
  }

  void setLoading() {
    data = null;
    loading = true;
    error = false;
  }

  void setError() {
    data = null;
    loading = false;
    error = true;
  }
}
