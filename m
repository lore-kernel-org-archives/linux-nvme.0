Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116AB606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 16:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kVeJI2Um;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZiV8Yo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=; b=kVeJI2UmzGy7YwtTEo13k36A2g
	D1aJADIy3wRDdxZzLQRVDs7MvvsJBMCSNfSL774MbioTbFWJ1Q72Fupm2fx5XoRppGJCnCmK+4Mij
	sEXNJO+jR/9NVMJnbvLzR4OkI6MluEyd8qOPSrI2s1mLBS1wH0j+51YDahHMDR1LT9+BsgAKrqZDW
	10X2RUxYHgj8YD9s7Cj+h5m6voc/8G+7vxX93PryxL1I/E/hIiO48xt43jFxwEsXmacsb+QV3+qyT
	+Bf+0NAnxKhJwRya3qjCo9LGjyVR3NrH8xkP7LLgMZfy15t0a+gVRhz1LHBLX63z5OwErl5y6jnDv
	9tVgN8BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKAL-00000006Zt4-2rpt;
	Sun, 20 Dec 2026 16:53:45 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKAJ-00000006Zsg-0tHZ
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 16:53:44 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f45de3b78eso7921425ad.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 08:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785622; x=1798390422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=;
        b=cZiV8Yo2u2rIwH6k4VY9X13U00a86ujkt2sD+vG1gwn7y/trLUORXof5NPmwt5Be53
         1zbL0QsXQDJnW4WgBGW5o7BwMfTLOIvGvR4jJk5/fTz2XHQemQ9T+EEctpzCGf/Hp9vi
         A/XbNhJaMxcH+WvKBxYvUmheGhr0g9RKoDn3OSmKFDYISuAI2Ozdiw7+FQ7h250tYtW3
         5Aoi8gS/z38/PfrRo3UuUmQaLSQnH8xll0eMER4U+wbV1LOEDCygJgr1QQGdScpgGlou
         f4jE2dCaCrJ7V51kxHF8wnwwVPcq7IYGKfGy/LqlAZTBNoAVEM0wYysDxmCMWxs5zlE9
         RUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785622; x=1798390422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=;
        b=nowcT3hi584vmqcKTGWf75yDpuvWofTPVUoxEDaOtmeTxLToTrU3zp0aQJZY5CZwwF
         PsMXgiGvPZW1QCLj5Lj4E2vcjrAN+T9/Ahnc0rBQTnwMW7KWBoKR3tDsMyWE3MHPIGfL
         q0eKMbhuYJT1UxwPZ3nyb0/SGwWpoB9ZDWhTb2kH5hA+inVqIsMMHulp22rPmy/fUseI
         xKnkNzvx+iEFdBR2KDCRks/+IafzKbvufgFtHjuW0DRN0wcac2W2zx4qcMrzo4hYvMeO
         OBjHXgP1rSa81fkhznEpNtv9YY5bJxpmeCYhA6vkjDkdhv4YhzqhrTzGCXLqiG0GYpIp
         b6gA==
X-Forwarded-Encrypted: i=1; AL+hErGeBNzOpO1pGOssV3hZpuJhiyy4xeIFCwuAn8HSehXofHHmO47rb1vogTm0v49eBifSZGYw1SpLfQgV@lists.infradead.org
X-Gm-Message-State: AB4q+uGul1SN0wG9YileNTkHh6XDi0qcqVB1lkXmnpE7TwpOFM5fHEeM
	66CDk9YuKALvwuvHstnlbLnFIyj45jrTdBliAi4lLTInxdd7R/4GnIRX
X-Gm-Gg: AZFdTZe60I7ESSX1GufF7Axg/hDxpTvEvH9EJhIid50cfAjK6wRe5lAQvbY58tIkZI5
	LSU2nD2W9Ab7x5HU4aIqvxJfkjkeXLizBFvSyktk782OfMdm76F0ScWSP1pULxIYcwBtYYxuF41
	+/uRChmQ1gNEYPsnrXOXH1Hwo0WfRnvFCutqoVI6nzuvLRqZDZ8g29MmK6qrKveBf9YOelwYgDY
	5xRRDr92XhEYJmwGFnua9oADpce5sXFCoCxXLoPdh8SVfd+RH22YeB5CXkEE/m9q+OhZTElZpG8
	ntUPQBllPRFTk4JkNYBC3Hq4deVS1GqUxHefi/qo2T07c2DEpGyUPeD91C8cZvBJ7VUJYCTZJHm
	pVU60+rcVRX/+ZuUzucvKldNtNNG19CNk3PEhWLQHl008FVKYieh2nwUsbwOPjybd8Kxchlbwqs
	tF0yUupPxCdyrGfbd9XOFndrZAweMcK8I1VIiBiOr4IuJyMa92W/7conGWZ0xiuDJZljisVxAK3
	7oWffDl9V96F0Jm/vYKayUPIj21ZpczB/teWkSu3A2O8fuYOpgnbMLRBWlew96PwKPitSicLV9A
	8cKqf/6iH9smp8EG8KR40nxvzp3Wxi73MEZXo6/pU3qKN5iFAIQSk+pjcFkRAXGbjn/EjyJQDPY
	CLopKRs9og9aBQjC+ucK/f2PnG0oHCJaL1bwF
X-Received: by 2002:a17:90b:3850:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b9b3ac1c2dmr6421708a91.2.1797785622405;
        Sun, 20 Dec 2026 08:53:42 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm3651060a12.13.2026.12.20.08.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:53:41 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Mon, 21 Dec 2026 00:53:22 +0800
