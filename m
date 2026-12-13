Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C369606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 10:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2gjaEOg;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=N/XwNzI1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MsZuH3I7CgnkAGDRA64EEwRiM42BCB6u94gXdbyUFzw=; b=w2gjaEOg138pUhEJkeDyc9Pc57
	nVN1IBNel5bbejoTJQuQ651JP5L/fntiZY8nqEmueGQ5dtE27RbSIJhrJLziRXm6H23oiSVOqJURT
	ws0/XQTvuJ9GNMNSnUGE4uvxBSj0vBSlmhZTtKEcbnP3yBiJmavGnQoyCi9sNxOEamIMZcIcXeT5X
	jwdly0JhMa/cexcOOt1ADUQNZzAJta+p05Lg4TcAZXgXEDPsWALP8ed5aNDTQCur4i6GCjSWDMyyq
	TwxhmhVvsXNs5FNVqS5hSh1AcMQVdAkG+XJHIVx1fP4I8M5X6xb3aH/doTW+p18DmD2/BoQeW+7HJ
	la4D5WmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI4-00000004e8x-4ACZ;
	Sun, 13 Dec 2026 10:58:52 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI2-00000004e7g-1joI
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 10:58:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797159530; x=1828695530;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HmBgAeUlna4+ga16hXo64cVZi58lNQLZtR+EIgn49tU=;
  b=N/XwNzI104s0tfmnvCORMD7y/RZdiIxicZw7TZGdIHTI2+g+G9Gg4gSY
   CTapUQAAouhI0x27+Mc9eST+oN6Pg0qw+VhYjX08gmkaXcxVGDSmGDuOv
   iSeZryUYTRAAWeQYrOf6/H0DQxAmRmW8W3h8pB52+Almd9sXHrwrDbS/C
   KaX1hy+IHl5oYoY7mtEwmTpQNGh7ReG0yUoSNkux+Ar60ZpL5hRyZWfWn
   dU/d9YoNmJS63R8x4WJ2W5uUdfyk74phJrp0icfrVqVIEn7BEo64V0swu
   Ce1uveLzohnPYkbtJN3kqHGBp19qew90sbSIn5IEYnebVTwvd4f/HtPYF
   g==;
X-CSE-ConnectionGUID: mdBk7M7FTguwp+DM9l9s1A==
X-CSE-MsgGUID: 16AWZo/zQVGOhQ8eRBvioQ==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="162214929"
Received: from h199-255-45-14.hgst.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 13 Dec 2026 18:58:48 +0800
X-CSE-ConnectionGUID: xAyGI/6rS+aDipRc4qabTg==
X-CSE-MsgGUID: ryROwHvzQf68DnzO1LIYEA==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 02:58:48 -0800
X-CSE-ConnectionGUID: SbLA3KXjQVumqADkoW8GCA==
X-CSE-MsgGUID: 4rudNfk8RyGEgs/KfJKMlQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 13 Dec 2026 02:58:48 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v3 0/4] nvmet-rdma: handle commands of established queue outside the CM handler
Date: Sun, 13 Dec 2026 19:58:42 +0900
Message-ID: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_025850_468627_B2AD0C64 
X-CRM114-Status: GOOD (  19.52  )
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

I revisited the first approach [1] and prepared this v3 series. While
preparing v2 and v3, I examined the patches with Sashiko and found the
following points:

 A) Deferring the command handling to a work item also defers the
    queue state change from CONNECTING to LIVE. Then the LIVE state
    no longer tells whether the ESTABLISHED event has arrived. So a
    separate flag is needed.

 B) There are two other related problems:
     B-1) nvmet_rdma_queue_connect_fail() queues the release work
          without nvmet_rdma_queue_mutex, which races with device
          removal, and can queue it twice, which causes use-after-free
     B-2) SRQ receive buffer leak

This series fixes the deadlock and addresses the points above. The first
two patches fix the problems B-1 and B-2, respectively. The third patch
addresses A) and prepares for the deadlock fix. The fourth patch fixes
the WARN and the deadlock.

I tested this series with blktests nvme/004 on the rxe driver and
confirmed that the WARN is no longer observed. I also confirmed that the
deadlock is no longer recreated with the delay injection reproducer.

Reviews and comments will be appreciated as always.

[1] https://lore.kernel.org/linux-nvme/20260922124447.588057-1-shinichiro.kawasaki@opensource.wdc.com/
[2] https://lore.kernel.org/linux-rdma/20261108120154.148824-1-shinichiro.kawasaki@wdc.com/
[3] https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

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

Shin'ichiro Kawasaki (4):
  nvmet-rdma: queue the release work under the mutex on connect failure
  nvmet-rdma: repost SRQ receive buffers of dropped commands
  nvmet-rdma: track the ESTABLISHED event with a separate flag
  nvmet-rdma: handle commands of established queue outside the CM
    handler

 drivers/nvme/target/rdma.c | 74 +++++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 17 deletions(-)

-- 
2.56.0


