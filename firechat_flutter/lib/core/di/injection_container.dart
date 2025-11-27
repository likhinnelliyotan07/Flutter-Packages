import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:uuid/uuid.dart';
import '../../data/datasources/firebase_auth_remote_datasource.dart';
import '../../data/datasources/firebase_firestore_datasource.dart';
import '../../data/datasources/firebase_storage_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../data/repositories/story_repository_impl.dart';
import '../../data/repositories/storage_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/repositories/story_repository.dart';
import '../../domain/repositories/storage_repository.dart';
import '../../core/services/media_picker_service.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/chat/chat_bloc.dart';
import '../../presentation/bloc/story/story_bloc.dart';
import '../../presentation/bloc/user/user_bloc.dart';

class InjectionContainer {
  static final InjectionContainer _instance = InjectionContainer._();
  static InjectionContainer get instance => _instance;
  InjectionContainer._();

  // Firebase instances
  late final FirebaseAuth _firebaseAuth;
  late final FirebaseFirestore _firestore;
  late final FirebaseStorage _storage;
  late final GoogleSignIn _googleSignIn;
  late final Uuid _uuid;

  // Data sources
  late final FirebaseAuthRemoteDataSource _authDataSource;
  late final FirebaseFirestoreDataSource _firestoreDataSource;
  late final FirebaseStorageDataSource _storageDataSource;

  // Repositories
  late final AuthRepository _authRepository;
  late final UserRepository _userRepository;
  late final ChatRepository _chatRepository;
  late final StoryRepository _storyRepository;
  late final StorageRepository _storageRepository;

  // Services
  late final MediaPickerService _mediaPickerService;

  // BLoCs
  late final AuthBloc _authBloc;
  late final ChatBloc _chatBloc;
  late final StoryBloc _storyBloc;
  late final UserBloc _userBloc;

  void init() {
    // Initialize Firebase instances
    _firebaseAuth = FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    _storage = FirebaseStorage.instance;
    _googleSignIn = GoogleSignIn();
    _uuid = const Uuid();

    // Initialize data sources
    _authDataSource = FirebaseAuthRemoteDataSourceImpl(
      firebaseAuth: _firebaseAuth,
      googleSignIn: _googleSignIn,
    );
    _firestoreDataSource = FirebaseFirestoreDataSourceImpl(
      firestore: _firestore,
    );
    _storageDataSource = FirebaseStorageDataSourceImpl(
      firebaseStorage: _storage,
      uuid: _uuid,
    );

    // Initialize repositories
    _authRepository = AuthRepositoryImpl(
      authDataSource: _authDataSource,
      firestoreDataSource: _firestoreDataSource,
    );
    _userRepository = UserRepositoryImpl(
      firestoreDataSource: _firestoreDataSource,
      storageDataSource: _storageDataSource,
    );
    _chatRepository = ChatRepositoryImpl(
      firestoreDataSource: _firestoreDataSource,
    );
    _storyRepository = StoryRepositoryImpl(
      firestoreDataSource: _firestoreDataSource,
    );
    _storageRepository = StorageRepositoryImpl(
      storageDataSource: _storageDataSource,
    );

    // Initialize Services
    _mediaPickerService = MediaPickerServiceImpl();

    // Initialize BLoCs
    _authBloc = AuthBloc(authRepository: _authRepository);
    _chatBloc = ChatBloc(chatRepository: _chatRepository);
    _storyBloc = StoryBloc(storyRepository: _storyRepository);
    _userBloc = UserBloc(userRepository: _userRepository);
  }

  // Getters for repositories
  AuthRepository get authRepository => _authRepository;
  UserRepository get userRepository => _userRepository;
  ChatRepository get chatRepository => _chatRepository;
  StoryRepository get storyRepository => _storyRepository;
  StorageRepository get storageRepository => _storageRepository;

  // Getters for Services
  MediaPickerService get mediaPickerService => _mediaPickerService;

  // Getters for BLoCs
  AuthBloc get authBloc => _authBloc;
  ChatBloc get chatBloc => _chatBloc;
  StoryBloc get storyBloc => _storyBloc;
  UserBloc get userBloc => _userBloc;
}
