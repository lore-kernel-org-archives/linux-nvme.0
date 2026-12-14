Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88610606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 21:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9JoLLeM;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e8z1S49I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=; b=D9JoLLeMmGMxjO7h/aUh5HdH+0
	ATqhE8IVmHXk5WuwgJdVOrianLj9+FjUdTeRoFpDAIxx78niEUNOeCUNws+uq5B0J1j3825iifgzr
	eHSZC91VgTaJ1WrO9JI8ItO39rasAa9iQwBgde6Xb8Oi8+cYmcXJ3JAJofCYpYDvEFM6A3lQGjAe2
	D5DI6wwtJh4GPnOKmSEtrwJj4aG56sK6Z4pUifnmfG1pVe18ce202Dw0s4M8LywtY1e13JuH2PxQo
	ggJNSLMkKqDsJo9C3IJL4LR6oK+bbBbxsnjTOaughxZ2Oqd7d30LGK/4IgwU3LHDq5EVtihJ3ThPm
	zyQ0o9Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE0U-000000090UH-1EEH;
	Mon, 14 Dec 2026 21:54:54 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE0R-000000090T2-3JK9
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 21:54:53 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-30bcb065bfdso38288eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285290; x=1797890090; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=;
        b=e8z1S49I4RR7kKW3ZD7Hs1mAfLJQw4/WDAt2AbUSgKqfgjmg6TPluSbDK71UOcvSJq
         dmqQu1GQLyqoRPW533Avhf0BREA8nedKxfFAF4PHWHc8e7F+kMYrMspL889C5mRHsmKb
         oi2h+m7hlj4ElhHw5nwqQ6xRkTNTjC5HlnA71Fm3FimEu44OTXGJ4dNnCLNzOJiC+5Tw
         Xrwq9qomBNFSGR9HozX0UfpKIhl5bwdiloyQbSpWAT63lkUuyG0AAd5rWOFvvzUZg5AF
         3v8WsY2J3nOOuugpB9HD3CbLvuPJBoC7GNPvS3L1NY0GGzrzNNrzoEj63GxjiTZa3daV
         IGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285290; x=1797890090;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=;
        b=osh5XKWZ1D3+p7Ot+rWay3f5Io6EGHe0AFUPMPyQXaMuO5JVAX522YR/V6wosFtPcB
         E0QeiOlbb14Wk/IU4J7EJxpl32BeTlPrPJit0VNHHemNIHYeWdU1IRxl7eZSSQ6Wld84
         F8NYR+hkP9l635zSoRhSC9DrapIlii7jdSaqDaEwTlBGoZ9w8u0kUeD2VRKV5sZE8db+
         5URIzf1NyKfewdtjwgzylvgy9+wo3y3FUleoOITpduKmTYKBhui4TX8l1157sgpSIY44
         ZozD30wOQ0l3nDDHR73GmGDcQwXnCrdfhymvwC2L0BnjgRwo33Z3h/UA7+Fr7qgqB92d
         UENg==
X-Forwarded-Encrypted: i=1; AL+hErEANCqice8uxp6ayYBLZUOem/GYgWLrLQp2BqRGB/W0AjGVo4wu/mHaTAlXX6vzNSnwE01jTphPac2N@lists.infradead.org
X-Gm-Message-State: AB4q+uFPHR57G4C9sVeWjk9cSxW7jJDMnPojZepyUTqbyhzpu48G3BM7
	6Ss+BPZ3dp/nz18plzLBYz2BvJTuu+SqcshwAF06w2Lt44WugZvf3BGEc4g5zNHlQ9EoBzdPUbo
	2rng5wu9nbw==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a144:b0:386:e571:4bb4
 with SMTP id 5a478bee46e88-38a40b2cc54mr45920eec.13.1797285289433; Mon, 14
 Dec 2026 13:54:49 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:42 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214215445.1896086-1-irogers@google.com>
