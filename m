Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E66606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 16:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r7AHewOM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBF1B4fI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=; b=r7AHewOMq8evoiiahT2qdYlM9h
	bXnkI7AU4+/4U7AxqBOgbuPbi99TLdepXLJD0hb6quNrGjOeD7DnxSDbC1B174Lh/qfrDutmBCaFe
	/pmD6JossDc35eOBL81KeAQk/q1u5a0uWp0sCLil6DjMCstVCQl9020HfJyyz7Xq8/bs3S3Oywd9m
	5xxckM9XlCJYZCp9m0oHEtW+KYxEerUPaWt1y88yXRq7vMFJVgTPJ5PMg/66BXL4+hkEw3bHUmoI8
	V/plbN92DbvGAvW5TFeSLeCPh1JsQSRKUgvqmQMMoAohfLq+87e/UOpgq+/DkYNTKSNTgzCph+art
	tFDtvn9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgm5R-0000000FWb2-231A;
	Thu, 24 Dec 2026 16:54:41 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgm5O-0000000FWah-1VFn
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 16:54:39 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f7244a79e1so4780095ad.1
        for <linux-nvme@lists.infradead.org>; Thu, 24 Dec 2026 08:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131277; x=1798736077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=;
        b=cBF1B4fIElaOolCyv4cOQmdkLn41YIHZbx+uE2p7kECbeIcWdeZyh83M5U887mZadQ
         kt2MdYzVzz7tp+j1iyADNeb0Q0/jYwau4ouTr/mPfy+JGLd6KUt+rUfqCkuEhapjJ5F2
         nYo+y63fkdJRWotmRGCu/WMpGXufExRHH5M49Tyn9Xu33FSC7OSmLZSui1QL0veXU63Y
         31VNdxkgu/dw1tdcf9whtzoF6oqmq9b3luJ89975c7MX41ox6M4XETtg7fma+0+aZpEb
         8lERXpUzoExNzBdmOtb/s8D0R0OG0+qbWWXRh+pkbNcZwCoVRBvpTntHPRgLDHe456jU
         wzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131277; x=1798736077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=;
        b=l5RZzT4PsuKtp+1/H/piaguz8W6ihqbcdTusfSs0RiCGXAw2VQnUrm9Qy2G163Wj9h
         6ot2gvrc/+04zl1e0ZYVejQ/9lzB6fwNQT1MXP49IiIprfTnMc6LwN1SaVSnbERhVDaW
         jiC/U8VKDXoTUM+SmGCFWOLE5Kx+D238wBhsj6SiS2nzzdJq97+M0o18x6ruwZD3ESqa
         gJF93i1B7yri0+m+GBwhqeonrf1aiFrWbOQ7A/uCtIcrYboDdFmMWv7FQTzpIqwLC5Yf
         UFIVaFYc1QY4oGQQEfWDivJEJ/burZ+Vl0zD8bHZMiO3bf49tHYAPebj6mDRzv06WTT8
         OUKQ==
X-Forwarded-Encrypted: i=1; AL+hErEA9p4GiTZgeYK5VpYvZfOKRGLKwoWOA1+VlLikohLXAOSd9xyHICxdZuYuHUwYeeI2bRe/EUHwhz5j@lists.infradead.org
X-Gm-Message-State: AB4q+uEpqKCfMVHnstXcGrDfsLZIw8ekGFkyryfNCyed3DppgL9Lhoqf
	4NTiH2pUBHi4dSU4DirNXRBobNoqqXDZVRZoHubbTDHCpHxMZmpqi098XKccUA==
