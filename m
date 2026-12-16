Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A96606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 02:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=inhw3eZY;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=WRxnlRzm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ja4aDoM3CwW9eXF6g86inosnci0ILGQ1ZKWHUaQn7Wk=; b=inhw3eZYV5n0i3gj61jS/+p07L
	OH7b1bsxC/oYIow/vAa/W5Ee37Zz89+bcRDeEsJLbI89Ya6O6Oo5lhVTKF7d+AbtV1fJFv9qzW6oQ
	nkA5dxNblVSI70NqBkJX7JznV8w486PmfaxZWuynFUBb5vWwMulJh+dKRWCKfwFJ6MvFVEhK+2PWK
	0PVP4uXAUQF7FaenQcFGiP3bq5Xe2TDxFyApLz0dbfYKZhAz1ydPv/um4obxHc0F/CNXwHW29+oNS
	Bdt0AgVhag80tXDDPxZJ17ge+7/dU03a6nFwRx7UihdFmEbPsY1fgSHWh6Y/pV7O4PmyZHV+8iNtn
	/yjvxJ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdej8-0000000C69P-1vi3;
	Wed, 16 Dec 2026 02:26:46 +0000
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdej4-0000000C689-3dpH
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 02:26:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797388002; x=1828924002;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=idb0ts2MUVrhTAgJyvgXICrtrKGbjCI2KLiGdckTQzE=;
  b=WRxnlRzmwjqK3jeLizHHBR0LQ21cQeZ/KwdJYS5AnAJkdjO+IFy/ACGi
   EAe+VqiNWFov+KWcWfswVu/RNeH/CoXcsR9mXoKpG9/ecfHm23TQkNxmP
   SeJkqvtO0QXiwGrtW3tFPiS4JYHyluDIe8E7471flGWiAvg+ChfujSqFM
   Us7nsR00uZzdWl03uGKvmYuJf400Ux2GqAl9MA0J9lP4Z9uy4xMDMzUjx
   uSXT3tMyEJzLmdt6o8Q2WbPpDqDeD0ljXnuV3Rx+v20zH/EFSXVpXOAxo
   DW8XrHkJJoxzAzo70cl2cLAentM7a254wAVknMmnx+bEF8q0RSaNE6cAo
   A==;
X-CSE-ConnectionGUID: hig2+ocyS56SPqkeXfnhPQ==
X-CSE-MsgGUID: 6oqBCfzFSf690laf0j2S5w==
X-IronPort-AV: E=Sophos;i="6.29,104,1794844800"; 
   d="scan'208";a="163426852"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 16 Dec 2026 10:26:41 +0800
X-CSE-ConnectionGUID: 2NEr9QXeT622hZxffxq+ZQ==
X-CSE-MsgGUID: yZyINrV6SPmyJvTOIq4c9Q==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:26:41 -0800
X-CSE-ConnectionGUID: 5nGy7iJ8SLqiiPgzfTQzZw==
X-CSE-MsgGUID: obECjGPqRGmCFXeEWJSJpQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 15 Dec 2026 18:26:40 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v4 0/3] nvmet-rdma: handle commands of established queue outside the CM handler
Date: Wed, 16 Dec 2026 11:26:36 +0900
Message-ID: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182642_926689_267884C2 
X-CRM114-Status: GOOD (  19.75  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the commit 2a8513091d2f ("nvme-rdma: parallelize I/O queue
allocation and startup"), a lockdep WARN between nvmet_config_sem and
id_priv->handler_mutex is observed with the rdma transport. As a fix, I
proposed a patch to handle the commands of established queues outside
the CM handler [1]. During its review, the WARN was considered a false
positive, and it was suggested to suppress it.

I then posted a patch to suppress the WARN in the RDMA CM [2]. However,
Sashiko pointed out in the review that the WARN is not a false positive
but reflects a real deadlock [3]. I confirmed this by recreating the
deadlock with delays injected into the siw, nvme-rdma and nvmet-rdma
drivers. So the deadlock needs a real fix.

I revisited the first approach [1] and prepared this v4 series. While
preparing v2 and v3, I examined the patches with Sashiko and found that
there are two other related problems:

  1) nvmet_rdma_queue_connect_fail() queues the release work without
     nvmet_rdma_queue_mutex, which races with device removal, and can
     queue it twice, which causes use-after-free
  2) SRQ receive buffer leak

This series fixes the deadlock and addresses the problems above. The first
two patches fix the problems respectively. The third patch fixes the
deadlock.

I tested this series with blktests nvme/004 on the rxe driver and
confirmed that the WARN is no longer observed. I also confirmed that the
deadlock is no longer recreated with the delay injection reproducer.

Reviews and comments will be appreciated as always.

[1] https://lore.kernel.org/linux-nvme/20260922124447.588057-1-shinichiro.kawasaki@opensource.wdc.com/
[2] https://lore.kernel.org/linux-rdma/20261108120154.148824-1-shinichiro.kawasaki@wdc.com/
[3] https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

Changes from v3:
* Patch 1: added the Reviewed-by tag
* Patch 2: moved nvmet_rdma_drop_rsp() calls out of spinlock critical sections
* Dropped the patch 'track the ESTABLISHED event with a separate flag', and
  introduced the new state 'NVMET_RDMA_Q_ESTABLISHED' to the last patch
* Link to v3: https://lore.kernel.org/linux-nvme/20261213105846.1389508-1-shinichiro.kawasaki@wdc.com/

Changes from v2:
* Added the new 1st patch to address the race pointed out by Sashiko
* Dropped the patch 'drop waiting commands on connect failure' which was
  replaced by the 1st patch
* Dropped the patch 'execute waiting commands in two batches': it needs
  rework and the problem it addresses is beyond the scope of the series
* Link to v2: https://lore.kernel.org/linux-nvme/20261212121201.1189846-1-shinichiro.kawasaki@wdc.com/

Changes from v1:
* Added patch 1 to fix the SRQ receive buffer leak
* Added patches 2 and 3 as preparation (established flag, drop waiting
  commands on connect failure)
* Patch 4: reworked from v1 to adjust to the preparation patches, and
  added the check for a duplicate ESTABLISHED event
* Added patch 5 to keep command ordering after the Connect command
* Link to v1: [1]

Shin'ichiro Kawasaki (3):
  nvmet-rdma: queue the release work under the mutex on connect failure
  nvmet-rdma: repost SRQ receive buffers of dropped commands
  nvmet-rdma: handle commands of established queue outside the CM
    handler

 drivers/nvme/target/rdma.c | 95 +++++++++++++++++++++++++++-----------
 1 file changed, 68 insertions(+), 27 deletions(-)

-- 
2.56.0


