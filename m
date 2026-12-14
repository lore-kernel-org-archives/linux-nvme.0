Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3BA606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 23:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKJHz0k6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b128QT6q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JHOYw87AQ9UYf1yKb/68GWH1ydZI31ViphJRnCZSZnU=; b=LKJHz0k6zCEgOLfzuQkDJYCOWc
	vN0kK3hqk2fGAhrlOQk47KMM+HyHqGvIpIs94xW8Ko1T9WkEzFXX9FCt3RaUf2mLVR6U2CyHKu6FX
	1gDxLqjXpKliPHbYjc+FAERvskthT7+dsI6nfEG5acEEo+Yjugqj6uA620ydWdqVGmtJjNAIeWloC
	nYbU+H1dF6sfuV+BvDKDrflz59jb6LeqB7I9fCUnc0kmWZbedqrX51+1tIRVyhOpQRtALiWbwKhW9
	oKLUt7xqpXb8j/qR7O6rFbeE+tjDXk5WNe53+RdzxNjpuvRY9htjKapxuR77EOGAIRQ8WOYj/llkm
	hZNsAhOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFir-00000009Fa3-3aHo;
	Mon, 14 Dec 2026 23:44:49 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFio-00000009FWa-0erQ
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 23:44:47 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so117036eec.1
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 15:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291885; x=1797896685; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHOYw87AQ9UYf1yKb/68GWH1ydZI31ViphJRnCZSZnU=;
        b=b128QT6qzosy4Tb8Qtkt/Gen0YScH56MAcE7iSRI7zKpD4/zJRitpJbPns6yOnSyYP
         vIiJ739cUXDVuE3wEpzWsFiCZP/lJmQl1TLLCm+EJptE3Xtp6sECENRg7Vfqbe3q7ukT
         DZa2v5B9XnR/SFnLhqauXj09qHgNW5JrC2N069li0DKNa0OOLYCoe/18vFZ1hBca52Xc
         16r6mYre9++In8nnX7pfMJKgTevN7vUgQfRMz53eXFG4VmOD6Mmj9BX7q6hmxxpQQzxl
         nvl27v4fG0/lo9tJp9Ik9HQKKIycPuMEem5rJbAejPwnYPZ4Jx8Rl29sekbkKsl/f0PE
         417A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291885; x=1797896685;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHOYw87AQ9UYf1yKb/68GWH1ydZI31ViphJRnCZSZnU=;
        b=18roROSHb9msNPmf0M6S5rA1w96OCo/gL0ymL9SiNyJeuuCZdXxBF+h8pNcxopgF+R
         KSRk+fvMUVZxY33qcAYNoTbsGuo23WhGM/1e9AZsAGXy21P4DE+Pn4gwwOauLZhDqCRK
         wLC5FiDmO8N7d6TUTyc1UEt38KH3XrxSFJ2OUtO+yH1rJjSlGUmzVHGPdJrpXLgVFabA
         IUvsllJP0O0ZaW9bubCsqEQAArA98VRbEcJIEaUmNVse9PwJqFZBlfMDephW3pHQKYGO
         lwFVCcdx/fOdfXexNWZFeBetEnDhzMVaKpzQxuimARKN2zhcA+V9/rfB7xb3/m9x4TtC
         +SRA==
X-Forwarded-Encrypted: i=1; AL+hErEkhJHaK49mS3726apwu4C3DGrnupp+UJeX0f1yQJ1aM4wl5Qx4CuGHle30mHjpWcqrw2vshLFdhhLq@lists.infradead.org
X-Gm-Message-State: AB4q+uG4QB+YTJr8lYGYpr6cyOk35woo4k5sTzW+fifk5J1cc/JiNrTo
	K5P2D0nn74Riy3zsb9Gj9Q6L9Lds8ZhHW2GOEd1cok0mCLLQKDpCvVjrzIHk308TwicHVPbDeYk
	mA80CRNIPXA==
