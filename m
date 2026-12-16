Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4236E606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zWEK/Vn0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HY6SItJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=; b=zWEK/Vn0FMCATO7mBQqJhmZZ1W
	GMEAQJuNLSA/oUTKIarkx9fmMIfHzzXhEDyJS36RlInbzFmohNS5kDuN1gh++/FQb4kja23HTODHZ
	aXTs6gUMVODOOPjX0Ot9UCApmAj0Zjhx5r7IVUEuRMbJNGsMplLmfcpjYzHSg2DIY+brBQSa0OYdM
	P2eYEFX/dc2I7Z4pPzL+xz6trkcu9VG1ZG7fCxwNiJMm5GZ0HK4NW0vnBeyAKtfu+yt3HRGVHzzNO
	GXBqhFnarmjdRGV1uieGw12CZGindOsN2pIDC3FIq/ve8fRimoxifU/z5D4cEtHRwOzaucZKM7J6Q
	owN4XgjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhCH-0000000CR7r-3b7Q;
	Wed, 16 Dec 2026 05:05:01 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhCE-0000000CR6R-1PXa
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:04:59 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b5fdc87860so1762505c88.0
        for <linux-nvme@lists.infradead.org>; Tue, 15 Dec 2026 21:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397497; x=1798002297; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=;
        b=HY6SItJuC/9Lh6errErxWnx0u6BXW0rloNUYNFpUtMMZXq7d5zYf7bygEurnQO4Y9v
         KY9nOm4VbvMbTiHRXpxORWecmFdF9UiUrqkfOlzfdVOqcHIAfx068apDmXQHlGeWfeEM
         UgPQCwnf7CJFMbjcb814wsSfGHXRg0sD9FcU8ztsQKFksvvoYQRhtkPR0eQGuhb59Sdc
         SOyQDlQwphuM+daYQofla4kP/Oq8vX5mVom3NoTf44/bKdv1FDwphoibt7Sq/6fH8Dyf
         yMhNOlSNzp6+8srBETxe3tqUU7ldSR/tAYSm2rsD9+ozbDcx2STxytxc7+HsqKgn7R8L
         CPug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397497; x=1798002297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLdSXs6xamGy3rSH/Lfa5q20Itkxi9sNlB8mAZT1Jds=;
        b=l8wYeAVsBRTNQmJfpEo78LqEwZ4Q49zLw45Bd+UxjbN0OtHdQeuHqmCu3WE1G03Kno
         sWBftbHRoHVQsxC8QuULMaWsgHf7RKuaIczeevb89rGgRSUQ66tqHvltDajKVAqBq8pA
         3y4U8jtINULFFLZubtt9z/F6FrmCGG2T3mNeOUUUExEY9ycBUNzVihha0TkVfUf/DNZQ
         fye7Qr7XbtS9j8g1n3rZnjbQ2AablcOavw19Xc9m+OhEM4bBu4zT3qVWg2ogU4ZaTQgt
         902hMTz+chaACDx92F25Dk7xiavv9/tnfWJxtGu+WFI88NPmauVdXiw6fupb016FCfhl
         76cA==
X-Forwarded-Encrypted: i=1; AL+hErHApH8v+iTwlM1/b4pQJwGsjJa+3ICt6CZe+Rtn/vfvgOSAmnyjoS4GWIAtw7xJeh8UWYulFBjjNfKz@lists.infradead.org
X-Gm-Message-State: AB4q+uEWfqY+Mi5E7aaBp4wINHdw6KqNhrbFWAGqwmvmVYQgPLnXPceH
	ZcT0RN+hRgAKUs8bt+BcfHorVDaG1M+06zRHtc5VMeMrOnWJj2YzatTS9OXcGec5FOuKRzqBAQW
	Leo7VrnrWPQ==
X-Received: from dlbvg16.prod.google.com ([2002:a05:7022:7f10:b0:1b7:7b0c:d9ed])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e48:10b0:1b2:32e1:3bb4
 with SMTP id a92af1059eb24-1b85a28f5admr1663647c88.18.1797397496479; Tue, 15
 Dec 2026 21:04:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:04:46 -0800
