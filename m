Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AED606A337
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 21:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uyQI63wb;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kT/ZhfMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=; b=uyQI63wbtpvTxqydqObZGYeDVT
	IPoq8hdWSdfT2wfeG1aPOVnKGD9z14LyPnCZat9/XihPmjIzdAON6YmkdbRYbNnbuN3TlHmDwZcPZ
	/FIeq75Ucl/HBUH2xgNvsfboOij2Z9e65J2WS6v2x5Ng+prFlGxSzTyuQtxZG5P49DzOtvaP/ryyA
	T0ChXcMkesw4wdMcsUyHMkQC/FjvNMBzo0LwaZu24GAFQrNbO5Auykgvtz8g6GHkLOJgwnMq4ddqu
	iTGQgInV3CD7XMyzUMp8slMB8gr3Dv7x5W4CmRQOm6rfqofxpMZTCGqf3Gn+JR+7GbijowY172xxI
	78TriF+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE0V-000000090Uf-1fgo;
	Mon, 14 Dec 2026 21:54:55 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE0S-000000090Tb-47LX
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 21:54:54 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so11498eec.1
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 13:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285292; x=1797890092; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=kT/ZhfMkSaZNwZKUNiYhuCgvCjA3bEh23tGHkAUloqJ8ejF7hh4YIwbgrv5XF9SNo5
         DZ8XvzvYLEmkXpr3hqu1SDCZ++gpEXC/JM00SBbLAScEh0v28wWn5m42ZhOz+aUsYsbM
         X35rI/UP0KMS0wuqDQyDODOOIBpaUXFarMqc5J96txFAFbVRxozuceIE2U2iLPqJIs9F
         NZhCrtpoUvLAsi+MfuBVSOhKEThqxA6G1ysjreOrsRow6IQC3hXHqCw7gPlxqRMIuI3F
         Jvq0uo8Wkgf5GF2Jp5XEhnIBBXFTyHVGkXZjip48FW2FXV+fpA7KhmFGf1ePmgO4U3Hh
         F4/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285292; x=1797890092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=NyozxSCMDMea3LGq1SiEXESzdqXO5/6xiFK5BzhMbgUOCBtLAy2TnGp3wd5/eEjcpr
         mcCRBvvyydPJwM1RjxP5IHe+5QUXQuHtHtID1GQEk44y7gnWBoYr76Es2a9rrhwu+ynZ
         2ns/gDI7TwA0PwLQeZLMpGK38mUXJXBaSsHNkka1IBtD9Hfa7KXpO/W0TLfAr0mFh/zK
         lW0ixi65sNPYcYcazL+YaOkFYc5MewYlWb7RX3IiKc9IcPmIcOdyZzShik4GBsyVcUW3
         14D3oOZZ8dGvf6jhWdR2XPuvBzUDSS6Y7vfK43j09u4ag6MZ5ovz6fwAjLM0J9NZg+Km
         BGgA==
X-Forwarded-Encrypted: i=1; AL+hErEXZC09FXaJ0J7fiAwUn0DKJqkborxmdeythxN5HG5oxQCHlV2LUUUjEOHkeAE31LwMWS7VG5eULI9g@lists.infradead.org
X-Gm-Message-State: AB4q+uEn1V0tEmyy3phmbxGhdrIjLEJ18Id4Mfvv6uQFTz4b8hgNZP+o
	KLcQArz4IDW3ZSpsXI11cvHxufhcLE+IhvA8Brnrxmfm4AiVXT8cCKd17+L6bayvILgrnyBeI4H
	V0TJ8DQZtzw==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7304:b0:383:1bfc:f1c0
 with SMTP id 5a478bee46e88-389fc98423fmr8347451eec.32.1797285291257; Mon, 14
 Dec 2026 13:54:51 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:43 -0800
In-Reply-To: <20261214215445.1896086-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214215445.1896086-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214215445.1896086-2-irogers@google.com>
Subject: [PATCH v4 1/3] perf build: Add libnvme feature detection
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
X-CRM114-CacheID: sfid-20261214_135453_022410_845E46E0 
X-CRM114-Status: GOOD (  17.11  )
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
tool-provided NVMe PMU can be conditionally compiled when libnvme is
available.

Add libnvme to FEATURE_TESTS_BASIC, FEATURE_DISPLAY, FEATURE_PKG_CONFIG,
and test-all.c so fast-path discovery and individual feature checks stay
consistent with the pkg-config flags used during linking.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature       |  5 ++++-
 tools/build/feature/Makefile       |  4 ++++
 tools/build/feature/test-all.c     |  5 +++++
 tools/build/feature/test-libnvme.c | 11 +++++++++++
 tools/perf/Makefile.config         | 12 ++++++++++++
 5 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..3a60cf5c5b08 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -73,6 +73,7 @@ FEATURE_TESTS_BASIC :=                  \
         libbfd                          \
 	libbfd-threadsafe		\
         libelf                          \
+        libnvme                         \
         libelf-getphdrnum               \
         libelf-gelf_getnote             \
         libelf-getshdrstrndx            \
@@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=              \
          libdw                  \
          glibc                  \
          libelf                 \
+         libnvme                \
          libnuma                \
          numa_num_possible_cpus \
          python-module          \
@@ -169,7 +171,8 @@ FEATURE_GROUP_MEMBERS-libbfd = libbfd-liberty libbfd-liberty-z libbfd-liberty-z-
 FEATURE_PKG_CONFIG ?=           \
 	 babeltrace2-ctf-writer \
          libtraceevent          \
-         libtracefs
+         libtracefs             \
+         libnvme
 
 feature_pkg_config = $(eval $(feature_pkg_config_code))
 define feature_pkg_config_code
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..52ae95b6c807 100644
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
+	$(BUILD) # -lnvme provided by $(FEATURE_CHECK_LDFLAGS-libnvme)
+
 $(OUTPUT)test-eventfd.bin:
 	$(BUILD)
 
diff --git a/tools/build/feature/test-all.c b/tools/build/feature/test-all.c
index 4a6890290f74..155f92efc2c8 100644
--- a/tools/build/feature/test-all.c
+++ b/tools/build/feature/test-all.c
@@ -150,6 +150,10 @@
 # include "test-libopenssl.c"
 #undef main
 
+#define main main_test_libnvme
+# include "test-libnvme.c"
+#undef main
+
 int main(int argc, char *argv[])
 {
 	main_test_python_module();
@@ -183,6 +187,7 @@ int main(int argc, char *argv[])
 	main_test_libzstd();
 	main_test_libtraceevent();
 	main_test_libopenssl();
+	main_test_libnvme();
 
 	return 0;
 }
diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/test-libnvme.c
new file mode 100644
index 000000000000..3fefad70a680
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <libnvme.h>
+
+int main(void)
+{
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r)
+		nvme_free_tree(r);
+	return 0;
+}
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..128bccda466e 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1130,6 +1130,18 @@ ifndef NO_CAPSTONE
   endif
 endif
 
+ifndef NO_LIBNVME
+  ifeq ($(feature-libnvme), 1)
+    CFLAGS += -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) --cflags libnvme)
+    LDFLAGS += $(shell $(PKG_CONFIG) --libs-only-L libnvme)
+    EXTLIBS += $(shell $(PKG_CONFIG) --libs-only-l libnvme)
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
-- 
2.56.1.987.g2ec0ab4260-goog