X-Gm-Gg: AZFdTZf0H4EOub71zS+YQHfoLplPdNOe1Pf+K+1dYqPTfWwmNEjO7lkVVR1dSPmsSeX
	ZuhdLM3l3H67iIZr8bEobE2g2P3BM5yohj5sVsvpbRlBn7qMTIa/YdsuT3iRlTHjDCaen7L2O0a
	MIFP7Z9a6xz1c/AczN1GIaVAEvGsFBNNq3pGe+em0yz0TMPdYrSIdqVFPuK8jsgvU09v0H1SmMo
	5L5pi5tfXiwsl3KyLHoPEIQ46JP44ysSFHRR/C0o/YxNGUZjpVeD+YiJ9vwprN7T21mzIRsKLBJ
	H01BPjt1718mo+Qbq9/7agcbON/whXjxIDgTgbN7xpbFPOiamJ2mIT65li7Ww5/euG/2omlofUT
	3VOQB9BBjC/sIUbh26zgkFrc248/ISg09n+pL+CwZBaKxA4QUAIttJbdUddJLDx68wwyKS4bCi1
	h6iJ1o8Ymk3BbEj98LORo/w57mA4KYI6yFweyqQZPUXWZsWn50e74JrVtfiTDRS9XTCSsk9uUgi
	+GMt7TigYlLuSEEZXxzPGPvOzFc5MhFhi/vCfRkJ618vhv4Y4m4KetHSWbodyqWDkgATqLVrCZ9
	qn1sEtYyH2ahhQNC1gOIBVshdOkPgJxj/6H0h3Aeiny0ZifibrOiPq6O4vatSBUZcMua11l98Ng
	s6wVw1OX+axGaPUyw8LTK8w4HKx90ZNLHu27WXtTpPiQ9LD2dtWuWFHTY4FE0DzSeSvsS
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr13697992a91.1.1798131277010;
        Thu, 24 Dec 2026 08:54:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (180-177-200-47.dynamic.kbronet.com.tw. [180.177.200.47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm24662238a91.13.2026.12.24.08.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:54:35 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH blktests v2] nvme/085: test a file namespace on overlayfs
Date: Fri, 25 Dec 2026 00:54:14 +0800
Message-ID: <20261225-blktests-nvme-085-v2-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_085438_440246_EB0DBE4A 
X-CRM114-Status: GOOD (  22.25  )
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

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Changes in v2:
- Use long options for mkdir, mount, truncate and stat (Shin'ichiro).
- Skip the test without CONFIG_TMPFS, stop when a mount or truncate
  fails, and unmount in a cleanup function too.  When v1 was
  interrupted, both mounts and its temporary directory stayed behind.
  Sashiko's review of v1 pointed these out.
- Rebase on master (bf3b597fb2a5).

What the test checks is the same as in v1, so Soumyadip's Tested-by is
kept.

v1: https://lore.kernel.org/r/20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com

Tested on arm64 in a virtme-ng guest with nvme-loop, on nvme-7.5
(aa83af9da4f6) without and with [1], each with native NVMe multipath
on and off (nvme_core.multipath), 20 runs each.  Without [1] every run
fails:

  the host hides the namespace
  logical block size 512, expected 4096
  size 0, expected 1073741824

Every run with [1] passes.  The guest has the coreutils of Ubuntu
26.04 (uutils); 3 runs per kernel with GNU coreutils end the same way.
A failing mount or truncate, or Ctrl-C while the host is connected,
leaves no mount, temporary directory, subsystem or controller behind.
make check is clean.

Keith's "nvme: test passthrough metadata with mixed memory data
vectors" [2] adds its test as nvme/084, so this one stays nvme/085.

Claude Code (Claude Opus 5.5 for v1, Opus 5.6 for v2, an AI coding
assistant) wrote this test and ran it.  I reviewed it.

[1] https://lore.kernel.org/r/20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261215171524.2631442-1-kbusch@meta.com

 tests/nvme/085     | 92 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/085.out |  2 +
 2 files changed, 94 insertions(+)
 create mode 100755 tests/nvme/085
 create mode 100644 tests/nvme/085.out

diff --git a/tests/nvme/085 b/tests/nvme/085
new file mode 100755
index 0000000..8846193
--- /dev/null
+++ b/tests/nvme/085
@@ -0,0 +1,92 @@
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
+	_have_kernel_option TMPFS
+	_require_nvme_trtype_is_fabrics
+	_require_kernel_nvme_target
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+cleanup_nvmet_overlay() {
+	_cleanup_nvmet
+	umount --quiet "${TMPDIR}/ovl/merged" "${TMPDIR}/ovl/rw"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local dir="${TMPDIR}/ovl"
+	local file opts uuid ns bs lbs size fsize
+
+	# The layers get a tmpfs of their own: TMPDIR may be on a file system
+	# that overlayfs can't use as its upper layer.
+	mkdir --parents "${dir}/rw" "${dir}/merged"
+	_register_test_cleanup cleanup_nvmet_overlay
+	mount --types tmpfs tmpfs "${dir}/rw" || return 1
+	mkdir "${dir}/rw/lower" "${dir}/rw/upper" "${dir}/rw/work"
+	opts="lowerdir=${dir}/rw/lower,upperdir=${dir}/rw/upper"
+	opts+=",workdir=${dir}/rw/work"
+	mount --types overlay --options "${opts}" overlay "${dir}/merged" ||
+		return 1
+	file="${dir}/merged/img"
+	truncate --size="${NVME_IMG_SIZE}" "${file}" || return 1
+	fsize=$(stat --format=%s "${file}")
+
+	# The LBA data size follows st_blksize, capped at 4k.
+	bs=$(stat --format=%o "${file}")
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

base-commit: bf3b597fb2a5e600044e2e8bccfeac84e29406a2
-- 
2.53.0


