Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C956606A332
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 23:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GcJS9WmT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I3fT5m1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=; b=GcJS9WmTQBje3Gm7uVVnWGruG1
	tesdhcLQthfNqUmWVEMHaAtSMu8jrKpjUTLA9G8YcPM1tfvbhZwM+/bsFSIWhlI+eaCw8YPAKbzaM
	sWIO+5QeW8T6y54ns7J5Dh58enJ5D8kCw0AVxXTQp1lGF6kqLU2kz9ahzBSbABw41JquVKt+f8WkI
	eDo8yh9MAkalykkiE+XdnGUEBzm6EGUfHemxy0EiLJcmx7+IDR+zDtkiODW3O3L7rpSuZYpVJApnY
	OH2yYdpTcL9sUg6FtV/V46Qqj5O7qIW3PCTzzXiiINDqGYSwiVYGESDvss4B9O85JJxqqa6XEHP42
	4BVwfcjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFin-00000009FWR-0u4t;
	Mon, 14 Dec 2026 23:44:45 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFik-00000009FUr-0xff
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 23:44:44 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-386df943355so361621eec.1
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 15:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291881; x=1797896681; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=;
        b=I3fT5m1FueTMTUqSoQmEFiAnkbBUY5tyaNZBGUwKSubYKyYTqEjBxOKaXG8kMqKYS5
         OkBQ3OoLrq1n2QkDplFllF1d0nHSq3m3dY3KDx0oD0g5n1n1vPqyr1D9rtmjlnh14PVN
         BCWKsD8JtH9wnjlN7sbADqZoPHloeuH2MLbNwgNQrfCdWBg8vkla7kvNe4C8WNAKGVed
         9g9OGoiORCoHFDZbu2Cu/RlPLE0Dcab/9Z8zNWJLXR4STyJ2MmN7ZquBKZ2dIf4VgukY
         US0JlkQ82i/sStpacvNwHwfbuFvsxZYgTugDh728tJydTrRaTn/4UasbnitVNfQdua1z
         vNBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291881; x=1797896681;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXogB97E1FPLvRipGCoLYufJOCGgc1suuQ/3pj3jSCc=;
        b=GP7BvnE73NpuR3OdvYHcBl862lmHwF9dKil9mgUZQfEF54Boqp54nJiUKksls3NGLm
         xL/rPejzIk3uokZ/HbySxyzNWYPwTxjvg2qka+tPDZMmmBAPOjCbrEo89B7TqjfovYu8
         BU+XTues+uYs+UF3fVU1pyWiPR/7GH224u3voLOCN0mUkwx2ThzCG9KMaHWjPSE+OsMz
         yIHoNrYfOoTIwCBGH4RDOphec4sq8FHDOMmApwasBaaadvdizIy0Bzqa5t/xfCMa9sMk
         37a1UaUQFK6W/xQzEu58DsA8Anhm15ca997h5Fw0VCpF9lqeicD45pRlRikaSj6GGHnu
         pyUA==
X-Forwarded-Encrypted: i=1; AL+hErFFKi3JM484bcKJ0vTk/Ai5PfaG8qffY1FMUTSBKruiZFrtjkr6/q4aPwdC10V5KFEyoyKD+uBj4wLe@lists.infradead.org
X-Gm-Message-State: APuU4Z+2VHg9hSSb5/BeAC66CY7tA1A5Q7zFaAAnDwAAgJ/kKPPrlFkk
	cfO6BTiQOKZ5ZN7Idpggz4YIfgdAtQ+bf3XazI3OWmN2x2m347kuyo8IJM2yRw70qS5C+OzXXXH
	Pe8MG5llpzA==
