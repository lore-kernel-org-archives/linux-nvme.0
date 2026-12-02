Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB88F606A32F
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 21:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ql55Xx/k;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kf1MD5ol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=laVoi3moDBLsM5mU7M4YI5ZmyphGdb967RGJtDGF+tE=; b=Ql55Xx/kCNudcILFuh3RpnQVeY
	fZjDo3hlFow7hYIUe+erobTgA1ESQQ7yUynsnEFiM0XpPKgPKH/N8ymV+uiHBdQc8sUdyoP/+BCbb
	WSMn2kFcene3iV5MBztjsonA7A6SZWXv9ocULKTc8BsM2KAmOFVBCzYeCVv+YYzY5CCkT6afgy4lG
	T+aUPsT3W4A/Jg+FrHkOELPa0eTg21Jgr7joG+yKrmB2UoeEmItH5itrgGfIMvWrKNSj339R7IRpx
	StVuGksPRhY4QuMpNhd/Or3AH2tBAk9UafnztsJgxGLAD9p3Q6zsiJic97c//JFnfh1EHN6fHPgfz
	ltgOBR/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjL-0000000CoHs-1rwB;
	Wed, 02 Dec 2026 21:19:11 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjI-0000000CoGZ-2FD7
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 21:19:09 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFRpo2601394
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 13:19:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=laVoi3moDBLsM5mU7M4YI5ZmyphGdb967RGJt
	DGF+tE=; b=kf1MD5ol+HdkH8zYkG+dNfST6pvxzfiUfhiOp90tN+TiErHFWzyT4
	s/LsHdzKshaKdicd0+rUwkmcxMDzE74N0xWZxvyvc+roCzWH97LluJ8I5CUT6fmY
	TFNRNIDkpThf3pDa7UW/Jo2/akiYOEgiVPN9+nsyGAP1l2BCDfXg/854wqwFzQrQ
	2pfyu9Nhdo4ko2O9EQR+wV8h4SL8aweyv2TiRwQpp0JsbFrRzK7TTXPY6tZvympm
	NY9rKRJeh1MC2DFSBJ7f6Y+KI5WghEI5mrbputmtsrNZ4Hffo0VBSfUq+fR724Qt
	RGhFImrWAESKWFuvRWFbm+/sQtnFmZpRg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52g0qst-10
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 13:19:08 -0800 (PST)
Received: from twshared24494.03.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:03 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 035942FEC66FE; Wed,  2 Dec 2026 13:16:14 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 2/3] PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
Date: Wed, 2 Dec 2026 13:16:10 -0800
Message-ID: <20261202211611.1523977-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261202211611.1523977-1-kbusch@meta.com>
References: <20261202211611.1523977-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-GUID: 18jMgY0RQvu6CpGsTowkIGRsSdPxFJg-
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b108b4c cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=ciTdvHU_ZhPc3bwExRwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX6WR6TYN3n60g
 ZMkEalqSkogElMJObgOiPNcgoalM04U0FQYfs4iaMlBDzvLHU8k+M+tVHf+tn6wiqNf5uizgV81
 ncbcxrNtP6RI6QVKeIvESrGfnXDZswA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX5dzVVUHbyLkk
 XiaaTxEsfuqMxG+BGvkx8y7SAH70S2BdZnb3wUo8HBdgjwLT2aoU3GjhO+dRaAGH96yr4A+Zkd1
 6tgrXPaTlXeno6b3vDIO26oiJi5lfrb1aIPiT4bw/s4npWRcNaZscG5adKnksXKnOs082bL+QHp
 5KmfTtRf2O/4O+sE4UbTw4GYaJGeZy3menneXReTwhK3I37mTKoyg5VUKlKyJe0awyBrrb7lvL7
 HcmM4o9Vm4hvlX5bVYzCvg85YN5Z+5ZnPLPPj43EyY19S5FURluovg6m+NFRyk7lp6s+P9FqZys
 QLjJcjV2pIWCh9v5ZsySw2S1avQIxZnF6Q8fAE8/Kinob0Y4f1PUFnA90MmcR6BwC2jucwBBFLe
 Quu6H7jMii3Qn/liuIsrXWx3pZ7JpDUbLwAzX18HajsnfGxb5ONTgh8VkGx+qnJIPRMr68ndTpz
 E9CxQb2ADTpiRKzdB7w==
X-Proofpoint-ORIG-GUID: 18jMgY0RQvu6CpGsTowkIGRsSdPxFJg-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131908_583068_BD563155 
X-CRM114-Status: GOOD (  10.82  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

pci_msix_mask() open codes an offline check and a flushing read around
pci_msix_write_vector_ctrl(). Move both into a helper so the mask path
reads as a single flushed write. No functional change.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/pci/msi/msi.h | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf897264e..9fbb96906a6ba 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -44,18 +44,22 @@ static inline void pci_msix_write_vector_ctrl(struct =
msi_desc *desc, u32 ctrl)
 		writel(ctrl, desc_addr + PCI_MSIX_ENTRY_VECTOR_CTRL);
 }
=20
-static inline void pci_msix_mask(struct msi_desc *desc)
+static inline void pci_msix_write_vector_ctrl_and_flush(struct msi_desc =
*desc,
+							 u32 ctrl)
 {
-	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
-
 	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
 		return;
=20
-	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
-	/* Flush write to device */
+	pci_msix_write_vector_ctrl(desc, ctrl);
 	readl(desc->pci.mask_base);
 }
=20
+static inline void pci_msix_mask(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
--=20
2.52.1


