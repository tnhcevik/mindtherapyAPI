function fn() {
  var env = karate.env; // get java system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev'; // a custom 'intelligent' default

  }
  var config = { // base config JSON
    baseURL: 'https://dev.api.mindtherapycounselling.com/api/v1/',

  };
  if (env == 'stage') {

  } else if (env == 'e2e') {

  }
  karate.configure('connectTimeout', 25000);
  karate.configure('readTimeout', 25000);
  return config;
}

