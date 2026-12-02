Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B389606A333
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 21:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNi4IfWk;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VWr6J7LZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/hzoj4LEBufoKIk0fu91GgIC2AGw4trs+6qcuFbjmK4=; b=oNi4IfWk+s827UPQfaQ9o8USTs
	BIWkpO91DhPDkrW9toBZolY8rRko7c57prvFA0RQ+Z+ecu+tbMkPzABMvYNHamK+EOynWMS0nf9uD
	Bu8WSEtL082Eim7g1DT4p9A1Ehv04TkBqTyYVeSGQ8kpiTvhtVqSKKFJmVVqtUasL69rUrGgqSX3Z
	H2L07YJmpjhMPVhFDz8AujzYS6K7FvWLLxx/pq6ZLbxdPHHnL+y83uS3jsJn6xkOw33xHMSGuoBlU
	BQckQs6TbugtBn+5Dg4jhh/OB+rADs3VGDVC4Pmxq68YZAK6vHty2MvXYv9/fG437At5DboKsLVlu
	mQNJIxbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjJ-0000000CoGo-1EeK;
	Wed, 02 Dec 2026 21:19:09 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjG-0000000CoFr-1EAx
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 21:19:07 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LG3YS3243301
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 13:19:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=/hzoj4LEB
	ufoKIk0fu91GgIC2AGw4trs+6qcuFbjmK4=; b=VWr6J7LZpX0RBy6L1Yiw0VWwC
	eJqkQrd0tRUsiui3oIjgKrohR2tvjCrUQIX4kiklx91NZi10w1t2o5t9MJkDMS7Y
	K7E0FoSdF0UbPGC9RfEXTsfJOC7mGfdWSfeB13Zgy1M7AZZzmUXu0X3ASg0U/OEj
	mz61wgfyuniYQtwdT2JR3FH4TKqo9rJGgGre9fWIsAzeCJIXlagA2NgT69EW5ZAw
	vi9n7PlF4Ez6Ol03ZcV/pcWhd+xvHkIE3V1F8je3CK4oDSY78gk2WJJlJ318jc9K
	i758Xzx4FyrZAhPEyGty7PooxkRTmeZIcts/fD0Qa66bFMNVa8MgNDCEzQ2Jw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja3802hyt-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 13:19:05 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:03 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id E9F7D2FEC66F9; Wed,  2 Dec 2026 13:16:14 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 0/3] genirq, PCI/MSI: mask without flushing
Date: Wed, 2 Dec 2026 13:16:08 -0800
Message-ID: <20261202211611.1523977-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: tJzOlPPN2L9ZaD95Wr5J_AFG2mGSG4yG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX3w8cVHx1JCL6
 sgKKsp+06EIhpgNMLjQu14fcLh2i3SyKaRCnb092xrjD7E4qbruUdH9HGY78I7JsCOnUj8ln2fB
 AjkIhwA4RQ2703EuyW1K0nDMG3Cpm4L+e7uis7OGV0dI2twULxeiPPPbu9V1uasosMaA1PiWKP/
 dksriw7VuZ+1/Ngezyksald++xWjkMpuHoxWg5uRxinqvzCAuqileGjddLfwKb5mrAkA5t2rJpo
 G+9gwcscNdNbbYlEBOUt7qk+hotqSly5iYpIi4vzaWXbrrQYHVRqOtblc6QK0dNOXrXKAsaBNVI
 Po+Pt2P+9RYmOG8IkSJ7GUn+69UfCaY2/+f49yGfddOrRaQ8KDnI88ERpdDb9QHTCzJ8E2Nranx
 nTqXExt+sdPqsHg1fWIAWlTJtUulbeF6PhyQoqJFWm9DcuI5fVRmXbDGrPMbcdttkczyX14GpKH
 XqHc4bnY/+de4q4d8bg==
X-Proofpoint-GUID: tJzOlPPN2L9ZaD95Wr5J_AFG2mGSG4yG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX3rJfESwqac8C
 Ty5c+qvNQNHU4B+tgDonVLTP89zGw3mRr1ANxmGWatTGBLNx+wulnvpEDL8dBNUVvkmV5aLF87M
 ocnZWxKXmBi4RteAG91YyKPUy3P1oVA=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b108b49 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=TAX1gFrxjG5BdyIcG9sA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131906_454135_FCE4783E 
X-CRM114-Status: UNSURE (   9.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

This adds a new irq api, disable_irq_noflush(), backed by an optional
irq_chip irq_mask_noflush() callback, and implemented for PCI MSI-X. It
writes the mask without reading back, and is for callers where an extra
interrupt after returning is harmless compared to the added latency of
flushing the masking write to the device.

There are no users in this series; the hybrid irq/polling work from nvme
is expected to use it when switching between MSI-X interrupts and
polling, so these are posted separately as prep patches that are
hopefully generally useful.

Previous version:

  https://lore.kernel.org/lkml/20261106173448.34794-1-kbusch@meta.com/

Changes since v3:

 - Split the MSI-X flush into pci_msix_write_vector_ctrl_and_flush()
   so pci_msix_mask() and pci_msix_mask_noflush() differ only in the
   write helper they use (Thomas)

Keith Busch (3):
  genirq: Add disable_irq_noflush()
  PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
  PCI/MSI: Implement irq_mask_noflush() for MSI-X

 drivers/irqchip/irq-msi-lib.c |  1 +
 drivers/pci/msi/irqdomain.c   |  6 ++++++
 drivers/pci/msi/msi.h         | 21 ++++++++++++++++-----
 include/linux/interrupt.h     |  1 +
 include/linux/irq.h           |  3 +++
 kernel/irq/chip.c             | 31 +++++++++++++++++++++++++++++++
 kernel/irq/internals.h        |  1 +
 kernel/irq/manage.c           | 21 +++++++++++++++++++++
 8 files changed, 80 insertions(+), 5 deletions(-)

--=20
2.52.1


