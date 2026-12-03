Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4644606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ub3Dbcxb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiyO6Q9G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NvP+I0mCWPX+9oSBGdXLhQZrc5c9oPSXnHO0bMxUcAo=; b=ub3Dbcxb76+Pc+UMBYT8POkWul
	HNE2mNg53wUC3FJHgGPQJ+m7m9pK0zZt2G4p6gox4GOVRAwoRZSFeyPS/ZlvIKwNsf/SfsLWFhWKu
	yuka+xiVhcMAb5PtZYVAsfw9YLfCB1+ueNU6JFFDVjM+B/YkqN9mQ0tZxgb/dyDmGehNp4wQQUugc
	jOVmunt9aJTh0J6iyethK6NBLR2blSEMTtVVw0G4ukroUPiRyNFgCaAy7tkCTKnT5EzK3DjiolpLQ
	1tOiSFaiBL3osLqf+W5oKY9uA+N6/gB3k8hjyXbtP6vjZFOe6kUXMcxZO4BZAQYoNLbunGBwwMb01
	M+xFcuHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZELo-0000000G0ra-32WK;
	Thu, 03 Dec 2026 21:28:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZELo-0000000G0rU-083k
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 21:28:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21E1761EFB;
	Thu,  3 Dec 2026 21:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05371F000CE;
	Thu,  3 Dec 2026 21:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796333302;
	bh=NvP+I0mCWPX+9oSBGdXLhQZrc5c9oPSXnHO0bMxUcAo=;
	h=Date:From:To:Cc:Subject;
	b=aiyO6Q9GSi3dXyIhq2tjoGyE6I1e1VdZd9jrq0vyKInxY68QpWX93PimdTJe3UmD6
	 QrX+tvCkzjHYiIRKvlEoNbEStcAkF/cgAQMtaDa5u692tlLYa5DB5T9IkVYviS2yOF
	 1mchncBa7uRENu3YhyTEiFidL5uue5PhfWYsm6r6nQ1Dtw+so6MxbjGTNLWmaU6N84
	 aH15nWqVZmT5cCc1VH1Z1LEMzbI3zwgxNG6vFbMZp4u10WNHOO/nAQIupUiOP5B97r
	 S7W3cnGYV32XsD4hfjSYHrDg5xwfNp5HAMK9yUiOIQ9IEc5TIaZjRcyZaTM80qbo4x
	 cpDXRj99zNxSA==
Date: Thu, 3 Dec 2026 14:28:21 -0700
From: Keith Busch <kbusch@kernel.org>
To: axboe@kernel.dk
Cc: hch@lst.de, linux-nvme@lists.infradead.org
Subject: [GIT PULL] nvme fixes for Linux 7.4
Message-ID: <axHe9XzdY9nOR5ok@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 68099cf27253a8c89d703a282d3d811446d9453b:

  nvme-fabrics: use kfree_sensitive() for the old DH-HMAC-CHAP secret (2026-11-16 07:42:49 -0800)

are available in the Git repository at:

  git://git.infradead.org/nvme.git tags/nvme-7.4-2026-12-03

for you to fetch changes up to d647c9807cc0b0d3ae6fc4258ee473bb326603a7:

  nvme-hwmon: clamp threshold input before Kelvin conversion (2026-12-03 13:22:02 -0800)

----------------------------------------------------------------
nvme fixes for Linux 7.4

 - PCIe quirks for Micron 2100AI/AT and UMIS AM6B0
 - Fix PCIe resume when MMIO is slow to come back
 - Fix a missed doorbell write after passthrough requests
 - Validate dma-buf size and scatterlist bounds
 - Fix nvme-tcp socket use-after-release in polling, R2T length
   overflow, and target connect header digest handling
 - Fibre Channel host, target and fcloop fixes for reconnect, teardown
   and error paths
 - Multipath fixes for ANA timer teardown, delayed removal and path
   activation latency
 - Bound fabrics timeout options against overflow
 - Serialize DH-HMAC-CHAP secret updates and validate DH value lengths
 - Reservation report fixes for retry bounds, report tail data and
   legacy fallback
 - Target fixes for zone append size, passthrough LBA formats, CRTO,
   configfs and debugfs output
 - Limit Write Zeroes to 65536 logical blocks
 - Reject a controller type change on reinitialization
 - Misc fixes for tracing, hwmon thresholds and string handling

