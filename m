Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0A7606A335
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 03:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HG/yNxCq;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=RK/q77r/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=; b=HG/yNxCqCSM0ah
	pJWADSre1Csx4uhPrzeuAFylO0Cz6VqIJmZooTXcAOQEH2uoRmiD3GtW+l8RgJFPf2e8siDBTb12W
	jocS0/ysy6+sbIfNd9VCE9rheatIPFKZK+pxeNe0nRYur1CvKU19k+4zrrt94qrOgUSYavDdnQwHU
	Pw0Gnowr8lw+ABTsC3k4UzDVpRGt9R4nSiOX+7eRtA4TijMhUcpCpKBgVYm+rCV1B63TrT3cyoit7
	QYX8HbXdN1gfHl51dAJzdiX0Db63HOndHgtHnPWnMLfJB/q+u7qNICCHXr79uAsTr2fXhnxAxJCzr
	I6xcQSkOBYM2j2WN95wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik8C-00000004yrd-2AAp;
	Wed, 30 Dec 2026 03:13:40 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik89-00000004yqt-3MOV
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 03:13:39 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5ffcf1681so9061156c88.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 19:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798600417; x=1799205217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=;
        b=RK/q77r/VWMOIfBokfj0Wp1yeu88gJ6NG4pnGhGHZdX8hvYJ7MumNMdhmzandGbbSZ
         jpungoxEuSWkUFnMknHvRUfTX/J0e6rDbmR72imBG8gl3AvNJfrUdg30FhyjAwWCtz3h
         H3LqKi5YmB9gSy/vceTK2II+vPJwRPNgv4STQedGP3uV7TnE3TpVWRbRAxa92p85aQqA
         784o6YY2pnx6iHptRf9ONdWTmncNsiaT1jPnhxIz2W+l+CczRRpct0tBQb7uFfbVeaNs
         xlg916qEFac0v4gpZBUsTkV3cTvok98XH0DIsqYF2VpNPTEJO4HC4ZEVL23HCStftGP7
         x8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600417; x=1799205217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=;
        b=vmVZOMNtCnO9wN1+C9zhVupPAmCSAyQ9yufpxVo4aj2b40hv2R5T+oj3xNXeDxSI60
         dGbsHyFt0I1sLCO9wELb2ubv4HhjEgRsMxjfnl1xNkIz4cLuwcu3dvIyRDVyZ7e3BtS0
         IY8L28jDBltLzQHtfZ48i1V0v08sIO3gY6CjQ8bEVyoLT/qHkKjR/NpItCXsdXCu/Trr
         uqF5e18krY9Nyf0Pr6lejllt7IHMw5d1MaXwoJRDggRdKTR+aKRnsOWHb/TOP/+BpaC4
         hdwmoEjf+r0dn9ASq1twH9cz09K6M6G45KKsq0F4uc0Z7by/xSEc2yiOli0hYfIYoGq3
         yn9A==
X-Forwarded-Encrypted: i=1; AL+hErGNj9zi6MMPHhQerxknURIlAmmPOaoylLV+7JAfu40YHkMbaJQP84UxUWGd6Goo2jPSSyVG7mxVHR/2@lists.infradead.org
X-Gm-Message-State: AB4q+uG3SLNPg7ikkG1YMyUDYJItO2glj/5QW6DvqchfGX8l13CzdAoq
	6EoEuUq54U99j372MEO9wjquOW2/gwG6rDf/3Bfy8Ibnz8+jc7d8SpEN1c5KJ3RLvVg=
X-Gm-Gg: AZFdTZcIDHUFSDk+slKUW9OQVka60eiNFtO9g+BFrmqJJZ67o5lXHNL/5gC4MJVXPHR
	V8ThcuM5FpmvWjlVAVd57XA1Kr+UHvq37zO87WNhR82JUuZPjrXbGxBcU6BUXZTuPWeJnzKrfL7
	EIFH1S0tnlU3Bt28K4rW7TFV+xlIjR66LPiKUaCp6f4D1MXHbIu9IaLagJiL07Rp/O5wT0HeIf0
	G122QRBwrw4sWJBpeciHHhho+sgLW2VlYLMvhC2wJ3KgmsfoBTAon16MrNSa/d3Qvss64RBgNng
	o0Dr3A24MD3dfOBu16GgWUn/U9PS0cDbmS16bHnPgWFhxkhDSJ4k4iO6KZlIQm8aV/2FuHjtG2l
	tqkuBOM7TQ2AL+cn6iuaR85BjaXQBHFXvMuCfZ+Q02LTnUxzuocaCNgAiAWlRbzauIIVvCelSqu
	vx8+evLOkXVlu0A6RQDJk/PhpAC32Tzb42WqRsuEUREf8JCyhkUwle5Sry4KFGIc6MI6f0ROUjC
	fXRuWq8W37BTN0Z1d1muzfqTgB6CmShmqnYMiFMj0ve4T0ls48XqiVvMVqzhQtQ9uBMyCjVV2Ao
	gr+mil9rXWRv/rI5NtY1yfQ9GHbFtJDsmPCigsbUhLUTkVzfjlv4Kmi//4fM3eh5PyqtwLQLMt3
	GtTVl3FK9B3YyIcOSuUAL
