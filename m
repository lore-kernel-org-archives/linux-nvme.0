Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1860606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vEL5L+E;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=C3yfb/2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=haw7AFAuK9QipxiXluYJoYHJ7VHybnIleI3ojPmOw8g=; b=4vEL5L+EmtuZLwUbstxCs2Tx7I
	54iWIaNdkaGA0Uj4oWG9tWZK4yPcHg94cjNAIAUWBaUuaw7lAgfUPPtKqkWUH8yoIGPTS4h13t300
	kmPnzr3R9aq1eQVRvlAwJfzgnui1abCopxy/hN9yvfjdmHBxl6MrUa5E+tYceIo/VZ9d1/b/6IuHH
	ek99ySHzWw32r8LXVqHsqC8cy1qvuAf+8OGLO4ETBiimPC1Wkh6xxMSZVzpDXcTD39iYSSKn7tnNP
	BTXfv8w7qJYYKHyJTconBp888sz9z2Klg1Ft1F+VLaTfGIzenqmH+Xc7spJ3ZR2Y577qrjmSVZj/V
	k3zuMhLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQo-00000007fFf-0dwc;
	Tue, 01 Dec 2026 11:53:58 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQk-00000007fDV-351x
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:53:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796126030; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=haw7AFAuK9QipxiXluYJoYHJ7VHybnIleI3ojPmOw8g=;
	b=C3yfb/2Ep1Qy021yYV9U26fg+FHpLG8KczP+2P/zc6Kxk4ZNhlWjQYY5O2+cdPPF7OMoCX2+RLSbZXZmzBd3RtsMqwX+7os65pr0SBfU1cyjuc6beqKqfmU15l3PRB5IlWO4VUXM/c9rGILcVYEoHMSSxMvR53Om0qbFveI+FG0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG-M2AB_1796126029;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG-M2AB_1796126029 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 19:53:50 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 0/4] nvme: small fixes from a drivers/nvme audit
Date: Tue,  1 Dec 2026 19:53:41 +0800
Message-ID: <20261201115345.2349875-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035355_352897_2A840482 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A static audit of drivers/nvme turned up a set of small, independent
bugs. This series collects four of them; each patch has its own
reproducer and regression run, described below the --- line.

  nvme: guard nvme_strlen() against all-space strings
    An all-space Identify field drives the length negative and reads
    before the buffer.

  nvme: trace the Set Features Save bit from the right position
    The trace parser reads reserved bit 27 instead of the SV bit 31.

  nvmet-fc: clear the DMA address of the fod that failed mapping
    The failing fod keeps DMA_MAPPING_ERROR and is later passed to
    dma_unmap_single().

  nvme-fcloop: initialize port structures before publishing them
    A concurrent port delete can flush an uninitialized work_struct
    and test an uninitialized list head.

Testing: QEMU/KVM guest, 7.3.0 kernel with KASAN, UBSAN and
CONFIG_DMA_API_DEBUG, nvmet-tcp and nvme-fcloop loopback. Each fix was
reproduced on the unpatched code, verified with the same recipe after
patching, and regression-tested with the test-only injections removed
(connect/IO/disconnect and normal add/delete paths, no warnings). The
test-only injections and the DMA_API_DEBUG kernel build live in the
test environment only, not in these patches.

Guixin Liu (4):
  nvme: guard nvme_strlen() against all-space strings
  nvme: trace the Set Features Save bit from the right position
  nvmet-fc: clear the DMA address of the fod that failed mapping
  nvme-fcloop: initialize port structures before publishing them

 drivers/nvme/host/nvme.h     |  2 +-
 drivers/nvme/host/trace.c    |  2 +-
 drivers/nvme/target/fc.c     |  1 +
 drivers/nvme/target/fcloop.c | 28 ++++++++++++++++++----------
 4 files changed, 21 insertions(+), 12 deletions(-)

-- 
2.43.7


