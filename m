Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B94C606A32D
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 16:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jEr8Qlu0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC6JI4fF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lggYh9Zss+oaYvHFpGexEHI/AEBYnJ2h2DbJVxJpkb0=; b=jEr8Qlu0fHe9bh55ro4J+Zswj4
	qyS3B+VJtO1hP77y9Zh2s8HKaXxVQS4oGbVL1wMGtqf4OImf52RruiMKuOilyJ4zFMhmv0FV38Qsk
	6MPsKxRNX07gDmIDRtSRa9xxeu7cj4QgefbpbVJQz7bIxnPPTdFGHvPHbosEg+5fo2Dy5z82im2LN
	P6MCLK3dNZbWE+V9nLxloyuLhuUj9DAL4FhPHgSdis/L3l4B8hf/0VG+Vax970h0SN8Eg1O+2MF47
	obzoHyj+yqvR8CUDbBK8LWyQ++75Shgg2pI8BzUQLFnN0VwcEvSlxhkIb40X7sTXMgCBIqglxQdwT
	HPGASDgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbguB-0000000Fw5L-1JaV;
	Thu, 10 Dec 2026 16:22:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbguA-0000000Fw5E-2Pdb
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 16:22:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DF0142A35;
	Thu, 10 Dec 2026 16:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E331F00A04;
	Thu, 10 Dec 2026 16:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919722;
	bh=lggYh9Zss+oaYvHFpGexEHI/AEBYnJ2h2DbJVxJpkb0=;
	h=Date:From:To:Cc:Subject;
	b=jC6JI4fFpmmSvaxjdhXtVXBRPJmwpataZ4qgZvB38HEU6bX2hzk0aF9Fh9iaqfEeF
	 PNKV4O7vXi1eS2NfqVtOCg0jGhN/WxZuQslUpgAMDRGAuziV9Jz/wPgkebUVId0hMb
	 t5iAkbSE5qU7YNVPWrfEwe4jTGVIdL41nU554v9t1gP0cG7wlwyK4f/Af6Jh/4R8c5
	 hvi7bO1uUpsb+jEmZjsI4d5iq7C/RwmSiyRdy+uKXh0itmQ8W6hoW4kDMlUNjRS45w
	 vepDfR/PvOU5btlpAqWFt4EOH+lmYew2BXkSY5uMjjgkabnz8x9k54DfJUvCxkzqbD
	 ZBdnjQTUiBPNA==
Date: Thu, 10 Dec 2026 09:22:00 -0700
From: Keith Busch <kbusch@kernel.org>
To: axboe@kernel.dk
Cc: hch@lst.de, linux-nvme@lists.infradead.org
Subject: [GIT PULL] nvme updates for Linux 7.5
Message-ID: <axrRqCAHpkBeLV6g@kbusch-mbp>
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit aa7014f8d7565cfea117eac36a5de0a05eba65a4:

  cdrom: fix brackets (2026-11-09 14:41:45 -0700)

are available in the Git repository at:

  git://git.infradead.org/nvme.git tags/nvme-7.5-2026-12-10

for you to fetch changes up to 23d20e47c809c0cdacee1f7950edb6f2cbc1591b:

  nvme: round physical block size down to a power of two (2026-12-10 07:31:22 -0800)

----------------------------------------------------------------
nvme udpates for Linux 7.5

 - nvme-tcp per-queue sysfs directories, with a configurable io_cpu and
   the queue's socket addresses
 - hwmon alarm notifications on SMART / Health Status events
 - Report target backend transport errors as path errors
 - Advertise the nvmet-tcp transfer size limit through MDTS
 - Limit the nvme-tcp direct send path to poll queues
 - DH-HMAC-CHAP negotiation and key handling hardening in the target
 - Use-after-free and lifetime fixes across the target core, fc, zns,
   passthru and pci-epf code
 - Fabrics fixes for network namespace address resolution, host reuse,
   queue count parsing and rdma I/O queue teardown
 - Fix physical block sizes that aren't a power of two, compat submit
   I/O padding, and dma-buf I/O error codes
 - New quirk for SSSTC CL1 SSDs
 - Document the multipath sysfs attributes
 - Misc cleanups

