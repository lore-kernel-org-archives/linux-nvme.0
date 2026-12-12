Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB45606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0zi5GoJ;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jLV70gXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7RKC2QS97FFsvquLTUhtpI2bifR/fUxFLjUjN0TFloc=; b=k0zi5GoJtnSpVMDufaUBdfkrV7
	G8Qc1UW0+9NguDkEKgApb+t2HcW4bVUv1JuhyE0OET4P79TN1woDE0Du8KS+uaffVH2vtlGKG8Yc+
	PAnqTfOkNZR17cBWMj6btMQvKaAWrVCc12uMMc5YRLN9sQzJo/30GTVx+GnoB2lTNFM1Gg3LHhWGk
	4gyjwPzZpFxgx7AyfYk0VUCYTpQtzffPWCGnzO4qGkr1u2W6jrAzeOROpZBHLhEF+f0yxBVfbaqAc
	7Jsq2GtaVKnWnddXhyQh166VIzSfwwa5H4zPQZoDbgCchVqublCajgQtoDKh9d2A6e7N1kxnk3doj
	iO80hfXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLy8-000000030e0-2uoa;
	Sat, 12 Dec 2026 12:12:52 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxT-000000030Vs-49bJ
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077541; x=1828613541;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=NpuAab35j5BKRPmxaaeHbh+rACum/tQEI+5hzeagPoA=;
  b=jLV70gXcYedn0LlCvh7qduJbdGDbRefB49pHw8iGbJmzYqKg2/wotPKJ
   zozJohVcdQMjNbVM91pZBRH3gnRARh13YkQgkDMyuWMhF/b4f9JEmm9HM
   dC0hmbF37FAAhiSHR+oLvmlzBm9kcqr+ZC/c6wtfT1cfot8zxKbfgyP7G
   SUsLlbzkhW1DAUSfP7srSfxHVRblYZNbX1Rw19G3gpxuMHumiHVu9WT7g
   9eCPNWztUkhlXmOpkOGG3L7mFOrZovMV8lJ49YMX/hTnPka3cHGAJWMC9
   augdUJQz3grltTy0NxCL5Hm2oIMUNfgHV3+MxtfXfyWEA7+Y4ffyL0ueL
   g==;
X-CSE-ConnectionGUID: Xnzv57FrTsKCqRYx/ozN6w==
X-CSE-MsgGUID: hRDYClFMRdypIjxXntJGEw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142984"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:13 +0800
X-CSE-ConnectionGUID: MpWE3CQ2TYij3+qhXnAI0Q==
X-CSE-MsgGUID: yD4h/ESOTHy1bO5OW0EkzA==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:03 -0800
X-CSE-ConnectionGUID: 3we320/jT+eYVCPHJaKlGg==
X-CSE-MsgGUID: 8M7XDD2yTLCOXPpy4tUs3g==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:02 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 0/5] nvmet-rdma: handle commands of established queue outside the CM handler
Date: Sat, 12 Dec 2026 21:11:56 +0900
Message-ID: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041212_907935_A454E89C 
X-CRM114-Status: GOOD (  17.51  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

I revisited the first approach [1] and prepared this v2 series. During
this work, I examined the patches with Sashiko and found the following
points:

 A) Deferring the command handling to a work item also defers the
    queue state change from CONNECTING to LIVE. Then the LIVE state
    no longer tells whether the ESTABLISHED event has arrived. So a
    separate flag is needed. Also, the commands waiting on the list
    must be dropped on connect failure.

 B) There are two other related problems:
     B-1) SRQ receive buffer leak
     B-2) Commands sent right after the Connect command can be executed
          before the Connect command completes, and fail

This series fixes the deadlock and addresses the points above. The first
patch fixes the problem B-1. The next two patches address A) and prepare
for the deadlock fix. The fourth patch fixes the WARN and the deadlock.
The last patch fixes the problem B-2.

I tested this series with blktests nvme/004 on the rxe driver and
confirmed that the WARN is no longer observed. I also confirmed that the
deadlock is no longer recreated with the delay injection reproducer.

Reviews and comments will be appreciated as always.

[1] https://lore.kernel.org/linux-nvme/20260922124447.588057-1-shinichiro.kawasaki@opensource.wdc.com/
[2] https://lore.kernel.org/linux-rdma/20261108120154.148824-1-shinichiro.kawasaki@wdc.com/
[3] https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

Changes from v1:
* Added patch 1 to fix the SRQ receive buffer leak
* Added patches 2 and 3 as preparation (established flag, drop waiting
  commands on connect failure)
* Patch 4: reworked from v1 to adjust to the preparation patches, and
  added the check for a duplicate ESTABLISHED event
* Added patch 5 to keep command ordering after the Connect command

Shin'ichiro Kawasaki (5):
  nvmet-rdma: repost SRQ receive buffers of dropped commands
  nvmet-rdma: track the ESTABLISHED event with a separate flag
  nvmet-rdma: drop waiting commands on connect failure
  nvmet-rdma: handle commands of established queue outside the CM
    handler
  nvmet-rdma: execute waiting commands in two batches

 drivers/nvme/target/rdma.c | 137 +++++++++++++++++++++++++++++--------
 1 file changed, 109 insertions(+), 28 deletions(-)

-- 
2.56.0


