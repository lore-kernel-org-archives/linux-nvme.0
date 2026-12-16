Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4879F606A332
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XlsIR7Ta;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vb/0PSME
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9FajNehve0Jfu6l9xuEquBo1PmslhJ/tUjMr9rUKxAM=; b=XlsIR7Takpr0RZG3Ig0SrT83e2
	7A8Vw+Xii5Rwngsqx2zjkZ9PsYAs934z2LSnJUOW/njzcAG+JMhcO1J2DrVnM2P34xhG4sswG7/Cw
	GQ2Kqbt/JAU86QndwmYbxqdI+GqJ8F0rhx/hhGF6Eq9NgtIgc8099Mi4DsS3jjBQirvySV7Rx23Sx
	9VoyUeIQNku4zt0e7heuR6jUNoeyPnjkmNzd+YYocFv/mzEF/2a4qqnlID2va/vw6m5MWo4ivK6Aa
	+kev+padNQC0uok0WhSJKq7HSGZNnoBISerDoj6tht185Sq135s9aRpwEVHwJ4B8htsWhQSK89z1r
	jKesIcjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhCF-0000000CR6s-0gXq;
	Wed, 16 Dec 2026 05:04:59 +0000
Received: from mail-dl1-x1248.google.com ([2607:f8b0:4864:20::1248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhCC-0000000CR63-2zdi
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:04:58 +0000
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b5fdc87860so1762460c88.0
        for <linux-nvme@lists.infradead.org>; Tue, 15 Dec 2026 21:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397495; x=1798002295; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FajNehve0Jfu6l9xuEquBo1PmslhJ/tUjMr9rUKxAM=;
        b=Vb/0PSME6Z0nocr5F7eMhYIc/2M52M+p1B4vPu/kE39YpLmtTtJADLVuGbGl4uNkEF
         JwKkavurv7X3qgIeHaEflAlWqN2ylVNsQ2Clk6xLuUUCSY4nCm6AeIM31KDtvV5sifei
         z/r5eXNrdx4D3mx4+qE9Lwo9CYLF7zsnKtghFsPDYJzMjee08ihpcwURsLFClAOvShRk
         rTE3MRIfYazcl1Lco4KwXOayBSRUC+RlzQo1QLeET1LHJVSoD0M7IQd2o68lwIhtb2OE
         SOtPIqdMOUYAGPd5nc2BKRcZOFawml2Sf/g3mO0H+6x3h6X/yJe0PcxhnQTnuOnNQhoN
         d+Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397495; x=1798002295;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9FajNehve0Jfu6l9xuEquBo1PmslhJ/tUjMr9rUKxAM=;
        b=zhkoHNweoRX86c9qsdOFmWsjeIF2b8supgaIvAtn9E4v0ppbvSiwfnhkvQc2qphwfP
         C8Z/ThBKaoruC6tQCPsEwMm2gSy8t1iHZ7wif91EOy7MNQKTma0VvobEbDVN1exRjXyS
         A18I0QMhXXu1rtMZzUgti6QF9V1xVOAuoU9wBrkqEXa27w7BNawmlNTuZRG1Fqc5EHt6
         oABQfCjyaAUPAVrQahaXyxhkQd8F5cCRPVxfLWfWnykH5w4yvfhnO+q8GhqSpr9/Cq1V
         V5CAe6KC+N1vFtu6GjJE0OmcrJTL8/IUlBUC1GEjp7TuFRzDRiE+tPQBQC1OGeakT9Un
         aa7w==
X-Forwarded-Encrypted: i=1; AL+hErFqP9p/9mCF5eOGaekQeAJPwWJoOUhERMzDrRCcTwcY3BeWAdA9Zbs5I1rfi7W94fNmZfXi5E27KL2l@lists.infradead.org
X-Gm-Message-State: AB4q+uEJbJTIrWbi3p4PlZedi9vQ8fYGHImCq93p4ZoG8EVxx2JE8aZG
	4mFAzxCWf1NSJ1nDwBfYuuMQfJsmIGD0W7PdnbEWVkYC7ar+/9hh+4D5YukoqUQUmwce3Hx3Awn
	xc7OKYLZhfA==
X-Received: from dlep20-n1.prod.google.com ([2002:a05:701b:4594:10b0:1b9:ae16:2bd5])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ccc4:20b0:1b7:7a81:7a22
 with SMTP id a92af1059eb24-1b852b0c871mr1606815c88.2.1797397494673; Tue, 15
 Dec 2026 21:04:54 -0800 (PST)
Date: Tue, 15 Dec 2026 21:04:45 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216050448.4104876-1-irogers@google.com>
Subject: [PATCH v6 0/3] perf pmu: Add tool-provided NVMe PMU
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
X-CRM114-CacheID: sfid-20261215_210456_881595_CC98B8A7 
X-CRM114-Status: GOOD (  19.19  )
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a tool-provided PMU for NVMe controllers using libnvme,
following the same pattern as the existing tool, hwmon, and drm PMUs.
Each discovered controller is exposed as an 'nvme_<idx>' PMU (with
alias '<ctrl>', e.g. 'nvme_0' and 'nvme0') providing events from
standard NVMe log pages: SMART / Health Information, Endurance Group
Information, Flexible Data Placement (FDP) Statistics, Error
Information, and Zoned Namespaces (ZNS) Changed Zones.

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
scripts. As with hwmon_pmu and drm_pmu, NVMe controller discovery is
gated behind PERF_TOOL_PMU_TYPE_NVME_MASK so targeted event lookups skip
NVMe scanning, and Admin Get Log Page probing is deferred until NVMe
events are actually enumerated or opened.

Example Output
==============
Listing available NVMe events (unsupported log pages on the controller
are marked deprecated and hidden from default 'perf list'):

 $ perf list nvme

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_crit_comp_time
        [Critical composite temperature time. Unit: nvme_0]
   smart_ctrl_busy_time
        [Controller busy time. Unit: nvme_0]
   smart_data_units_read
        [Data units read (in 1000s of 512-byte units). Unit: nvme_0]
   smart_data_units_written
        [Data units written (in 1000s of 512-byte units). Unit: nvme_0]
   smart_host_read_commands
        [Host read commands. Unit: nvme_0]
   smart_host_write_commands
        [Host write commands. Unit: nvme_0]
   smart_media_errors
        [Media errors. Unit: nvme_0]
   smart_num_err_log_entries
        [Number of error log entries. Unit: nvme_0]
   smart_power_cycles
        [Power cycles. Unit: nvme_0]
   smart_power_on_hours
        [Power on hours. Unit: nvme_0]
   smart_temperature
        [Temperature. Unit: nvme_0]
   smart_unsafe_shutdowns
        [Unsafe shutdowns. Unit: nvme_0]
   smart_warning_temp_time
        [Warning temperature time. Unit: nvme_0]

 $ perf list --details nvme_0/smart_temperature/

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_temperature
        [Temperature. Unit: nvme_0]
     nvme/config=0x20001/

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

Changes in v6:
- Address Sashiko feedback on v5 across Patches 1 and 2 (Patch 3 had no
  issues):
  - Build / feature detection: drop duplicate libnvme from
    FEATURE_TESTS_EXTRA (keep in FEATURE_DISPLAY and FEATURE_DUMP_EXTRA,
    fixing NO_LIBNVME=1 make feature-dump and avoiding duplicate
    FEATURE-DUMP entries), include <stdbool.h> in test-libnvme.c, and
    probe the multipath path, Endurance Group identify, and NVMe status
    helpers.
  - Name controller PMUs 'nvme_<idx>' (e.g. 'nvme_0' with alias 'nvme0')
    so pmu_name_len_no_suffix() and perf_pmus__scan_skip_duplicates()
    deduplicate multi-controller listings on default 'perf list', and
    populate ps->pmu_glob for '--unit', '--cputype', and 'tracepoint' in
    JSON mode in builtin-list.c so 'perf list -j' skips non-matching
    NVMe controllers without issuing Admin ioctls.
  - Switch NVMe events from is_uncore + system_wide + CPU-0 pinning to
    perf_pmu__reads_only_on_cpu_idx0() (matching tool_pmu) with a single
    controller FD/state on (0, 0), rejecting 'cpu=' terms. This prevents
    dropped events under '-C' with '-A'/'--per-core', eliminates
    out-of-bounds thread-map reads in 'perf stat --per-thread', and
    avoids FD/ioctl/count multiplication.
  - Track a single pending post-disable snapshot in evsel->nvme.state so
    disabled '--control' intervals in 'perf stat -I' report
    '<not counted>' instead of re-adding stale gauge values or bumping
    ena/run.
  - Discover ZNS namespaces across both nvme_ctrl_for_each_ns() and
    nvme_ctrl_for_each_path()/nvme_path_get_ns() for CONFIG_NVME_MULTIPATH,
    and clear log_supported[NVME_LOG_ZNS] before open() when zns_nsid is
    0 so unprivileged 'perf list' does not advertise zns_nrzid on
    non-ZNS drives.
  - Auto-discover the controller's default Endurance Group ID via
    nvme_identify_endurance_group_list() / nvme_identify_ns() instead of
    hardcoding ENDGID 1, and add an optional 'endgid=<N>' event term
    (in attr.config1) for Endurance Group and FDP events.
  - Classify NVMe completion status codes via nvme_status_code_type() /
    nvme_status_code() so transient errors (e.g. NVME_SC_INTERNAL,
    NVME_SC_ANA_TRANSITION) map to -EIO/-EAGAIN and do not permanently
    mark supported log pages deprecated.
  - Tag log_cache entries with phase (open/enable/disable/read) and
    endgid so sibling events share a single atomic Admin ioctl per phase
    even in non-interval 'perf stat'.
  - Continue enabling/disabling remaining group members in
    evsel__{enable,disable}[_cpu]() when an NVMe member or leader ioctl
    fails so active state and evsel->disabled stay in sync.
  - Expand unit tests in Patch 3 for numeric PMU naming, 'endgid=' term
    validation, 'cpu=' rejection, reads_only_on_cpu_idx0 '-C' and
    multi-thread map preservation, and group disable error handling.

Changes in v5:
https://lore.kernel.org/linux-perf-users/20261214234435.2843203-1-irogers@google.com/
- Address Sashiko feedback on v4 across all three patches:
  - Build / feature detection: move libnvme out of FEATURE_TESTS_BASIC,
    use --static-aware $(PKG_CONFIG) in tools/build/feature/Makefile and
    tools/perf/Makefile.config, probe libnvme 1.4+ FDP/ZNS APIs in
    test-libnvme.c, and wire libnvme/NO_LIBNVME into builtin-check.c,
    Documentation/perf-check.txt, Makefile.perf, tests/make, and
    scripts/install-build-deps.sh.
  - Fix Endurance Group data_units_read, data_units_written, and
    media_units_written scale back to 512000B (1000s of 512-byte units)
    matching NVMe log page 09h and nvmet_execute_get_log_page_endgrp().
  - Check evsel__is_retire_lat() before evsel__is_nvme() in
    evsel__read_counter() and NULL-guard evsel->core.fd in
    evsel__nvme_pmu_read() to avoid crashing on :R modifiers.
  - Implement enable/disable snapshotting and monotonic accumulated
    state in evsel->nvme.state, handle EMFILE with
    rlimit__increase_nofile(), auto-discover ZNS namespace IDs, remove
    #include <libnvme.h> from nvme_pmu.h, skip non-matching NVMe PMUs in
    perf list before probing, leave events visible on -EACCES/-EPERM,
    propagate broken NVMe group leader failures, skip evsel__fallback(),
    and cache log-page snapshots across sibling events.

Changes in v4:
https://lore.kernel.org/linux-perf-users/20261214215445.1896086-1-irogers@google.com/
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
  standard event qualifiers ('name=', 'metric-id='), and guard NULL
  term->config when formatting parse errors.
- Check allocation failures (-ENOMEM), propagate initial log read errors
  (-EPERM / -EOPNOTSUPP) in evsel__nvme_pmu_open(), use an aligned union
  of NVMe log structures in nvme_pmu__read_val(), wire up
  perf_pmus__find_by_type() for NVMe PMU types, and propagate
  nvme_pmu__check_alias() errors in perf_pmu__check_alias().

Changes in v2:
https://lore.kernel.org/linux-perf-users/20260609165726.786694-1-irogers@google.com/
- Include test-libnvme.c in test-all.c and add libnvme to
  FEATURE_PKG_CONFIG.
- Use get_unaligned_le*() helpers when reading NVMe log fields.
- Move baseline state from tool-owned evsel->priv into struct evsel's
  tool union and free it in evsel__exit().

v1:
https://lore.kernel.org/linux-perf-users/20260609070348.541964-1-irogers@google.com/

Ian Rogers (3):
  perf build: Add libnvme feature detection
  perf pmu: Implement tool-provided NVMe PMU
  perf tests: Add NVMe PMU event parsing test

 tools/build/Makefile.feature             |    1 +
 tools/build/feature/Makefile             |    4 +
 tools/build/feature/test-libnvme.c       |   37 +
 tools/perf/Documentation/perf-check.txt  |    1 +
 tools/perf/Documentation/perf-list.txt   |   13 +-
 tools/perf/Makefile.config               |   16 +-
 tools/perf/Makefile.perf                 |    2 +
 tools/perf/builtin-check.c               |    1 +
 tools/perf/builtin-list.c                |   66 +-
 tools/perf/builtin-stat.c                |   14 +-
 tools/perf/scripts/install-build-deps.sh |    6 +
 tools/perf/tests/Build                   |    1 +
 tools/perf/tests/builtin-test.c          |    1 +
 tools/perf/tests/make                    |    4 +-
 tools/perf/tests/nvme_pmu.c              |  729 +++++++++++++
 tools/perf/tests/tests.h                 |    1 +
 tools/perf/util/Build                    |    1 +
 tools/perf/util/evsel.c                  |   73 +-
 tools/perf/util/evsel.h                  |    5 +
 tools/perf/util/nvme_pmu.c               | 1243 ++++++++++++++++++++++
 tools/perf/util/nvme_pmu.h               |  163 +++
 tools/perf/util/parse-events.c           |   10 +-
 tools/perf/util/pmu.c                    |   20 +
 tools/perf/util/pmu.h                    |    8 +-
 tools/perf/util/pmus.c                   |   31 +-
 tools/perf/util/pmus.h                   |    1 +
 tools/perf/util/print-events.h           |    2 +
 27 files changed, 2402 insertions(+), 52 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c
 create mode 100644 tools/perf/tests/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.h

-- 
2.56.1.987.g2ec0ab4260-goog


