Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F58606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 02:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ls0q6Cva;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dV7fbZDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KqRMLmCmRGILB7ItLxfbUhw5vXDBqVX3VDX4gcHaGVI=; b=Ls0q6CvazAerPWdv/01CWkle6d
	xpBKJXh3kMlDfPKZlewdRj5waRDAmvtiUtYBH1O+YRZqe06trWdH9GeFpMqhXqP2ABNl3o52R8tar
	Ya8qpBsVlnJNoGNUmMEgb5mMaUMUGqldW7toaeQAVOt4V84UTkCO5Uec963C6aC/58gIGe5a/NRCO
	boKDwYh9AGIKL+WmV5c6D2WqlYARUJqDLQvwFYFIbdxsgQrEbPXkqzuuoVISSUhRWJiLVCeCTvc9+
	XEIVQTmpTh+CviuSTesFphDhmJKzovdD7ZzkeaStxA6gFAPFNRJwt+YSIE/aV84Vyh5Bcf699fhfb
	AmGMc+LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6rk-00000005cvp-2RtI;
	Sun, 20 Dec 2026 02:41:40 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6rh-00000005cuY-0rnU
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 02:41:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797734496; x=1829270496;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PJFyh1peuQouhWcsq+vMz6vm/U9RqyhjUNjrTSr9WlM=;
  b=dV7fbZDN+HeWTw+eMR5ggBBgroXLDEG/vsgyLcAUc85Dj45qoCbGqLGd
   O+iDeTXassr+vC+U0CLIhk8CF6Eww8kd8kMU9OQ2cplB6NzCHnzQdQ1It
   1XwAwMHMxHFEGBt34oT3IDTfhanfhF0HarAeouoFxKQynD5FyZn/g9wlV
   9u+4QzVhB88yYzpscozg4EHEUOR/viqlLMAwT0uudR8iMtcaQFp16Tyvg
   HxYEp5BfaH42BBg1NtpRtqhRvMBpDoUQI75rdZJlLyxIJGphCyb91O+1r
   nrWZXxDx1I1gphdDLv/j8p5VAaNVpudCCRekSqK24MsfbDZjYQyBYnCRA
   Q==;
X-CSE-ConnectionGUID: xFig+S5kTdWLnu2XdL7tWw==
X-CSE-MsgGUID: bXl7JuyURj+K1GxX8svuxA==
X-IronPort-AV: E=Sophos;i="6.29,116,1794844800"; 
   d="scan'208";a="162805859"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 20 Dec 2026 10:41:35 +0800
X-CSE-ConnectionGUID: F+exF6JGSQifrV3GvYniNA==
X-CSE-MsgGUID: Ls2agEBUQ+CCYuaZ1OeV1Q==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 19 Dec 2026 18:41:35 -0800
X-CSE-ConnectionGUID: DHhGWzQmQTK/QUXyPGFuDQ==
X-CSE-MsgGUID: ddrscKnIQLmRZivfh21bHQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 19 Dec 2026 18:41:34 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v5 0/3] nvmet-rdma: handle commands of established queue outside the CM handler
Date: Sun, 20 Dec 2026 11:41:30 +0900
Message-ID: <20261220024133.2776223-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_184137_318957_35B1CE71 
X-CRM114-Status: GOOD (  19.01  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

I revisited the first approach [1] and prepared this series. While
preparing v2 and v3, I examined the patches with Sashiko and found that
there are two other related problems:

  1) nvmet_rdma_queue_connect_fail() queues the release work without
     nvmet_rdma_queue_mutex, which races with device removal, and can
     queue it twice, which causes use-after-free
  2) SRQ receive buffer leak

This series fixes the deadlock and addresses the problems above. The
first two patches fix the problems respectively. The third patch fixes
the deadlock.

I tested this series with blktests nvme/004 on the rxe driver and
confirmed that the WARN is no longer observed. I also confirmed that the
deadlock is no longer recreated with the delay injection reproducer.

Reviews and comments will be appreciated as always.

[1] https://lore.kernel.org/linux-nvme/20260922124447.588057-1-shinichiro.kawasaki@opensource.wdc.com/
[2] https://lore.kernel.org/linux-rdma/20261108120154.148824-1-shinichiro.kawasaki@wdc.com/
[3] https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

Changes from v4:
* Patch 2: applied Reviewed-by tag
* Patch 3: without command waiting, move from CONNECTING to LIVE state directly
* Link to v4: https://lore.kernel.org/linux-nvme/20261216022639.1927754-1-shinichiro.kawasaki@wdc.com/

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

 drivers/nvme/target/rdma.c | 100 +++++++++++++++++++++++++++----------
 1 file changed, 73 insertions(+), 27 deletions(-)

-- 
2.56.0


