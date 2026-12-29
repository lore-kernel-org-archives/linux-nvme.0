Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCFC606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 09:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X3yKSx2G;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=LDc1ux6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Wq+E+vsidtHOwEjq9A/4QLXOvavmY/Ltfd/A1JaUi6A=; b=X3yKSx2GPjIUbFx87UAnpwO9yY
	5GLBlFSVTBOO85A5o2wZWnlCz6bWyASxOyFwDghZZrrV5i0BO/CsOBymXT1w7mW43aMBcXgNiOV1s
	uxHsDDDyNrtVA3g4W7pRZy4A4/SOj5WlmNM6APkcXVPq9osRYRNhqK97Ttq0AjnJ1RcKNcMKiRxE1
	d+/7kQ4w+HTvLRFGRT0fkKXgecPj+ssBD/kAvTP6VE3AavBzNaqP9dImhGBGcG3CcsinIFRoUhTN7
	/gf6e0mRIkq/52f4OouMDQApPFq1rcDXkxSsMTyf4KLNlsKJEP+eMYYkEqAo5vTxQWp0mkdBJ6t9G
	d5zT2eiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWN-00000003iyn-0lX1;
	Tue, 29 Dec 2026 09:29:31 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWK-00000003ixS-1388
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 09:29:29 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B97BD2815C0;
	Tue, 29 Dec 2026 10:29:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536565; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Wq+E+vsidtHOwEjq9A/4QLXOvavmY/Ltfd/A1JaUi6A=;
	b=LDc1ux6SOUAgGpBeJ/CDcRtDeSgu5ChwMIZSNSZdJDUCz/3ZOWHt7ZJ0rChyYZW3zTerMY
	kf512S3he5dFLP2wicq7jGHkI5zx927beXTAMl7o5Mfmm9aVegqbJz535TW6aZAURLMLeF
	6ntQJTyZJGfmK1bYM5gaTsyOPm6SVGWG9OvlymFiL1kJ3zmTwtXTXA+SuyrINAciOy/6Dj
	jmA3mBzcHxfBGSmVXD+C4iGUDvNvOjfFtRg8MO7FAe9V7lBtje5uFNE6x/jiB2rx2MiFay
	4lu2e6uV7Rx1rCS/DZOS1j28y9VG8PeMtFrEYWZJxDnL6aZWz3y3+Zb5Ceueng==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 0/3] nvme-pci: align small PRP lists on three more controllers
Date: Tue, 29 Dec 2026 10:29:11 +0100
Message-ID: <20261229092914.79885-1-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012928_462824_B9DBCF42 
X-CRM114-Status: GOOD (  10.28  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keith,

Thanks for picking up the first series. I now have results for the
SN8100 I mentioned in that thread. With the alignment quirk enabled
on the same kernel, my drive went from 13 IOMMU faults in five hours
to none in 16.5 hours. The request limit stayed at 1024 KiB.

Two other reports describe the same symptom on the ADATA LEGEND 960
and YMTC PC41Q. Both drives ran without further faults after enabling
the quirk. The LEGEND 960 evidence is weaker since the reporter saw
only one fault before testing the quirk.

Each patch adds one PCI ID. The series is based on nvme-7.5. The
PCI driver object was built for x86-64 with W=1 after each patch
and the compiled PCI ID table was checked against the original.

Thanks,
Peter

Link: https://lore.kernel.org/linux-nvme/20261228161632.188571-1-ptr1337@cachyos.org/

Peter Jung (3):
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
  nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q

 drivers/nvme/host/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.98.0


