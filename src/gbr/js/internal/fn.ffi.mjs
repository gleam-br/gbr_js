export const toArray = function (collection) {
  return Array.prototype.slice.call(collection);
};

export const cloneArray = toArray;

export const type = function (value) {
  return value == null
    ? "" + value
    : Object.prototype.toString.call(value).slice(8, -1).toLowerCase();
};

export const is = function (expectedType, value) {
  return expectedType === type(value);
};

export const apply = function (handler, args) {
  return handler.apply(null, args);
};

export const concat = function () {
  const args = toArray(arguments);
  let first = args[0];

  if (!is("array", first) && !is("string", first)) {
    first = args.length ? [first] : [];
  }

  return first.concat.apply(first, args.slice(1));
};

export const partial = function () {
  const args = toArray(arguments);
  const handler = args[0];
  const partialArgs = args.slice(1);

  return function () {
    return apply(handler, concat(partialArgs, toArray(arguments)));
  };
};

export const identity = function (arg) {
  return arg;
};

export const reverse = function (collection) {
  return cloneArray(collection).reverse();
};

const currier = function makeCurry(rightward) {
  return function (handler, arity) {
    if (handler.curried) {
      return handler;
    }

    arity = arity || handler.length;

    const curried = function () {
      const args = toArray(arguments);

      if (args.length >= arity) {
        const finalArgs = rightward ? reverse(args) : identity(args);
        return apply(handler, finalArgs);
      }

      const inner = function () {
        return apply(curried, args.concat(toArray(arguments)));
      };

      inner.curried = true;

      return inner;
    };

    curried.curried = true;

    return curried;
  };
};

export const curry = currier(false);

export const curryRight = currier(true);

export const properties = function (object) {
  const accumulator = [];

  for (const property in object) {
    if (Object.prototype.hasOwnProperty.call(object, property)) {
      accumulator.push(property);
    }
  }

  return accumulator;
};

export const each = function (handler, collection, params) {
  for (let index = 0; index < collection.length; index++) {
    const base = [collection[index], index, collection];
    const callArgs = params !== undefined ? concat(base, params) : base;
    apply(handler, callArgs);
  }
};

export const reduce = function (handler, accumulator, collection, params) {
  each(function (value, index) {
    const base = [accumulator, value, index];
    const callArgs = params !== undefined ? concat(base, params) : base;
    accumulator = apply(handler, callArgs);
  }, collection);

  return accumulator;
};

export const filter = function (expression, collection) {
  return reduce(
    function (accumulator, item, index) {
      if (expression(item, index)) {
        accumulator.push(item);
      }
      return accumulator;
    },
    [],
    collection,
  );
};

export const map = function (handler, collection, params) {
  return reduce(
    function (accumulator, value, index) {
      const base = [value, index, collection];
      const callArgs = params !== undefined ? concat(base, params) : base;
      accumulator.push(apply(handler, callArgs));
      return accumulator;
    },
    [],
    collection,
  );
};

export const pipeline = function () {
  const functions = toArray(arguments);

  return function () {
    return reduce(
      function (args, func) {
        return [apply(func, args)];
      },
      toArray(arguments),
      functions,
    )[0];
  };
};

export const compose = function () {
  return apply(pipeline, reverse(arguments));
};

export const prop = curry(function (name, object) {
  return object[name];
});

export const merge = function () {
  return reduce(
    function (accumulator, value) {
      each(function (property) {
        accumulator[property] = value[property];
      }, properties(value));

      return accumulator;
    },
    {},
    toArray(arguments),
  );
};

export const memoize_serialize = function (values) {
  return type(values[0]) + "|" + JSON.stringify(values[0]);
};

export const memoize = function (handler, serializer) {
  const cache = {};

  return function () {
    const args = toArray(arguments);
    const key = serializer ? serializer(args) : memoize_serialize(args);

    return key in cache ? cache[key] : (cache[key] = apply(handler, args));
  };
};

export const flip = function (handler) {
  return function () {
    return apply(handler, reverse(arguments));
  };
};

export const delay = function (handler, msDelay) {
  return globalThis.setTimeout(handler, msDelay);
};

export const delayFor = flip(delay);

export const delayed = function (handler, msDelay) {
  return function () {
    const callArgs = toArray(arguments);
    return delay(() => apply(handler, callArgs), msDelay);
  };
};

export const delayedFor = flip(delayed);

export const async = compose(partial(delayedFor, 0));

export const throttle = function (handler, msDelay) {
  let throttling;

  return function () {
    const args = toArray(arguments);

    if (throttling) {
      return;
    }

    throttling = delay(function () {
      throttling = false;
      apply(handler, args);
    }, msDelay);
  };
};

export const debounce = function (handler, msDelay) {
  let debouncing;

  return function () {
    const args = toArray(arguments);

    if (debouncing) {
      globalThis.clearTimeout(debouncing);
    }

    debouncing = delay(function () {
      debouncing = false;
      apply(handler, args);
    }, msDelay);
  };
};

export const contains = function (haystack, needle) {
  return haystack.indexOf(needle) !== -1;
};