X-Received: from dybgp19.prod.google.com ([2002:a05:7301:2113:b0:38a:4271:bc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7304:b0:383:1bfc:f1c0
 with SMTP id 5a478bee46e88-389fc98423fmr8687863eec.32.1797291884325; Mon, 14
 Dec 2026 15:44:44 -0800 (PST)
Date: Mon, 14 Dec 2026 15:44:35 -0800
In-Reply-To: <20261214234435.2843203-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214234435.2843203-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234435.2843203-4-irogers@google.com>
Subject: [PATCH v5 3/3] perf tests: Add NVMe PMU event parsing test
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
X-CRM114-CacheID: sfid-20261214_154446_310091_D481FA40 
X-CRM114-Status: GOOD (  24.61  )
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

Introduce a unit test suite for the NVMe tool PMU event parser. The test
registers a mock test NVMe PMU ('nvme_a_test_nvme_pmu' with alias
'nvme1234') and verifies:
- Event parsing without a PMU prefix and with both PMU name and alias.
- Event config encoding, unit, and scale across SMART, Endurance, FDP,
  Error, and ZNS log events (including Kelvin temperature scaling and
  512000B SMART/Endurance data unit scaling).
- Support for 'event=<name>', raw 'config=0x...', and 'name=' qualifiers.
- Clean rejection of unknown event names, invalid raw configs, duplicate
  event terms, and unsupported string terms where term->config is NULL.
- Proper errno propagation, threads->err_thread preservation, and
  evsel enable/disable handling without ioctl failures on character
  device descriptors, plus TEST_SKIP reporting when built without
  libnvme.
- Uncore / system-wide CPU and thread map propagation (under '-C' and
  multi-thread maps), NULL core.fd read safety, evsel__fallback()
  skipping, and broken group leader handling.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/Build          |   1 +
 tools/perf/tests/builtin-test.c |   1 +
 tools/perf/tests/nvme_pmu.c     | 596 ++++++++++++++++++++++++++++++++
 tools/perf/tests/tests.h        |   1 +
 tools/perf/util/pmus.c          |   5 +
 tools/perf/util/pmus.h          |   1 +
 6 files changed, 605 insertions(+)
 create mode 100644 tools/perf/tests/nvme_pmu.c

diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index ce36ee23a5e9..e1f36c54078d 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -73,6 +73,7 @@ perf-test-y += symbols.o
 perf-test-y += symbol-lazy.o
 perf-test-y += util.o
 perf-test-y += hwmon_pmu.o
+perf-test-y += nvme_pmu.o
 perf-test-y += tool_pmu.o
 perf-test-y += subcmd-help.o
 perf-test-y += kallsyms-split.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 26e608167d9f..1b110c09e872 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -124,6 +124,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__pmu,
 	&suite__pmu_events,
 	&suite__hwmon_pmu,
+	&suite__nvme_pmu,
 	&suite__tool_pmu,
 	&suite__dso_data,
 	&suite__perf_evsel__roundtrip_name_test,
diff --git a/tools/perf/tests/nvme_pmu.c b/tools/perf/tests/nvme_pmu.c
new file mode 100644
index 000000000000..fd43a293e258
--- /dev/null
+++ b/tools/perf/tests/nvme_pmu.c
@@ -0,0 +1,596 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include "nvme_pmu.h"
+
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <internal/threadmap.h>
+#include <internal/xyarray.h>
+#include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <linux/list.h>
+#include <linux/string.h>
+#include <perf/evsel.h>
+#include <perf/threadmap.h>
+
+#include "counts.h"
+#include "debug.h"
+#include "evlist.h"
+#include "evsel.h"
+#include "parse-events.h"
+#include "pmus.h"
+#include "target.h"
+#include "tests.h"
+#include "thread_map.h"
+
+#ifdef HAVE_LIBNVME_SUPPORT
+#include <libnvme.h>
+#include <perf/cpumap.h>
+
+#define NVME_SMART(size, field) \
+	NVME_CONFIG(NVME_LOG_SMART, size, offsetof(struct nvme_smart_log, field))
+#define NVME_ENDURANCE(size, field) \
+	NVME_CONFIG(NVME_LOG_ENDURANCE, size, offsetof(struct nvme_endurance_group_log, field))
+#define NVME_FDP(size, field) \
+	NVME_CONFIG(NVME_LOG_FDP, size, offsetof(struct nvme_fdp_stats_log, field))
+#define NVME_ERROR(size, field) \
+	NVME_CONFIG(NVME_LOG_ERROR, size, offsetof(struct nvme_error_log_page, field))
+#define NVME_ZNS(size, field) \
+	NVME_CONFIG(NVME_LOG_ZNS, size, offsetof(struct nvme_zns_changed_zone_log, field))
+
+enum test_encoding_mode {
+	TEST_ENCODING_NAME,
+	TEST_ENCODING_ALIAS_PMU,
+	TEST_ENCODING_EVENT_TERM,
+	TEST_ENCODING_RAW_CONFIG,
+	TEST_ENCODING_WITH_NAME_QUALIFIER,
+};
+
+static const struct test_event {
+	const char *name;
+	const char *unit;
+	double scale;
+	uint64_t config;
+} test_events[] = {
+	{
+		"smart_temperature",
+		"K",
+		1.0,
+		NVME_SMART(2, temperature),
+	},
+	{
+		"smart_data_units_read",
+		"B",
+		512000.0,
+		NVME_SMART(16, data_units_read),
+	},
+	{
+		"endurance_percent_used",
+		"",
+		1.0,
+		NVME_ENDURANCE(1, percent_used),
+	},
+	{
+		"endurance_data_units_read",
+		"B",
+		512000.0,
+		NVME_ENDURANCE(16, data_units_read),
+	},
+	{
+		"fdp_hbmw",
+		"B",
+		1.0,
+		NVME_FDP(16, hbmw),
+	},
+	{
+		"error_count",
+		"",
+		1.0,
+		NVME_ERROR(8, error_count),
+	},
+	{
+		"zns_nrzid",
+		"",
+		1.0,
+		NVME_ZNS(2, nrzid),
+	},
+};
+
+static int do_test(size_t i, bool with_pmu, enum test_encoding_mode mode)
+{
+	struct evlist *evlist = evlist__new();
+	struct evsel *evsel;
+	struct parse_events_error err;
+	int ret;
+	char str[128];
+	bool found = false;
+
+	if (!evlist) {
+		pr_err("evlist allocation failed\n");
+		return TEST_FAIL;
+	}
+
+	if (!with_pmu) {
+		strlcpy(str, test_events[i].name, sizeof(str));
+	} else {
+		switch (mode) {
+		case TEST_ENCODING_NAME:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/%s/",
+				 test_events[i].name);
+			break;
+		case TEST_ENCODING_ALIAS_PMU:
+			snprintf(str, sizeof(str), "nvme1234/%s/", test_events[i].name);
+			break;
+		case TEST_ENCODING_EVENT_TERM:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/event=%s/",
+				 test_events[i].name);
+			break;
+		case TEST_ENCODING_RAW_CONFIG:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/config=0x%" PRIx64 "/",
+				 test_events[i].config);
+			break;
+		case TEST_ENCODING_WITH_NAME_QUALIFIER:
+			snprintf(str, sizeof(str),
+				 "nvme_a_test_nvme_pmu/%s,name=custom_nvme_event/",
+				 test_events[i].name);
+			break;
+		default:
+			ret = TEST_FAIL;
+			goto out_put;
+		}
+	}
+
+	pr_debug("Testing '%s'\n", str);
+	parse_events_error__init(&err);
+	ret = parse_events(evlist, str, &err);
+	if (ret) {
+		pr_debug("FAILED %s:%d failed to parse event '%s', err %d\n",
+			 __FILE__, __LINE__, str, ret);
+		parse_events_error__print(&err, str);
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	ret = TEST_OK;
+	if (with_pmu ? (evlist__nr_entries(evlist) != 1)
+		     : (evlist__nr_entries(evlist) < 1)) {
+		pr_debug("FAILED %s:%d Unexpected number of events for '%s' of %d\n",
+			 __FILE__, __LINE__, str, evlist__nr_entries(evlist));
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel->pmu || !evsel->pmu->name ||
+		    strcmp(evsel->pmu->name, "nvme_a_test_nvme_pmu"))
+			continue;
+
+		if (evsel->core.attr.config != test_events[i].config) {
+			pr_debug("FAILED %s:%d Unexpected config for '%s', %"
+				 PRIu64 " != %" PRIu64 "\n",
+				 __FILE__, __LINE__, str,
+				 (uint64_t)evsel->core.attr.config,
+				 test_events[i].config);
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (!evsel->unit || strcmp(evsel->unit, test_events[i].unit) != 0 ||
+		    evsel->scale != test_events[i].scale) {
+			pr_debug("FAILED %s:%d Unexpected unit/scale for '%s', '%s'/%g != '%s'/%g\n",
+				 __FILE__, __LINE__, str,
+				 evsel->unit ?: "(null)", evsel->scale,
+				 test_events[i].unit, test_events[i].scale);
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (mode == TEST_ENCODING_WITH_NAME_QUALIFIER &&
+		    strcmp(evsel__name(evsel), "custom_nvme_event") != 0) {
+			pr_debug("FAILED %s:%d Unexpected custom name '%s'\n",
+				 __FILE__, __LINE__, evsel__name(evsel));
+			ret = TEST_FAIL;
+			goto out;
+		}
+		found = true;
+	}
+
+	if (!found) {
+		pr_debug("FAILED %s:%d Didn't find nvme event '%s' in parsed evsels\n",
+			 __FILE__, __LINE__, str);
+		ret = TEST_FAIL;
+	}
+
+out:
+	parse_events_error__exit(&err);
+out_put:
+	evlist__put(evlist);
+	return ret;
+}
+
+static int test__nvme_pmu(bool with_pmu)
+{
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	int ret = TEST_OK;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(test_events); i++) {
+		ret = do_test(i, with_pmu, TEST_ENCODING_NAME);
+		if (ret != TEST_OK)
+			break;
+
+		if (with_pmu) {
+			ret = do_test(i, with_pmu, TEST_ENCODING_ALIAS_PMU);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_EVENT_TERM);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_RAW_CONFIG);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_WITH_NAME_QUALIFIER);
+			if (ret != TEST_OK)
+				break;
+		}
+	}
+
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_invalid_terms(struct test_suite *test __maybe_unused,
+					int subtest __maybe_unused)
+{
+	static const char * const invalid_events[] = {
+		"nvme_a_test_nvme_pmu/nonexistent_event/",
+		"nvme_a_test_nvme_pmu/call-graph=fp/",
+		"nvme_a_test_nvme_pmu/config=0xffffffff/",
+		"nvme_a_test_nvme_pmu/name=only_name/",
+		"nvme_a_test_nvme_pmu/smart_temperature,error_count/",
+		"nvme_a_test_nvme_pmu/smart_temperature=2/",
+	};
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	int ret = TEST_OK;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(invalid_events); i++) {
+		struct evlist *evlist = evlist__new();
+		struct parse_events_error err;
+		int parse_ret;
+
+		if (!evlist) {
+			ret = TEST_FAIL;
+			break;
+		}
+		parse_events_error__init(&err);
+		parse_ret = parse_events(evlist, invalid_events[i], &err);
+		if (parse_ret == 0 || list_empty(&err.list)) {
+			pr_debug("FAILED %s:%d Unexpected parse result %d for invalid event '%s'\n",
+				 __FILE__, __LINE__, parse_ret, invalid_events[i]);
+			parse_events_error__exit(&err);
+			evlist__put(evlist);
+			ret = TEST_FAIL;
+			break;
+		}
+		parse_events_error__exit(&err);
+		evlist__put(evlist);
+	}
+
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_open_and_enable(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	struct evlist *evlist = NULL;
+	struct perf_thread_map *threads = NULL;
+	struct evsel *evsel;
+	struct parse_events_error err;
+	int ret = TEST_FAIL, open_ret, devnull_fd;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	open_ret = parse_events(evlist, "nvme_a_test_nvme_pmu/smart_temperature/", &err);
+	parse_events_error__exit(&err);
+	if (open_ret)
+		goto out;
+
+	evsel = evlist__first(evlist);
+	threads = thread_map__new_by_tid(getpid());
+	if (!evsel || !threads)
+		goto out;
+
+	/* Sampling must be rejected with errno == EINVAL and err_thread untouched. */
+	threads->err_thread = -1;
+	evsel->core.attr.sample_period = 100;
+	errno = 0;
+	open_ret = evsel__open_per_thread(evsel, threads);
+	if (open_ret != -EINVAL || errno != EINVAL || threads->err_thread != -1) {
+		pr_debug("FAILED %s:%d Unexpected sampling open result %d errno %d err_thread %d\n",
+			 __FILE__, __LINE__, open_ret, errno, threads->err_thread);
+		goto out;
+	}
+	evsel->core.attr.sample_period = 0;
+
+	/* Missing /dev/nvme1234 must set errno == ENOENT and leave err_thread == -1. */
+	errno = 0;
+	open_ret = evsel__open_per_thread(evsel, threads);
+	if (open_ret != -ENOENT || errno != ENOENT || threads->err_thread != -1) {
+		pr_debug("FAILED %s:%d Unexpected missing-dev open result %d errno %d err_thread %d\n",
+			 __FILE__, __LINE__, open_ret, errno, threads->err_thread);
+		goto out;
+	}
+
+	/*
+	 * Character device fds reject PERF_EVENT_IOC_ENABLE/DISABLE with -ENOTTY;
+	 * verify NVMe enable/disable bypasses perf_event ioctls, leaves
+	 * never-enabled reads uncounted (ena == 0, run == 0), and propagates
+	 * NVMe log read errors from disable to read.
+	 */
+	devnull_fd = open("/dev/null", O_RDONLY | O_CLOEXEC);
+	if (devnull_fd < 0)
+		goto out;
+	*(int *)xyarray__entry(evsel->core.fd, 0, 0) = devnull_fd;
+	evsel->disabled = true;
+
+	if (evsel__alloc_counts(evsel) < 0)
+		goto out;
+	if (evsel__nvme_pmu_read(evsel, 0, 0) != 0 ||
+	    perf_counts(evsel->counts, 0, 0)->ena != 0 ||
+	    perf_counts(evsel->counts, 0, 0)->run != 0) {
+		pr_debug("FAILED %s:%d never-enabled NVMe read reported counted\n",
+			 __FILE__, __LINE__);
+		goto out;
+	}
+	if (evsel__disable(evsel) != 0 || !evsel->disabled ||
+	    evsel__disable_cpu(evsel, 0) != 0) {
+		pr_debug("FAILED %s:%d inactive evsel__disable failed\n", __FILE__, __LINE__);
+		goto out;
+	}
+	if (evsel__enable(evsel) != 0 || evsel->disabled ||
+	    evsel__enable_cpu(evsel, 0) != 0) {
+		pr_debug("FAILED %s:%d evsel__enable failed\n", __FILE__, __LINE__);
+		goto out;
+	}
+	if (evsel__disable(evsel) != -ENOTTY ||
+	    evsel__nvme_pmu_read(evsel, 0, 0) != -ENOTTY) {
+		pr_debug("FAILED %s:%d active disable read error was not propagated\n",
+			 __FILE__, __LINE__);
+		goto out;
+	}
+
+	/*
+	 * Verify mixed groups of NVMe and software events split cleanly rather
+	 * than leaving the software event as a non-leader PERF_FORMAT_GROUP member.
+	 */
+	evlist__for_each_entry(evlist, evsel)
+		evsel__close(evsel);
+	evlist__put(evlist);
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	open_ret = parse_events(evlist, "{nvme_a_test_nvme_pmu/smart_temperature/,faults}", &err);
+	parse_events_error__exit(&err);
+	if (open_ret || evlist__nr_entries(evlist) != 2) {
+		pr_debug("FAILED %s:%d Unexpected mixed group parse result %d nr %d\n",
+			 __FILE__, __LINE__, open_ret, evlist__nr_entries(evlist));
+		goto out;
+	}
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel__is_group_leader(evsel) || evsel->core.nr_members != 1) {
+			pr_debug("FAILED %s:%d Mixed group event '%s' was not split\n",
+				 __FILE__, __LINE__, evsel__name(evsel));
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	if (evlist) {
+		evlist__for_each_entry(evlist, evsel)
+			evsel__close(evsel);
+		evlist__put(evlist);
+	}
+	perf_thread_map__put(threads);
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_scoping_and_fallback(struct test_suite *test __maybe_unused,
+					       int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	struct evlist *evlist = NULL;
+	struct perf_thread_map *threads = NULL;
+	struct evsel *evsel, *leader, *member;
+	struct parse_events_error err;
+	struct target target = { .cpu_list = "1" };
+	char msg[128], orig_name[128];
+	pid_t pids[2] = { getpid(), getpid() };
+	int ret = TEST_FAIL, parse_ret, open_ret;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	/*
+	 * Verify is_uncore + system_wide keeps NVMe events under -C 1 and
+	 * collapses multi-thread targets to a single dummy thread.
+	 */
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	parse_ret = parse_events(evlist, "nvme_a_test_nvme_pmu/smart_temperature/", &err);
+	parse_events_error__exit(&err);
+	if (parse_ret || evlist__nr_entries(evlist) != 1)
+		goto out;
+
+	if (evlist__create_maps(evlist, &target) < 0)
+		goto out;
+
+	if (evlist__nr_entries(evlist) != 1) {
+		pr_debug("FAILED %s:%d NVMe event was dropped under -C 1\n", __FILE__, __LINE__);
+		goto out;
+	}
+	evsel = evlist__first(evlist);
+	if (!evsel->core.system_wide || !evsel->core.is_pmu_uncore ||
+	    perf_cpu_map__nr(evsel->core.cpus) != 1 ||
+	    perf_cpu_map__cpu(evsel->core.cpus, 0).cpu != 0) {
+		pr_debug("FAILED %s:%d Unexpected NVMe CPU/system_wide maps\n", __FILE__, __LINE__);
+		goto out;
+	}
+
+	/* Multi-thread user map must collapse to 1 dummy thread for NVMe. */
+	threads = perf_thread_map__new_array(2, pids);
+	if (!threads)
+		goto out;
+	perf_evlist__set_maps(evlist__core(evlist),
+			      evlist__core(evlist)->user_requested_cpus, threads);
+	if (perf_thread_map__nr(evsel->core.threads) != 1) {
+		pr_debug("FAILED %s:%d Expected 1 dummy thread, got %d\n",
+			 __FILE__, __LINE__, perf_thread_map__nr(evsel->core.threads));
+		goto out;
+	}
+
+	/* Unopened / :R-like NULL core.fd read must fail cleanly without crashing. */
+	if (evsel__alloc_counts(evsel) < 0)
+		goto out;
+	if (evsel__nvme_pmu_read(evsel, 0, 0) != -EINVAL) {
+		pr_debug("FAILED %s:%d Expected -EINVAL on NULL core.fd read\n",
+			 __FILE__, __LINE__);
+		goto out;
+	}
+
+	/* evsel__fallback() must not mutate NVMe event names. */
+	strlcpy(orig_name, evsel__name(evsel), sizeof(orig_name));
+	if (evsel__fallback(evsel, &target, EOPNOTSUPP, msg, sizeof(msg)) ||
+	    evsel__fallback(evsel, &target, EACCES, msg, sizeof(msg)) ||
+	    strcmp(evsel__name(evsel), orig_name) != 0) {
+		pr_debug("FAILED %s:%d evsel__fallback mutated NVMe event '%s'\n",
+			 __FILE__, __LINE__, evsel__name(evsel));
+		goto out;
+	}
+
+	/* Broken NVMe group leader must cause NVMe member open to fail with -EINVAL. */
+	evlist__put(evlist);
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	parse_ret = parse_events(evlist,
+		"{nvme_a_test_nvme_pmu/smart_temperature/,nvme_a_test_nvme_pmu/smart_power_cycles/}",
+		&err);
+	parse_events_error__exit(&err);
+	if (parse_ret || evlist__nr_entries(evlist) != 2)
+		goto out;
+
+	leader = evlist__first(evlist);
+	member = evlist__last(evlist);
+	leader->supported = false;
+	errno = 0;
+	open_ret = evsel__open_per_thread(member, threads);
+	if (open_ret != -EINVAL || errno != EINVAL) {
+		pr_debug("FAILED %s:%d Expected -EINVAL for broken NVMe group leader, got %d (%d)\n",
+			 __FILE__, __LINE__, open_ret, errno);
+		goto out;
+	}
+
+	ret = TEST_OK;
+out:
+	if (evlist) {
+		evlist__for_each_entry(evlist, evsel)
+			evsel__close(evsel);
+		evlist__put(evlist);
+	}
+	perf_thread_map__put(threads);
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_without_pmu(struct test_suite *test __maybe_unused,
+				      int subtest __maybe_unused)
+{
+	return test__nvme_pmu(/*with_pmu=*/false);
+}
+
+static int test__nvme_pmu_with_pmu(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	return test__nvme_pmu(/*with_pmu=*/true);
+}
+
+#else
+
+static int test__nvme_pmu_without_pmu(struct test_suite *test __maybe_unused,
+				      int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_with_pmu(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_invalid_terms(struct test_suite *test __maybe_unused,
+					int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_open_and_enable(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_scoping_and_fallback(struct test_suite *test __maybe_unused,
+					       int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+#endif
+
+static struct test_case tests__nvme_pmu[] = {
+	TEST_CASE_REASON("Parsing without PMU name", nvme_pmu_without_pmu, "not compiled in"),
+	TEST_CASE_REASON("Parsing with PMU name", nvme_pmu_with_pmu, "not compiled in"),
+	TEST_CASE_REASON("Rejecting invalid event terms", nvme_pmu_invalid_terms,
+			 "not compiled in"),
+	TEST_CASE_REASON("Open error handling and enable/disable", nvme_pmu_open_and_enable,
+			 "not compiled in"),
+	TEST_CASE_REASON("Scoping, fallback, and group leaders",
+			 nvme_pmu_scoping_and_fallback, "not compiled in"),
+	{	.name = NULL, }
+};
+
+struct test_suite suite__nvme_pmu = {
+	.desc = "NVMe PMU",
+	.test_cases = tests__nvme_pmu,
+};
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183..de22d62ab571 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -135,6 +135,7 @@ DECLARE_SUITE(syscall_openat_tp_fields);
 DECLARE_SUITE(pmu);
 DECLARE_SUITE(pmu_events);
 DECLARE_SUITE(hwmon_pmu);
+DECLARE_SUITE(nvme_pmu);
 DECLARE_SUITE(tool_pmu);
 DECLARE_SUITE(attr);
 DECLARE_SUITE(dso_data);
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index bcd4ada7805e..c54ed73614b7 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -953,6 +953,11 @@ struct perf_pmu *perf_pmus__add_test_hwmon_pmu(const char *hwmon_dir,
 	return hwmon_pmu__new(&other_pmus, hwmon_dir, sysfs_name, name);
 }
 
+struct perf_pmu *perf_pmus__add_test_nvme_pmu(const char *sysfs_name, const char *name)
+{
+	return nvme_pmu__new(&other_pmus, sysfs_name, name);
+}
+
 struct perf_pmu *perf_pmus__fake_pmu(void)
 {
 	static struct perf_pmu fake = {
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index 0d55edb3f2fc..2045d4cf44d1 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -37,6 +37,7 @@ struct perf_pmu *perf_pmus__add_test_pmu(int test_sysfs_dirfd, const char *name)
 struct perf_pmu *perf_pmus__add_test_hwmon_pmu(const char *hwmon_dir,
 					       const char *sysfs_name,
 					       const char *name);
+struct perf_pmu *perf_pmus__add_test_nvme_pmu(const char *sysfs_name, const char *name);
 struct perf_pmu *perf_pmus__fake_pmu(void);
 struct perf_pmu *perf_pmus__find_core_pmu(void);
 
-- 
2.56.1.987.g2ec0ab4260-goog


