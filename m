Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FDB606A68B
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UYnVykqd;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=H85+tb1p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Zy5Sc2QJKRThwi7kC+PMwxUhdwxaGJdB6hrgezC8wLI=; b=UYnVykqd9+kp8tlxgI5Db5/6p1
	7Zqwf3RJzrGkHoq0fu39+nKVcgeqMjB1C+AlzrYimik1aZf2WAZbrQcQw2duqWb9+A+rUPYOg4AWV
	IM3YzWKYAwkxYzUqe3dnMGJ0pee0EolbctFlq0drxfsJD0EoD6NzvaNygN0dKZvCc7pMWl57LEili
	5RI7XI84R2a3LPWn8xXDbKbdpDP92Jv68EnracHQ1rhVhRYRWLoSRRU/6iRpaCg3fZxQN1BBZif+A
	vYHGCB6/Cd5U2hcd+2Tz2ysglFYHBQ0apGAzONPvDvS1xtryKCEDnZCPzSc93cQsVWGF/i6bzQllS
	FaxMr+vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP2-00000002YRW-0nLl;
	Mon, 28 Dec 2026 16:16:52 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDOx-00000002YQ0-45ys
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:16:50 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 525BC2825CE;
	Mon, 28 Dec 2026 17:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474601; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Zy5Sc2QJKRThwi7kC+PMwxUhdwxaGJdB6hrgezC8wLI=;
	b=H85+tb1pxvAHcFX/JCOdFY24Q+7lgKUwZS9xfeaxZzNbfEX/BXMqwhQCFWSx8iMvfNnEIw
	tzEwCHo0CeDkVmE7e1tw0OuVVSsYkJTHzmywTcp5bXY1TF8UFlAhm6/ToKWd6MhFsdoTqa
	mpLvzMGOsS7qxDb8RacklJmLdTl5jcHP7aeWay6Fm/zuj8IYXgQU4dBROzqqbrK7ivMMWv
	Ztyf6185vaVBdSYCslfCL/65FWDpUVQX6O6VXRoOWA0HqIXBgzI6IyU96c33cWmXav5A+Z
	IMStCSS8JZecpsZaFuXcv7IE6Xyh2bYY/WeACoWBtEhuJK8rr7/V46R3ukJQGQ==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 0/4] nvme-pci: align small PRP lists on four more controllers
Date: Mon, 28 Dec 2026 17:16:28 +0100
Message-ID: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_081648_226349_072D7FAF 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keith,

Following up on the 7.4 regression reports, here are four PCI
IDs for which users saw the IOMMU faults stop with dmapool_align_512.
Each patch adds one entry and leaves the default alignment alone.

The clearest trace is from the Intel 670p. All 60 logged faults
came from reads with a full PRP list at offset 0xf00. With the
quirk enabled, that offset disappeared and the faults stopped.
The ADATA test also reproduced the problem with a 128 KiB read
when the buffer started 512 bytes into a page.

Dmitry Bakhmatov already posted the UMIS 1cc4:6c14 fix. The
SN8100 and FURY Renegade G5 still need a comparison that shows
the quirk helps, so I've left them out.

The hardware results come from the linked reports. The NVMe PCI
driver was built for x86-64 with W=1 after each patch, and the
compiled PCI ID table was checked against the original.

Thanks,
Peter

Link: https://lore.kernel.org/linux-nvme/azKHUPuxkPwG0A8J@kbusch-mbp/
Link: https://lore.kernel.org/linux-nvme/CAB6ZMDzz8V1Jw0v9z8eVYz=cScD+GyXrX07ggjerMOtDGuv65g@mail.gmail.com/

Peter Jung (4):
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0