X-Received: from dled7-n2.prod.google.com ([2002:a05:701b:42c7:20b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2213:b0:1b7:735d:e4e
 with SMTP id a92af1059eb24-1b78226913emr561028c88.1.1797291880177; Mon, 14
 Dec 2026 15:44:40 -0800 (PST)
Date: Mon, 14 Dec 2026 15:44:33 -0800
In-Reply-To: <20261214234435.2843203-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214234435.2843203-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234435.2843203-2-irogers@google.com>
Subject: [PATCH v5 1/3] perf build: Add libnvme feature detection
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_154442_304265_4A88E12F 
X-CRM114-Status: GOOD (  21.38  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a feature check for libnvme using pkg-config so that the
tool-provided NVMe PMU can be conditionally compiled when libnvme (1.4+
with FDP and ZNS APIs) is available.

Add libnvme to FEATURE_TESTS_EXTRA, FEATURE_DISPLAY, and
FEATURE_DUMP_EXTRA, and invoke $(call feature_check,libnvme) under
ifndef NO_LIBNVME in tools/perf/Makefile.config so hosts without
libnvme-dev/libnvme-devel preserve the test-all.bin fast path while
FEATURES_DUMP= builds still record feature-libnvme. Pass --static to
pkg-config when LDFLAGS contains -static and query $(PKG_CONFIG) in
tools/build/feature/Makefile so both static perf builds and standalone
feature builds link cleanly.

Wire HAVE_LIBNVME_SUPPORT / NO_LIBNVME into builtin-check.c,
Documentation/perf-check.txt, Makefile.perf, tests/make, and
scripts/install-build-deps.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature             |  2 ++
 tools/build/feature/Makefile             |  4 ++++
 tools/build/feature/test-libnvme.c       | 24 ++++++++++++++++++++++++
 tools/perf/Documentation/perf-check.txt  |  1 +
 tools/perf/Makefile.config               | 16 +++++++++++++++-
 tools/perf/Makefile.perf                 |  2 ++
 tools/perf/builtin-check.c               |  1 +
 tools/perf/scripts/install-build-deps.sh |  6 ++++++
 tools/perf/tests/make                    |  4 +++-
 9 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..b7dfc6fb822f 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -118,6 +118,7 @@ FEATURE_TESTS_EXTRA :=                  \
          hello                          \
          babeltrace2-ctf-writer         \
          libcapstone                    \
+         libnvme                        \
          libcheck                       \
          libbfd-liberty                 \
          libbfd-liberty-z               \
@@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=              \
          libdw                  \
          glibc                  \
          libelf                 \
+         libnvme                \
          libnuma                \
          numa_num_possible_cpus \
          python-module          \
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..e64f61539655 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -25,6 +25,7 @@ FILES=                                          \
          test-cxa-demangle.bin                  \
          test-libcap.bin			\
          test-libelf.bin                        \
+         test-libnvme.bin                       \
          test-libelf-getphdrnum.bin             \
          test-libelf-gelf_getnote.bin           \
          test-libelf-getshdrstrndx.bin          \
@@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
 $(OUTPUT)test-libelf.bin:
 	$(BUILD) -lelf
 
+$(OUTPUT)test-libnvme.bin:
+	$(BUILD) $(shell $(PKG_CONFIG) --libs --cflags libnvme 2>/dev/null)
+
 $(OUTPUT)test-eventfd.bin:
 	$(BUILD)
 
diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/test-libnvme.c
new file mode 100644
index 000000000000..91c9f0313322
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <stddef.h>
+#include <libnvme.h>
+
+int main(void)
+{
+	struct nvme_fdp_stats_log fdp_log;
+	struct nvme_zns_changed_zone_log zns_log;
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r) {
+		nvme_host_t h = nvme_first_host(r);
+		nvme_subsystem_t s = h ? nvme_first_subsystem(h) : NULL;
+		nvme_ctrl_t c = s ? nvme_subsystem_first_ctrl(s) : NULL;
+		nvme_ns_t n = c ? nvme_ctrl_first_ns(c) : NULL;
+
+		if (n && nvme_ns_get_csi(n) == NVME_CSI_ZNS) {
+			nvme_get_log_zns_changed_zones(-1, nvme_ns_get_nsid(n), true, &zns_log);
+			nvme_get_log_fdp_stats(-1, 1, 0, sizeof(fdp_log), &fdp_log);
+		}
+		nvme_free_tree(r);
+	}
+	return 0;
+}
diff --git a/tools/perf/Documentation/perf-check.txt b/tools/perf/Documentation/perf-check.txt
index 1406a41c5d09..98949c5ca1ec 100644
--- a/tools/perf/Documentation/perf-check.txt
+++ b/tools/perf/Documentation/perf-check.txt
@@ -57,6 +57,7 @@ feature::
                 libelf                  /  HAVE_LIBELF_SUPPORT
                 libLLVM                 /  HAVE_LIBLLVM_SUPPORT
                 libnuma                 /  HAVE_LIBNUMA_SUPPORT
+                libnvme                 /  HAVE_LIBNVME_SUPPORT
                 libopencsd              /  HAVE_CSTRACE_SUPPORT
                 libpfm4                 /  HAVE_LIBPFM
                 libslang                /  HAVE_SLANG_SUPPORT
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..3a319ac15ecb 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1130,6 +1130,20 @@ ifndef NO_CAPSTONE
   endif
 endif
 
+ifndef NO_LIBNVME
+  $(call feature_check,libnvme)
+  ifeq ($(feature-libnvme), 1)
+    LIBNVME_PKG_CONFIG_FLAGS := $(if $(findstring -static,${LDFLAGS}),--static)
+    CFLAGS += -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --cflags libnvme 2>/dev/null)
+    LDFLAGS += $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --libs-only-L libnvme 2>/dev/null)
+    EXTLIBS += $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --libs-only-l libnvme 2>/dev/null)
+    $(call detected,CONFIG_LIBNVME)
+  else
+    $(warning No libnvme found, disables NVMe PMU support, please install libnvme-dev/libnvme-devel)
+    NO_LIBNVME := 1
+  endif
+endif
+
 ifdef EXTRA_TESTS
     $(call detected,CONFIG_EXTRA_TESTS)
     CFLAGS += -DHAVE_EXTRA_TESTS