----------------------------------------------------------------
Andrew Stellman (3):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      nvme-hwmon: clamp threshold input before Kelvin conversion

Ankit Gupta (1):
      nvme: limit Write Zeroes to 65536 logical blocks

Artem Novak (1):
      nvme-pci: add missing newline to pci-dmabuf.h

Bean Huo (1):
      nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron 2100AI/AT

Bilal Hashim (1):
      nvme-pci: validate dmabuf size and sg_table bounds in nvme_dma_buf_io_map()

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Guixin Liu (11):
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme-multipath: delete the ANATT timer after draining ana_work
      nvmet: zero the reservation report tail beyond NUMD
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvme: guard nvme_strlen() against all-space strings
      nvme: trace the Set Features Save bit from the right position
      nvmet-fc: clear the DMA address of the fod that failed mapping
      nvme-fcloop: initialize port structures before publishing them
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvmet: read CRTO from the capability register

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Lin Tzu Yang (2):
      nvmet: fix one-byte overflow in configfs string show callbacks
      nvmet: use scnprintf() in the passthru device_path show

Luke Macken (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0

Martin George (4):
      nvme-sysfs: serialize DH-HMAC-CHAP secret updates
      nvme-fabrics: bound reconnect_delay to avoid overflow
      nvme-fabrics: bound keep_alive_tmo to avoid overflow
      nvme-fabrics: bound fast_io_fail_tmo to avoid overflow

Moritz Hiller (1):
      nvme-pci: wait for MMIO to come back after resume from suspend

Qiliang Yuan (3):
      nvme-multipath: keep a large delayed_removal_secs from wrapping around
      nvme-multipath: apply delayed_removal_secs changes to a pending removal
      nvme-multipath: don't wait for a grace period in nvme_mpath_set_live()

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Shao Mingyin (4):
      nvme-fc: initialize I/O queues added during reconnect
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace
      nvme: bound the reservation report retry loop

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Yehyeong Lee (1):
      nvme: reject a controller type change on reinitialization

Zhenwen Liang (1):
      nvme-tcp: avoid overflow in the R2T length check

 drivers/nvme/host/auth.c          | 13 ++++++++++
 drivers/nvme/host/core.c          | 46 +++++++++++++++++++++++++++++----
 drivers/nvme/host/fabrics.c       | 10 +++++---
 drivers/nvme/host/fc.c            | 28 ++++++++++++---------
 drivers/nvme/host/hwmon.c         |  2 ++
 drivers/nvme/host/multipath.c     | 40 ++++++++++++++++++++++++++---
 drivers/nvme/host/nvme.h          | 10 +++++++-
 drivers/nvme/host/pci-dmabuf.c    | 16 ++++++++++--
 drivers/nvme/host/pci-dmabuf.h    |  2 +-
 drivers/nvme/host/pci.c           | 53 +++++++++++++++++++++++++++++++++++----
 drivers/nvme/host/pr.c            |  6 +++--
 drivers/nvme/host/sysfs.c         | 38 +++++++++++++++++++++-------
 drivers/nvme/host/tcp.c           | 24 ++++++++++++++----
 drivers/nvme/host/trace.c         |  2 +-
 drivers/nvme/target/configfs.c    | 13 +++++-----
 drivers/nvme/target/debugfs.c     |  9 ++++---
 drivers/nvme/target/fabrics-cmd.c |  2 +-
 drivers/nvme/target/fc.c          | 23 ++++++++++-------
 drivers/nvme/target/fcloop.c      | 28 +++++++++++++--------
 drivers/nvme/target/passthru.c    |  5 ++++
 drivers/nvme/target/pr.c          |  3 +++
 drivers/nvme/target/tcp.c         | 15 +++++++----
 drivers/nvme/target/zns.c         | 13 +++++++++-
 23 files changed, 316 insertions(+), 85 deletions(-)


