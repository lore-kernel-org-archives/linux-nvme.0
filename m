Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F92B606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 16:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LXS0rrhB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZWCrI4y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WVHP2VqVLszL8cd/joC0N1HvGSg6sgTkoTpNZz12CM4=; b=LXS0rrhBivV+2FKxmaMuXk6wXW
	hpAGupPJyxT6wA+0VpLmus/7q0MBq4YiLw6Ev8ePg1bbn1059DaVBU8RO5N1F6Z5v7XwHFtKoqiWZ
	GIbIofbo9burD/vmnnLMty5SHyZMQlWj8rOnp+hg/rZAc6KxCgPkZOZ/EEUEn3H2qLZYQ9hBR4STI
	WXaKbXR4FYV6xN+3hO8ql76Xc6JtTsX7BAbW5LSizh4a3l8PWwbUFnf56EeP2XEwqm3zsA9juWH1H
	PWSdjyav3Bvz73OVJeUk1xjr6bYSOscFVo/m5iem9itXd6n1hXZWwDiB1TCiL+hMCbw4eYUmNaZ2f
	kqYU8grw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeacZ-000000033Qw-19Fr;
	Fri, 18 Dec 2026 16:15:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeacX-000000033Qm-34bz
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 16:15:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D048E61FFE;
	Fri, 18 Dec 2026 16:15:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A03A1F000DB;
	Fri, 18 Dec 2026 16:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610548;
	bh=WVHP2VqVLszL8cd/joC0N1HvGSg6sgTkoTpNZz12CM4=;
	h=Date:From:To:Cc:Subject;
	b=hZWCrI4yrF20wcK8MN1Cn7PlwgxiNo2lFGxG8VYKdgx5SRaEPHhDyu1fsMPCwl9Vl
	 4Bhcrgot29+0yGnZAsWVSSAA5yWQGoHihF/vs3dhoe1qjVKxdmgKFNzHeMIP03yFj0
	 TGasX0101IGxaBFlge+qXJvJmCW9jPPhUpoW5GBdKFi2EqK9l0SIm7DmD9in2ADzYs
	 yVOiFJf0MaZSw2M96+c1mZQuA9NG/jj44jGgiPxdn0Jvb6gszKAIBd4i00Il0vEnHw
	 oOMe6GIkR9EnkW4s49fBI7ZIH6PR77Oy7aHwANx0/DYsCrYAYgB2Fg5FSyu46A84us
	 b3qVjW3ixh9cQ==
Date: Fri, 18 Dec 2026 09:15:47 -0700
From: Keith Busch <kbusch@kernel.org>
To: axboe@kernel.dk
Cc: hch@lst.de, linux-nvme@lists.infradead.org
Subject: [GIT PULL] nvme updates for Linux 7.5 (part 2)
Message-ID: <ayVcM_zmTtAZA6iN@kbusch-mbp>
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm taking some time off for the holidays starting next week so just
wanted to get the current batch sent out early. There will be at least
one more pull request during the merge window to pick up some staged
patches that need to wait on a rebase for dependencies in 7.4 upstream.

The following changes since commit 107866d58005cc114a17d67e10131c1ca3461479:

  Merge tag 'nvme-7.5-2026-12-10' of git://git.infradead.org/nvme into for-7.5/block (2026-12-10 09:22:27 -0700)

are available in the Git repository at:

  git://git.infradead.org/nvme.git tags/nvme-7.5-2026-12-18

for you to fetch changes up to aa83af9da4f65d3b75e0c7c1012d1423918c45ce:

  nvmet: add cgroup_id to charge namespace I/O to a cgroup (2026-12-17 09:01:50 -0800)

----------------------------------------------------------------
nvme updates for Linux 7.5

 - nvme-tcp: copy data when splicing fails, and stop sending after a
   truncated PDU
 - Target lifetime and use-after-free fixes in passthru, configfs,
   rdma and pci-epf
 - Target authentication hardening: reject a reflected challenge,
   require authentication before Property Get, reject TCP ports that
   require TLS without enabling it, and no inline data on rdma admin
   queues
 - Charge target namespace I/O to a configurable cgroup
 - Host fixes for an auth transaction data race, retry queue deletion
   during shutdown, the ZNS zone append limit and FDP feature decoding
 - Faster nvme-loop I/O queue teardown
 - Ignore StorageD3Enable on Dell XPS 13 7390
 - Misc fixes and cleanups

----------------------------------------------------------------
Andrew Stellman (6):
      nvmet: pci-epf: cap queue IDs to the allocated queues
      nvmet: check Flush data length before skipping write-through flush
      nvmet-auth: reject a reply whose C2 equals C1
      nvmet: require authentication before property get
      nvmet: reject TCP ports with TREQ required and no TLS
      nvmet-rdma: reject inline data on admin queues

Bin Luo (1):
      nvmet: fix passthru reference lifecycle and locking races

Chris Mason (3):
      nvme-tcp: copy data if splicing it fails
      nvme-tcp: don't splice the header of a PDU with data
      nvme-tcp: stop sending after a truncated PDU

Christoph Hellwig (1):
      nvme-pci: remove an outdated comment

Chung-Wei Lan (2):
      nvme: log ignored AWUPF once per controller
      nvmet-tcp: use an aligned buffer for the TLS record type

Diangang Li (1):
      nvme-pci: serialize retry queue deletion with shutdown_lock

Guixin Liu (1):
      nvme-auth: fix data race on ctrl->transaction

Jiahao Luo (1):
      nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()

Moncef Mechri (1):
      nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390

Peng Yu (1):
      nvmet: add cgroup_id to charge namespace I/O to a cgroup

Qiliang Yuan (1):
      nvme-loop: overlap the grace periods of the I/O queue teardown

Ruozhu Li (1):
      nvmet-rdma: avoid reading the command buffer after reposting it

Shao Mingyin (2):
      nvme: zns: reject an out-of-range zone append size limit
      nvme: decode the FDP Get Features result as a dword

Weidong Wang (1):
      nvmet: read the subsystem pointer before dropping nvmet_config_sem

jingtao.liang (1):
      nvmet-rdma: avoid use-after-free in discovery address lookup

 Documentation/ABI/stable/configfs-nvmet |  24 +++-
 drivers/nvme/host/auth.c                |   3 +-
 drivers/nvme/host/core.c                |  13 +-
 drivers/nvme/host/nvme.h                |   2 +-
 drivers/nvme/host/pci.c                 |  34 ++++--
 drivers/nvme/host/sysfs.c               |  11 +-
 drivers/nvme/host/tcp.c                 |  47 +++++++-
 drivers/nvme/host/zns.c                 |   4 +-
 drivers/nvme/target/configfs.c          |  49 +++++++-
 drivers/nvme/target/core.c              | 207 ++++++++++++++++++++++++++++++--
 drivers/nvme/target/fabrics-cmd-auth.c  |   4 +
 drivers/nvme/target/fabrics-cmd.c       |   4 +
 drivers/nvme/target/io-cmd-bdev.c       |   6 +-
 drivers/nvme/target/io-cmd-file.c       |  10 +-
 drivers/nvme/target/loop.c              |   5 +-
 drivers/nvme/target/nvmet.h             | 117 +++++++++++++++---
 drivers/nvme/target/passthru.c          |  68 +++++------
 drivers/nvme/target/pci-epf.c           |   1 +
 drivers/nvme/target/rdma.c              |  29 +++--
 drivers/nvme/target/tcp.c               |  41 ++++---
 drivers/nvme/target/zns.c               |   8 +-
 include/linux/nvme.h                    |   6 +-
 22 files changed, 554 insertions(+), 139 deletions(-)