@@ -1378,7 +1392,7 @@ $(foreach feat,$(FEATURE_TESTS),$(shell echo "$(call feature_assign,$(feat))" >>
 # Features checked outside FEATURE_TESTS aren't part of the test-all fast
 # path, so they have to be checked explicitly and recorded here too,
 # otherwise a FEATURES_DUMP= build silently disables them.
-FEATURE_DUMP_EXTRA := llvm-perf rust jvmti jvmti-cmlr
+FEATURE_DUMP_EXTRA := llvm-perf rust jvmti jvmti-cmlr libnvme
 ifeq ($(FEATURES_DUMP),)
 $(foreach feat,$(FEATURE_DUMP_EXTRA),$(shell echo "$(call feature_assign,$(feat))" >> $(FEATURE_DUMP_FILENAME)))
 endif
diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 8e69c3570644..3597cbad5204 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -84,6 +84,8 @@ include ../scripts/utilities.mak
 # Define NO_CAPSTONE if you do not want libcapstone support
 # for disasm engine.
 #
+# Define NO_LIBNVME if you do not want libnvme support for the NVMe PMU.
+#
 # Define NO_LZMA if you do not want to support compressed (xz) kernel modules
 #
 # Define NO_LIBBPF if you do not want BPF support
diff --git a/tools/perf/builtin-check.c b/tools/perf/builtin-check.c
index 1e43e097e7a7..5d78ca0d5cee 100644
--- a/tools/perf/builtin-check.c
+++ b/tools/perf/builtin-check.c
@@ -50,6 +50,7 @@ struct feature_status supported_features[] = {
 	FEATURE_STATUS("libelf", HAVE_LIBELF_SUPPORT),
 	FEATURE_STATUS("libLLVM", HAVE_LIBLLVM_SUPPORT),
 	FEATURE_STATUS("libnuma", HAVE_LIBNUMA_SUPPORT),
+	FEATURE_STATUS("libnvme", HAVE_LIBNVME_SUPPORT),
 	FEATURE_STATUS("libopencsd", HAVE_CSTRACE_SUPPORT),
 	FEATURE_STATUS("python-module", HAVE_PYTHON_MODULE_SUPPORT),
 	FEATURE_STATUS("libpfm4", HAVE_LIBPFM),
diff --git a/tools/perf/scripts/install-build-deps.sh b/tools/perf/scripts/install-build-deps.sh
index 3e53c7bf0f85..10005701db03 100755
--- a/tools/perf/scripts/install-build-deps.sh
+++ b/tools/perf/scripts/install-build-deps.sh
@@ -155,6 +155,9 @@ fedora_pkg_for() {
 	libcapstone)
 		echo "capstone-devel"
 		;;
+	libnvme)
+		echo "libnvme-devel"
+		;;
 	python-module)
 		echo "python3-devel"
 		;;
@@ -314,6 +317,9 @@ debian_pkg_for() {
 	libcapstone)
 		echo "libcapstone-dev"
 		;;
+	libnvme)
+		echo "libnvme-dev"
+		;;
 	python-module)
 		echo "python3-dev"
 		;;
diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 18878132c095..c1f2db58c2a4 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -102,6 +102,7 @@ make_libunwind      := LIBUNWIND=1
 make_no_backtrace   := NO_BACKTRACE=1
 make_no_libcapstone := NO_CAPSTONE=1
 make_libcapstone_dlopen := LIBCAPSTONE_DLOPEN=1
+make_no_libnvme     := NO_LIBNVME=1
 make_no_libnuma     := NO_LIBNUMA=1
 make_no_libbionic   := NO_LIBBIONIC=1
 make_no_libbpf	    := NO_LIBBPF=1
@@ -138,7 +139,7 @@ make_minimal        += NO_DEMANGLE=1 NO_LIBELF=1 NO_BACKTRACE=1
 make_minimal        += NO_LIBNUMA=1 NO_LIBBIONIC=1 NO_LIBDW=1
 make_minimal        += NO_LIBBPF=1
 make_minimal        += NO_SDT=1 NO_JVMTI=1 NO_LIBZSTD=1
-make_minimal        += NO_CAPSTONE=1
+make_minimal        += NO_CAPSTONE=1 NO_LIBNVME=1
 
 override FEATURE_OUTPUT := $(shell mktemp -d)
 ifeq ($(FEATURE_OUTPUT),)
@@ -237,6 +238,7 @@ run += make_libunwind
 run += make_no_backtrace
 run += make_no_libcapstone
 run += make_libcapstone_dlopen
+run += make_no_libnvme
 run += make_no_libnuma
 run += make_no_libbionic
 run += make_no_libbpf
-- 
2.56.1.987.g2ec0ab4260-goog