Subject: [PATCH v4 0/3] perf pmu: Add tool-provided NVMe PMU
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
X-CRM114-CacheID: sfid-20261214_135451_835176_5EDF700E 
X-CRM114-Status: GOOD (  17.17  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a tool-provided PMU for NVMe controllers using libnvme,
following the same pattern as the existing tool, hwmon, and drm PMUs.
Each discovered controller is exposed as an 'nvme_<ctrl>' PMU (with
alias '<ctrl>', e.g. 'nvme_nvme0' and 'nvme0') providing events from
standard NVMe log pages: SMART / Health Information, Endurance Group
Information, Flexible Data Placement (FDP) Statistics, Error
Information, and Zoned Namespaces (ZNS) Changed Zones.

v3 received no further reviewer comments and appeared ready to merge
aside from a few Sashiko review items and minor context drift in
tools/perf/tests/Build; v4 rebases cleanly onto perf-tools-next and
folds in those minor fixes.

Motivation / Use Cases
======================
While standalone tools such as nvme-cli can dump individual log pages on
demand, exposing NVMe controller log metrics as a perf tool PMU allows
storage metrics (host/media bytes written, write amplification and FDP
efficiency, read/write command counts, controller busy time, error
counters, and device temperature) to be sampled on a unified timeline
alongside CPU hardware counters, kernel/block events, uncore counters,
and hwmon/drm sensors in 'perf stat' (including interval mode '-I', CSV
'-x', JSON '-j', and perf metric formulas), without custom wrapper
scripts. Discovery and log-page probing are gated behind
PERF_TOOL_PMU_TYPE_NVME_MASK so commands that do not request NVMe events
incur zero overhead.

Example Output
==============
Listing available NVMe events (unsupported log pages on the controller
are marked deprecated and hidden from default 'perf list'):

 $ perf list nvme

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_crit_comp_time
        [Critical composite temperature time. Unit: nvme_nvme0]
   smart_ctrl_busy_time
        [Controller busy time. Unit: nvme_nvme0]
   smart_data_units_read
        [Data units read (in 1000s of 512-byte units). Unit: nvme_nvme0]
   smart_data_units_written
        [Data units written (in 1000s of 512-byte units). Unit: nvme_nvme0]
   smart_host_read_commands
        [Host read commands. Unit: nvme_nvme0]
   smart_host_write_commands
        [Host write commands. Unit: nvme_nvme0]
   smart_media_errors
        [Media errors. Unit: nvme_nvme0]
   smart_num_err_log_entries
        [Number of error log entries. Unit: nvme_nvme0]
   smart_power_cycles
        [Power cycles. Unit: nvme_nvme0]
   smart_power_on_hours
        [Power on hours. Unit: nvme_nvme0]
   smart_temperature
        [Temperature. Unit: nvme_nvme0]
   smart_unsafe_shutdowns
        [Unsafe shutdowns. Unit: nvme_nvme0]
   smart_warning_temp_time
        [Warning temperature time. Unit: nvme_nvme0]

 $ perf list --details nvme_nvme0/smart_temperature/

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_temperature
        [Temperature. Unit: nvme_nvme0]
     nvme_nvme0/config=0x20001/

Interval 'perf stat' output (captured with mocked libnvme SMART log
responses on /dev/nvme0):

 $ perf stat -a -I 500 -e smart_temperature,smart_data_units_read,\
   smart_data_units_written,smart_host_read_commands,\
   smart_host_write_commands -- sleep 1
 #           time             counts unit events
      0.500432960                311 K    smart_temperature
      0.500432960         36,864,000 B    smart_data_units_read
      0.500432960         12,288,000 B    smart_data_units_written
      0.500432960                900      smart_host_read_commands
      0.500432960                270      smart_host_write_commands
      1.001068028                311 K    smart_temperature
      1.001068028         36,864,000 B    smart_data_units_read
      1.001068028         12,288,000 B    smart_data_units_written
      1.001068028                900      smart_host_read_commands
      1.001068028                270      smart_host_write_commands

Changes in v4:
- Rebase cleanly onto perf-tools-next (resolving context drift in
  tools/perf/tests/Build).
- Address Sashiko feedback on v3:
  - Handle evsel__is_nvme() in evsel__enable*()/evsel__disable*() so
    PERF_EVENT_IOC_ENABLE/DISABLE ioctls are not issued on /dev/nvmeX
    fds, and avoid treating NVMe fds as perf_event_open group leaders or
    setting PERF_FORMAT_GROUP on non-NVMe members in mixed groups.
  - Preserve errno across all error paths in evsel__nvme_pmu_open() and
    avoid setting threads->err_thread on controller-wide errors.
  - Provide TEST_CASE_REASON("not compiled in") / TEST_SKIP stub test
    cases when built without libnvme, and add unit test coverage for
    open error handling, enable/disable, and mixed groups.

Changes in v3:
https://lore.kernel.org/linux-perf-users/20261113191234.2509964-1-irogers@google.com/
- Remove accidental internal tracking tags from commit messages
  (Christoph Hellwig).
- Document use cases and include actual 'perf list' and 'perf stat'
  example output in the cover letter and Patch 2 commit message, and
  document NVMe events in Documentation/perf-list.txt (Christoph
  Hellwig, Namhyung Kim).
- Rely on $(FEATURE_CHECK_LDFLAGS-libnvme) from pkg-config when building
  test-libnvme.bin instead of hardcoding -lnvme, and add test-libnvme.bin
  to FILES in tools/build/feature/Makefile.
- Report smart_temperature in native Kelvins ('1K') to avoid unsigned
  uint64_t underflow on sub-zero Celsius or 0 K readings; metrics can
  convert Kelvin to Celsius.
- Support advertised 'config=0x...' raw encodings, 'event=<name>', and
  standard event qualifiers ('name=', 'metric-id=', 'cpu='), and guard
  NULL term->config when formatting parse errors.
- Check xyarray__new() allocation failure (-ENOMEM), propagate initial
  log read errors (-EPERM / -EOPNOTSUPP) in evsel__nvme_pmu_open(), and
  bound incremental open error unwind by start_cpu_map_idx.
- Use an aligned union of NVMe log structures in nvme_pmu__read_val(),
  use valid Endurance Group ID 1 (0 is reserved in NVMe) for Endurance
  Group and FDP logs, fix Endurance Group data/media unit scaling to
  billions of bytes ('1000000000B') per NVMe Base Spec, wire up
  perf_pmus__find_by_type() for NVMe PMU types, and propagate
  nvme_pmu__check_alias() errors in perf_pmu__check_alias().
- Expand unit tests to cover alias PMUs, 'event=', 'config=0x...',
  'name=' qualifiers, unit/scale checks, and invalid term rejection.

Changes in v2:
https://lore.kernel.org/linux-perf-users/20260609165726.786694-1-irogers@google.com/
- Include test-libnvme.c in test-all.c and add libnvme to
  FEATURE_PKG_CONFIG.
- Use get_unaligned_le*() helpers when reading NVMe log fields.
- Move baseline initial_values xyarray from tool-owned evsel->priv into
  struct evsel's tool union (evsel->nvme.initial_values) and free it in
  evsel__exit().

v1:
https://lore.kernel.org/linux-perf-users/20260609070348.541964-1-irogers@google.com/

Ian Rogers (3):
  perf build: Add libnvme feature detection
  perf pmu: Implement tool-provided NVMe PMU
  perf tests: Add NVMe PMU event parsing test

 tools/build/Makefile.feature           |   5 +-
 tools/build/feature/Makefile           |   4 +
 tools/build/feature/test-all.c         |   5 +
 tools/build/feature/test-libnvme.c     |  11 +
 tools/perf/Documentation/perf-list.txt |  10 +-
 tools/perf/Makefile.config             |  12 +
 tools/perf/builtin-stat.c              |   6 +-
 tools/perf/tests/Build                 |   1 +
 tools/perf/tests/builtin-test.c        |   1 +
 tools/perf/tests/nvme_pmu.c            | 444 ++++++++++++++++
 tools/perf/tests/tests.h               |   1 +
 tools/perf/util/Build                  |   1 +
 tools/perf/util/evsel.c                |  34 +-
 tools/perf/util/evsel.h                |   4 +
 tools/perf/util/nvme_pmu.c             | 693 +++++++++++++++++++++++++
 tools/perf/util/nvme_pmu.h             | 146 ++++++
 tools/perf/util/parse-events.c         |  10 +-
 tools/perf/util/pmu.c                  |  17 +
 tools/perf/util/pmu.h                  |   8 +-
 tools/perf/util/pmus.c                 |  24 +
 tools/perf/util/pmus.h                 |   1 +
 21 files changed, 1423 insertions(+), 15 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c
 create mode 100644 tools/perf/tests/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.h

-- 
2.56.1.987.g2ec0ab4260-goog


