(lang dune 3.17)
(name grpc-direct)
(version 0.2.6)

(generate_opam_files true)
(implicit_transitive_deps false)

(license Apache-2.0)
(authors "Jeong-Sik Yun")
(maintainers "Jeong-Sik Yun")
(source (github jeong-sik/grpc-direct))
(documentation "https://github.com/jeong-sik/grpc-direct")

(package
 (name grpc-direct-core)
 (synopsis "Pure OCaml gRPC core library")
 (description "Core gRPC functionality: message framing, compression (gzip, zstd), status codes.
Zero dependencies on runtime systems - works with Eio, Lwt, or Async.")
 (depends
  (ocaml (>= 5.2))
  (dune-build-info (>= 0.1))
  (decompress (>= 1.5.0))
  (bigstringaf (>= 0.9.0))
  (zstd (>= 0.4))
  (bisect_ppx (and :with-test (>= 2.8)))))

(package
 (name grpc-direct)
 (synopsis "Experimental gRPC for OCaml 5.x with direct-style Eio effects")
 (description "Experimental gRPC for OCaml 5 using direct-style effects with Eio.
Features: Health Check, Retry Policy, Prometheus Metrics, Server Reflection,
Connection Pool, Load Balancer, Native TLS. Zero Lwt/Async dependencies.")
 (depends
  (ocaml (>= 5.2))
  (grpc-direct-core (= :version))
  (cstruct (>= 6.0))
  (bigstringaf (>= 0.9.0))
  (eio (>= 1.0))
  (eio_main (>= 1.0))
  (gluten (>= 0.4))
  (h2 (>= 0.13.0))
  (h2-eio (>= 0.13.0))
  (gluten-eio (>= 0.4))
  faraday
  domain-name
  (ptime (>= 1.2.0))
  uri
  (x509 (>= 0.16))
  (digestif (>= 1.1.4))
  ca-certs
  (tls (>= 2.0))
  (tls-eio (>= 2.0))
  (mirage-crypto-rng (>= 1.0))
  (mirage-crypto-rng-eio (>= 1.0))
  (mcp_protocol (>= 1.0.0))
  (bisect_ppx (and :with-test (>= 2.8)))))

(package
 (name grpc-direct-protoc)
 (synopsis "Protoc plugin for grpc-direct")
 (description "Generate OCaml code from .proto files for grpc-direct")
 (depends
  (ocaml (>= 5.2))
  (ocaml-protoc-plugin (>= 6.0))
  (bisect_ppx (and :with-test (>= 2.8)))))