----------------------------------------------------------------
Andrew Stellman (1):
      nvme-fabrics: limit nr_write_queues and nr_poll_queues when parsing

Anuj Gupta (1):
      nvme: return -EOPNOTSUPP for unsupported dma-buf I/O

Chengyuan He (1):
      nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs

Frank Li (1):
      nvmet: replace chan->device->dev with dmaengine_get_provider_device()

Gleb Chesnokov (1):
      nvmet: report backend transport errors as path errors

Guixin Liu (8):
      nvme: define an event bit enum for nvme_ctrl::events
      nvme: define the SMART / Health Status async event subtypes
      nvme-hwmon: notify hwmon alarms on the SMART / Health Status AEN
      nvme: document the per-subsystem iopolicy sysfs attributes
      nvmet: complete the passthru request after applying command effects
      nvmet-auth: reject negotiation when the configured DH group is not offered
      nvmet-auth: require a DH value when a DH group was negotiated
      nvme: document the per-path multipath sysfs attributes

Hannes Reinecke (1):
      nvme-tcp: use correct network namespace to resolve addresses

Kenta Akagi (2):
      nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
      nvmet-tcp: advertise a 4 MiB MDTS limit

Lee Jones (8):
      nvmet-pci-epf: Handle ring wrap-around in CQ full check
      nvmet-fc: Preserve SG count and handle DMA map failure in alloc_tgt_pgs
      nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
      nvmet: Free namespace via kfree_rcu_mightsleep()
      nvmet-zns: Release bio before completing zone append request
      nvme-pci: Free quirk list after unregistering PCI driver
      nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
      nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()

Li Youhong (1):
      nvme: round physical block size down to a power of two

Martin George (1):
      nvme-fabrics: avoid reviving a nvme_host on reuse

Nilay Shroff (1):
      nvme-tcp: expose per-queue socket addresses via sysfs

Pengpeng Hou (1):
      nvme: handle the compat submit-I/O command without copying tail padding

Saravanan D (2):
      nvme: add per-queue sysfs directories
      nvme-tcp: allow setting per-queue io_cpu through sysfs

Seiji Nishikawa (1):
      nvme-tcp: limit the direct send path to poll queues

Shu Takahashi (Velcore Consulting Inc.) (1):
      nvmet: bound the admin queue size of a Connect

Stephane Thiell (1):
      nvme-rdma: don't free I/O queues before cancelling requests

Yao Sang (1):
      nvmet-auth: lock DH-HMAC-CHAP key clearing

 Documentation/ABI/stable/sysfs-nvme          |  56 ++++++
 Documentation/admin-guide/nvme-multipath.rst |  50 ++++-
 drivers/nvme/host/core.c                     |  62 +++++-
 drivers/nvme/host/fabrics.c                  |  15 +-
 drivers/nvme/host/hwmon.c                    |  37 ++++
 drivers/nvme/host/ioctl.c                    |   8 +-
 drivers/nvme/host/nvme.h                     |  48 +++++
 drivers/nvme/host/pci.c                      |   4 +-
 drivers/nvme/host/rdma.c                     |  16 +-
 drivers/nvme/host/sysfs.c                    |  90 +++++++++
 drivers/nvme/host/tcp.c                      | 270 ++++++++++++++++++++++++---
 drivers/nvme/target/auth.c                   |  43 ++---
 drivers/nvme/target/core.c                   |   2 +-
 drivers/nvme/target/fabrics-cmd-auth.c       |  32 +---
 drivers/nvme/target/fabrics-cmd.c            |   9 +
 drivers/nvme/target/fc.c                     |  35 ++--
 drivers/nvme/target/io-cmd-bdev.c            |   4 +
 drivers/nvme/target/passthru.c               |  10 +-
 drivers/nvme/target/pci-epf.c                |  19 +-
 drivers/nvme/target/tcp.c                    |  19 +-
 drivers/nvme/target/zns.c                    |   5 +-
 include/linux/nvme.h                         |   6 +
 22 files changed, 696 insertions(+), 144 deletions(-)