X-Received: by 2002:a05:701a:cbde:20b0:15b:7f7a:730d with SMTP id a92af1059eb24-1c9ba3536f1mr22114831c88.28.1798600416796;
        Tue, 29 Dec 2026 19:13:36 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([67.208.231.220])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm92367947c88.3.2026.12.29.19.13.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:13:36 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: linux-block@vger.kernel.org
Cc: shinichiro.kawasaki@wdc.com,
	nilay@linux.ibm.com,
	linux-nvme@lists.infradead.org,
	dwagner@suse.de,
	hare@suse.de,
	sagi@grimberg.me,
	kbusch@kernel.org,
	iyamahata@crusoe.ai,
	kiyer@crusoe.ai,
	ganbalagane@crusoe.ai,
	sjpark@crusoe.ai,
	bchen@crusoe.ai
Subject: [PATCH blktests v3] nvme/086: test the per-queue io_cpu sysfs attribute
Date: Tue, 29 Dec 2026 19:13:29 -0800
Message-ID: <20261230031329.7870-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <avglC5DZBx6_P0M5@shinmob>
References: <cover.1794015622.git.saravanand@crusoe.ai> <20261107095350.98072-1-saravanand@crusoe.ai> <7a2bcf1c-990f-46fa-badd-dc1b14dfa96f@linux.ibm.com> <20261110115005.47367-1-saravanand@crusoe.ai> <avglC5DZBx6_P0M5@shinmob>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_191337_847885_C670DFF3 
X-CRM114-Status: GOOD (  18.92  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-tcp exposes /sys/class/nvme/nvmeX/queues/<qid>/io_cpu and managed,
so a control plane can choose the CPU that runs each I/O queue's socket
work [1]. Test that

  - io_cpu reads back a written CPU and rejects invalid values
  - managed is read only and turns 0 once io_cpu is written
  - an assignment and the queue directories survive a controller reset
  - the queue directories follow the queue count as attr_qid_max
    shrinks and grows it
  - removing the controller while io_cpu is written completes

The test skips when the kernel does not have the queues/ directory or
the io_cpu attribute.

[1] https://lore.kernel.org/linux-nvme/cover.1794015622.git.saravanand@crusoe.ai/

Assisted-by: Claude:claude-opus-5-5 [Claude Code]
Signed-off-by: Saravanan D <saravanand@crusoe.ai>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
---
Changes since v2 [2]:
- Rebase on master (bf3b597fb2a5) and renumber from nvme/081 to
  nvme/086. The test itself is unchanged.
- Add Nilay's Reviewed-by.

[2] https://lore.kernel.org/all/20261110115005.47367-1-saravanand@crusoe.ai/

 tests/nvme/086     | 208 +++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/086.out |   2 +
 2 files changed, 210 insertions(+)
 create mode 100755 tests/nvme/086
 create mode 100644 tests/nvme/086.out

diff --git a/tests/nvme/086 b/tests/nvme/086
new file mode 100755
index 0000000..0bda988
--- /dev/null
+++ b/tests/nvme/086
@@ -0,0 +1,208 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Saravanan D <saravanand@crusoe.ai>
+#
+# Test the per-queue io_cpu sysfs attribute of nvme-tcp
+
+. tests/nvme/rc
+
+DESCRIPTION="test the per-queue io_cpu sysfs attribute"
+
+requires() {
+	_nvme_requires
+	_have_loop
+	_require_nvme_trtype tcp
+	_require_min_cpus 2
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+# last CPU in the online list, and the first CPU id past the possible ones
+last_online_cpu() {
+	awk -F'[-,]' '{ print $NF }' /sys/devices/system/cpu/online
+}
+
+first_impossible_cpu() {
+	echo $(( $(awk -F'[-,]' '{ print $NF }' /sys/devices/system/cpu/possible) + 1 ))
+}
+
+nr_queue_dirs() {
+	local nvmedev="$1"
+
+	find "/sys/class/nvme/${nvmedev}/queues" -mindepth 1 -maxdepth 1 \
+		-type d 2>/dev/null | wc -l
+}
+
+# queue_count includes the admin queue
+queue_count() {
+	cat "/sys/class/nvme-fabrics/ctl/$1/queue_count"
+}
+
+expect_queue_dirs() {
+	local nvmedev="$1"
+	local expected="$2"
+	local nr
+
+	nr=$(nr_queue_dirs "${nvmedev}")
+	if [[ "${nr}" -ne "${expected}" ]]; then
+		echo "${nr} queue directories, expected ${expected}"
+		return 1
+	fi
+	return 0
+}
+
+expect_attr() {
+	local file="$1"
+	local expected="$2"
+	local value
+
+	value=$(cat "${file}")
+	if [[ "${value}" != "${expected}" ]]; then
+		echo "${file}: read ${value}, expected ${expected}"
+		return 1
+	fi
+	return 0
+}
+
+test_read_write() {
+	local qdir="$1"
+	local cpu="$2"
+	local bad
+
+	expect_attr "${qdir}/1/managed" 1
+
+	echo "${cpu}" > "${qdir}/1/io_cpu"
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+	expect_attr "${qdir}/1/managed" 0
+
+	for bad in "$(first_impossible_cpu)" -2 abc 0x1; do
+		if { echo "${bad}" > "${qdir}/1/io_cpu"; } 2>/dev/null; then
+			echo "io_cpu accepted ${bad}"
+		fi
+	done
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+
+	if { echo 1 > "${qdir}/1/managed"; } 2>/dev/null; then
+		echo "managed is writable"
+	fi
+
+	echo unbound > "${qdir}/2/io_cpu"
+	expect_attr "${qdir}/2/io_cpu" -1
+	echo -1 > "${qdir}/2/io_cpu"
+	expect_attr "${qdir}/2/io_cpu" -1
+	expect_attr "${qdir}/2/managed" 0
+}
+
+test_reset() {
+	local nvmedev="$1"
+	local qdir="$2"
+	local cpu="$3"
+	local count
+
+	count=$(queue_count "${nvmedev}")
+	echo 1 > "/sys/class/nvme/${nvmedev}/reset_controller"
+	_nvmf_wait_for_state "${def_subsysnqn}" "live" || return 1
+
+	if [[ "$(queue_count "${nvmedev}")" -ne "${count}" ]]; then
+		echo "queue count $(queue_count "${nvmedev}") after reset," \
+			"expected ${count}"
+	fi
+	expect_queue_dirs "${nvmedev}" $((count - 1))
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+	expect_attr "${qdir}/1/managed" 0
+	expect_attr "${qdir}/2/io_cpu" -1
+	expect_attr "${qdir}/2/managed" 0
+}
+
+set_qid_max() {
+	local nvmedev="$1"
+	local qid_max="$2"
+	local retries=10
+
+	echo "${qid_max}" > \
+		"${NVMET_CFS}/subsystems/${def_subsysnqn}/attr_qid_max"
+	while [[ "$(queue_count "${nvmedev}")" -ne $((qid_max + 1)) ]]; do
+		if (( retries-- == 0 )); then
+			echo "queue count did not change to $((qid_max + 1))"
+			return 1
+		fi
+		sleep 1
+	done
+	_nvmf_wait_for_state "${def_subsysnqn}" "live" || return 1
+
+	expect_queue_dirs "${nvmedev}" "${qid_max}"
+}
+
+io_cpu_writer() {
+	local qdir="$1"
+	local cpu="$2"
+	local file
+
+	while true; do
+		for file in "${qdir}"/*/io_cpu; do
+			{ echo "${cpu}" > "${file}"; } 2>/dev/null
+			{ echo unbound > "${file}"; } 2>/dev/null
+		done
+	done
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local cfs_path="${NVMET_CFS}/subsystems/${def_subsysnqn}"
+	local skipped=false
+	local nvmedev qdir cpu writer
+
+	_nvmet_target_setup --blkdev file
+
+	# fabrics caps nr_io_queues at the online CPU count, hence the
+	# _require_min_cpus 2
+	_nvme_connect_subsys --keep-alive-tmo 1 --reconnect-delay 2 \
+		--nr-io-queues 2
+	_nvmf_wait_for_state "${def_subsysnqn}" "live"
+	nvmedev=$(_find_nvme_dev "${def_subsysnqn}")
+	qdir="/sys/class/nvme/${nvmedev}/queues"
+	cpu=$(last_online_cpu)
+
+	if [[ ! -d "${qdir}" ]]; then
+		SKIP_REASONS+=("missing per-queue sysfs directories")
+		skipped=true
+	elif [[ ! -f "${qdir}/1/io_cpu" ]]; then
+		SKIP_REASONS+=("missing per-queue io_cpu attribute")
+		skipped=true
+	else
+		expect_queue_dirs "${nvmedev}" 2
+		test_read_write "${qdir}" "${cpu}"
+		test_reset "${nvmedev}" "${qdir}" "${cpu}"
+
+		if [[ -f "${cfs_path}/attr_qid_max" ]]; then
+			set_qid_max "${nvmedev}" 1
+			expect_attr "${qdir}/1/io_cpu" "${cpu}"
+			set_qid_max "${nvmedev}" 2
+		fi
+
+		# remove the controller while its queue directories are written
+		io_cpu_writer "${qdir}" "${cpu}" &
+		writer=$!
+		sleep 1
+	fi
+
+	_nvme_disconnect_subsys
+
+	if [[ -n "${writer}" ]]; then
+		kill "${writer}"
+		wait "${writer}" 2>/dev/null
+	fi
+
+	_nvmet_target_cleanup
+
+	if [[ "${skipped}" = true ]] ; then
+		return 1
+	fi
+
+	echo "Test complete"
+}
diff --git a/tests/nvme/086.out b/tests/nvme/086.out
new file mode 100644
index 0000000..eb28d6f
--- /dev/null
+++ b/tests/nvme/086.out
@@ -0,0 +1,2 @@
+Running nvme/086
+Test complete
-- 
2.98.0


