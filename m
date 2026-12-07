Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1D9606A330
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jjDY6X3G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mF0X6UlV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rve5h5qKiDaP5KTYLb1X8UM8zlXu4Uiqda1wUUyOGh8=; b=jjDY6X3GghZxT1af0J8owrHko+
	FNHTgRJBI9alqDDMK1wfALjlsrmFpCt3ZNL+4QQPYgaTT/ruMCJo2MpBYsVZ2MHHl/WQ+x3CUKqyV
	s2oXRWP8Qr1AxYJadx2alLU+dfmqgo1/imdD4TrTpnkVmnI9M+upufxf0+5VYMniWrnWZwqJPwv8z
	L6rAOaDxqWFSJWnYFeL0qNG7tBOgmN2LOxdasN/DQBLDOTmu/yWzynV7JVHYhGb9K5V7PHWXCCwfE
	pd0ldiZmumHpKJr948nLIlV4RCGIeEQNeRjAzm/GQYLsWcmsg4QLL0tBl7iBK5YMKvavGjEWnEPAq
	JfAH8Q/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6j-000000064J3-1SdN;
	Mon, 07 Dec 2026 14:54:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6h-000000064Ib-279B
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE888621A9;
	Mon,  7 Dec 2026 14:54:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24971F00A11;
	Mon,  7 Dec 2026 14:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655262;
	bh=Rve5h5qKiDaP5KTYLb1X8UM8zlXu4Uiqda1wUUyOGh8=;
	h=From:To:Cc:Subject:Date;
	b=mF0X6UlVF+YGpcKwWoT41G1r4SRqXPn3/Jde+ErfvPJYd5m90c+wjRY8j7e5+jQ/Q
	 Otgop7a9BdmcBaz8IYUV6OBxAynvtIslvT2sgUDHtQUjAXvjYG7LVyCYPYMmsNDdeE
	 jIeSkqzTPK+T9HHjhZ4uTZkZPXROXHzNC9+LGSfmwlp/Fk6pcqqdfdE9udjM7QJjeT
	 D63DNM02IgWso+Cm+yxwg1hAYOhBVDpd4Ge+grjseT13pF+EMdrlQVxD9CKrQs/BKd
	 12E1vEVshDDfLAKHfNKwt1spFw2ikhEcVeUMRWDtq/P8R1mHYaE6zILxD3DebVpd0V
	 0AKOMq7qXtenA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Christoph Hellwig <hch@lst.de>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Justin Tee <justin.tee@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	Shai Malin <smalin@marvell.com>
Subject: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target and host drivers
Date: Mon,  7 Dec 2026 14:53:20 +0000
Message-ID: <20261207145416.3697979-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses ten critical issues across NVMe target (PCI EPF,
FC, core, auth, passthru, and ZNS) and host (PCI and TCP) drivers,
grouped by driver.  The fixes cover request completion and bio
lifetime ordering, completion queue wrap-around, DMA error unwinding,
controller and namespace RCU teardown, DH parameter validation, quirk
list cleanup, and RCU-safe netdevice lookup.

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Chaitanya Kulkarni <kch@nvidia.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Daniel Wagner <dwagner@suse.de>
Cc: Hannes Reinecke <hare@suse.de>
Cc: James Smart <jsmart2021@gmail.com>
Cc: Jay Freyensee <james_p_freyensee@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <jthumshirn@suse.de>
Cc: Justin Tee <justin.tee@broadcom.com>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Le Moal <dlemoal@kernel.org>
Cc: linux-nvme@lists.infradead.org
Cc: Logan Gunthorpe <logang@deltatee.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>
Cc: Nilay Shroff <nilay@linux.ibm.com>
Cc: Omkar Kulkarni <okulkarni@marvell.com>
Cc: Paul Ely <paul.ely@broadcom.com>
Cc: Prabhakar Kushwaha <pkushwaha@marvell.com>
Cc: Rick Wertenbroek <rick.wertenbroek@gmail.com>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Shai Malin <smalin@marvell.com>

Lee Jones (10):
  nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
  nvmet-pci-epf: Handle ring wrap-around in CQ full check
  nvmet-fc: Preserve SG count and handle DMA map failure in
    alloc_tgt_pgs
  nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
  nvmet: Free namespace via kfree_rcu_mightsleep()
  nvmet-auth: Reject empty DH value when DH group is negotiated
  nvmet-passthru: Free request and run effects before completing
  nvmet-zns: Release bio before completing zone append request
  nvme-pci: Free quirk list after unregistering PCI driver
  nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()

 drivers/nvme/host/pci.c                |  2 +-
 drivers/nvme/host/tcp.c                |  9 +++++--
 drivers/nvme/target/core.c             |  2 +-
 drivers/nvme/target/fabrics-cmd-auth.c |  2 ++
 drivers/nvme/target/fc.c               | 35 ++++++++++----------------
 drivers/nvme/target/passthru.c         |  6 +++--
 drivers/nvme/target/pci-epf.c          | 17 ++++++-------
 drivers/nvme/target/zns.c              |  5 ++--
 8 files changed, 39 insertions(+), 39 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


