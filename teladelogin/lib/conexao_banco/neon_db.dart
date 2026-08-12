import 'package:postgres/postgres.dart';

class NeonDatabase {
  static Future<Connection> connect() async {
    final endpoint = Endpoint(
      host: 'ep-flat-waterfall-axfg23oj.c-4.us-east-2.aws.neon.tech',
      database: 'neondb',
      username: 'neondb_owner',
      password: 'npg_aQoRJky5W9un',
      port: 5432,
    );

    return await Connection.open(
      endpoint,
      settings: const ConnectionSettings(
        sslMode: SslMode.require,
      ),
    );
  }
}
 