In-Reply-To: <20261216050448.4104876-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216050448.4104876-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216050448.4104876-2-irogers@google.com>
Subject: [PATCH v6 1/3] perf build: Add libnvme feature detection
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
X-CRM114-CacheID: sfid-20261215_210458_400639_6A13A479 
X-CRM114-Status: GOOD (  22.40  )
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a feature check for libnvme using pkg-config so that the
tool-provided NVMe PMU can be conditionally compiled when libnvme (1.4+
with FDP, ZNS, multipath path, Endurance Group identify, and NVMe status
helpers) is available.

Add libnvme to FEATURE_DISPLAY and FEATURE_DUMP_EXTRA (omitting it from
FEATURE_TESTS_BASIC and FEATURE_TESTS_EXTRA so test-all.bin fast-path
builds and NO_LIBNVME=1 feature dumps do not falsely force
feature-libnvme=1), and invoke $(call feature_check,libnvme) under
ifndef NO_LIBNVME in tools/perf/Makefile.config. Pass --static to
pkg-config when LDFLAGS contains -static and query $(PKG_CONFIG) in
tools/build/feature/Makefile so both static perf builds and standalone
feature builds link cleanly.

Wire HAVE_LIBNVME_SUPPORT / NO_LIBNVME into builtin-check.c,
Documentation/perf-check.txt, Makefile.perf, tests/make, and
scripts/install-build-deps.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature             |  1 +
 tools/build/feature/Makefile             |  4 +++
 tools/build/feature/test-libnvme.c       | 37 ++++++++++++++++++++++++
 tools/perf/Documentation/perf-check.txt  |  1 +
 tools/perf/Makefile.config               | 16 +++++++++-
 tools/perf/Makefile.perf                 |  2 ++
 tools/perf/builtin-check.c               |  1 +
 tools/perf/scripts/install-build-deps.sh |  6 ++++
 tools/perf/tests/make                    |  4 ++-
 9 files changed, 70 insertions(+), 2 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..3227f8c1d9b5 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -144,6 +144,7 @@ FEATURE_DISPLAY ?=              \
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
index 000000000000..dff60c186468
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <stdbool.h>
+#include <stddef.h>
+#include <libnvme.h>
+
+int main(void)
+{
+	struct nvme_fdp_stats_log fdp_log;
+	struct nvme_zns_changed_zone_log zns_log;
+	struct nvme_id_endurance_group_list eg_list;
+	struct nvme_id_ns id_ns;
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r) {
+		nvme_host_t h = nvme_first_host(r);
+		nvme_subsystem_t s = h ? nvme_first_subsystem(h) : NULL;
+		nvme_ctrl_t c = s ? nvme_subsystem_first_ctrl(s) : NULL;
+		nvme_ns_t n = c ? nvme_ctrl_first_ns(c) : NULL;
+		nvme_path_t p = c ? nvme_ctrl_first_path(c) : NULL;
+		int ret;
+
+		if (!n && p)
+			n = nvme_path_get_ns(p);
+
+		if (n && nvme_ns_get_csi(n) == NVME_CSI_ZNS) {
+			nvme_get_log_zns_changed_zones(-1, nvme_ns_get_nsid(n), true, &zns_log);
+			nvme_get_log_fdp_stats(-1, 1, 0, sizeof(fdp_log), &fdp_log);
+		}
+		ret = nvme_identify_endurance_group_list(-1, 0, &eg_list);
+		if (ret > 0 && nvme_status_get_type(ret) == NVME_STATUS_TYPE_NVME &&
+		    nvme_status_code_type(nvme_status_get_value(ret)) == NVME_SCT_GENERIC &&
+		    nvme_status_code(nvme_status_get_value(ret)) == NVME_SC_FDP_DISABLED)
+			nvme_identify_ns(-1, 1, &id_ns);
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