Message-ID: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_085343_286634_9B64E0EA 
X-CRM114-Status: GOOD (  19.90  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

overlayfs leaves the i_blkbits of its inodes at 0.  A target that takes
the block size of a file namespace from the inode reports an LBA data
size of 0 for a file on overlayfs, and the host hides the namespace:

  nvme nvme0: invalid LBA data size 0, skipping namespace

Back a namespace with a file on overlayfs and check that the host shows
it, with the size of the file and a logical block size of st_blksize,
capped at 4k.  The kernel fix is "nvmet: use vfs_getattr_nosec() for the
size and block size of file-ns".

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Tested on arm64 in a virtme-ng guest with nvme-loop, on nvme-7.5
(aa83af9da4f6) without and with [1], each with native NVMe multipath
on and off (nvme_core.multipath), 20 runs each.  Without [1] every run
fails:

  the host hides the namespace
  logical block size 512, expected 4096
  size 0, expected 1073741824

and the host logs "invalid LBA data size 0, skipping namespace".  Every
run with [1] passes.  make check is clean.

The test adds the namespace before connecting, as nvme/058 does, so
that the host finds it in its first scan.  Added after connecting, as
nvme/052 does, the namespace runs into the race that Nilay's fix [2]
closes: with [1], 18 of 40 such runs failed with "namespace ... not
created within 5 seconds", and with [2] on top, none of 40.

Keith's "nvme: test passthrough metadata with mixed memory data
vectors" [3] adds its test as nvme/084, so this one is nvme/085.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote this test
and ran it.  I reviewed it.

[1] https://lore.kernel.org/r/20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261002070249.338225-1-nilay@linux.ibm.com
[3] https://lore.kernel.org/r/20261215171524.2631442-1-kbusch@meta.com

 tests/nvme/085     | 84 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/085.out |  2 ++
 2 files changed, 86 insertions(+)
 create mode 100755 tests/nvme/085
 create mode 100644 tests/nvme/085.out

diff --git a/tests/nvme/085 b/tests/nvme/085
new file mode 100755
index 0000000..8151cdc
--- /dev/null
+++ b/tests/nvme/085
@@ -0,0 +1,84 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Chung-Wei Lan
+#
+# Test a namespace backed by a file on overlayfs. overlayfs leaves the
+# i_blkbits of its inodes at 0, so a target that takes the block size from
+# the inode reports an LBA data size of 0 and the host hides the namespace.
+# The target has to ask the file system, with getattr, for the size and the
+# block size.
+#
+# Regression test for patch "nvmet: use vfs_getattr_nosec() for the size and
+# block size of file-ns".
+
+. tests/nvme/rc
+
+DESCRIPTION="test a file namespace on overlayfs"
+QUICK=1
+
+requires() {
+	_nvme_requires
+	_have_driver overlay
+	_require_nvme_trtype_is_fabrics
+	_require_kernel_nvme_target
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local dir="${TMPDIR}/ovl"
+	local file uuid ns bs lbs size fsize
+
+	# The layers get a tmpfs of their own: TMPDIR may be on a file system
+	# that overlayfs can't use as its upper layer.
+	mkdir -p "${dir}/rw" "${dir}/merged"
+	mount -t tmpfs tmpfs "${dir}/rw"
+	mkdir "${dir}/rw/lower" "${dir}/rw/upper" "${dir}/rw/work"
+	mount -t overlay overlay \
+		-o "lowerdir=${dir}/rw/lower,upperdir=${dir}/rw/upper,workdir=${dir}/rw/work" \
+		"${dir}/merged"
+	file="${dir}/merged/img"
+	truncate -s "${NVME_IMG_SIZE}" "${file}"
+	fsize=$(stat -c %s "${file}")
+
+	# The LBA data size follows st_blksize, capped at 4k.
+	bs=$(stat -c %o "${file}")
+	if ((bs > 4096)); then
+		bs=4096
+	fi
+
+	# Add the namespace before connecting, so that the host finds it in its
+	# first scan. --no-wait-ns: a hidden namespace has no device node to
+	# wait for.
+	_nvmet_target_setup --blkdev none
+	uuid=$(_create_nvmet_ns --blkdev "${file}")
+	_nvme_connect_subsys --no-wait-ns
+
+	if _nvmf_wait_for_ns "${uuid}" created; then
+		ns=$(_find_nvme_ns "${uuid}")
+		if [[ "$(cat "/sys/block/${ns}/hidden")" != 0 ]]; then
+			echo "the host hides the namespace"
+		fi
+		lbs=$(cat "/sys/block/${ns}/queue/logical_block_size")
+		if ((lbs != bs)); then
+			echo "logical block size ${lbs}, expected ${bs}"
+		fi
+		size=$(($(cat "/sys/block/${ns}/size") * 512))
+		if ((size != fsize)); then
+			echo "size ${size}, expected ${fsize}"
+		fi
+	fi
+
+	_nvme_disconnect_subsys >> "${FULL}" 2>&1
+	_nvmet_target_cleanup
+
+	umount "${dir}/merged" "${dir}/rw"
+
+	echo "Test complete"
+}
diff --git a/tests/nvme/085.out b/tests/nvme/085.out
new file mode 100644
index 0000000..373fbd2
--- /dev/null
+++ b/tests/nvme/085.out
@@ -0,0 +1,2 @@
+Running nvme/085
+Test complete

base-commit: 3b78362fd99ca775730bbb1d575896af94d1dfd9
-- 
2.53.0


