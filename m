Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC5D606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 21:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VcRCl1gD;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f6ilteN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GubIFqk67Ik4Bk0a0IFZMyzOymRDvNsG7TgAjCCuUgE=; b=VcRCl1gDSV0Op/PgTmC6OXf0mM
	cUF4p38ni9RFg97ruOibSJ1o+bRj7bAExv5ksC8WU6kZsuPQzBIvxCOBbNmf/zT/nG36/eQiYJeAJ
	b0KiOWJY/p38JvJYLcV7SfHKKWe0m2cQoc6gTi2yjtqWDK6oR4Pq7m2PgbRVHcvLUOIniH5hdUrhi
	qGFjzbdl83Mj97dFDjOSIvwKL8Gc3SAZcMBt7bxJxn/sPYtP4A7Fz9UaUZ+65l5ijQfToItBRDzY9
	WesKIYRbB63tvVlGiurFy2ipwBlJWnPGFeD7X28Zkn9rkBcwrYvQ/Ya7eV9ckmi0bf0V5zL4MOODM
	4tIfPr+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjI-0000000CoGR-0ktS;
	Wed, 02 Dec 2026 21:19:08 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrjF-0000000CoFq-41yG
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 21:19:07 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFRph2601394
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 13:19:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=GubIFqk67Ik4Bk0a0IFZMyzOymRDvNsG7TgAj
	CCuUgE=; b=f6ilteN7JMrIaGvGLp6Dm+/XJk3fK5eqhnjGUhNJ1uhqk1Mpwqaus
	Acor4rdS01LV0ObVIeG1WOSnh0aGC5IaeJkfZJvGof0t5yYhRuszJJgYikFLQjC2
	OhQ0po9vGoLBAyMVAmTSGDFM58IaupRJlPxyNkWWwQUQGoD3YvK6ZYUKYB8SigOi
	CDA/KGgscGDly8q7pDLC/neOjG3mV6mYl/iV2Z53pg2TAv1k7YVdoyGf3UB7tn5Q
	KCQVhLXNCtHAQmZudKYGAiewMSP23UIDjZloUlvcZWm53xZUxf+fxSCWza0k6bGj
	o1skaaPawTK6+sOGuw0PZcnq2jpd6lH2w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52g0qst-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 13:19:05 -0800 (PST)
Received: from twshared121089.14.frc2.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 21:19:03 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 1272B2FEC6703; Wed,  2 Dec 2026 13:16:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <tglx@kernel.org>, <bhelgaas@google.com>
CC: <maz@kernel.org>, <lrizzo@google.com>, <hch@lst.de>,
        <changfengnan@bytedance.com>, <namjain@linux.microsoft.com>,
        <linux-kernel@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCHv4 3/3] PCI/MSI: Implement irq_mask_noflush() for MSI-X
Date: Wed, 2 Dec 2026 13:16:11 -0800
Message-ID: <20261202211611.1523977-4-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261202211611.1523977-1-kbusch@meta.com>
References: <20261202211611.1523977-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-GUID: hS_ivi-XI0-q2C4zxBE5qyOZQ-Mt0-8Q
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b108b49 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=jXiZFK6jqXgbQ3uZ6tcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX5K/pH3KZUFck
 m36S/jwkx/ExO+qTz5nVRT424w1LA8bxJt5sYbLqeOhMnN6NddNeuf4Px4NtlKAsnAulhbIJ0x/
 j6p/MayY3qi9Surn7ylxsGh9SZXebIk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXyMD6ZK/9f4SG
 zcOZK6GTYFRFCA1Jc+i6MTeTqZQVDpgHmBsZxrNY29JIj8j3L7sV3famqc5819IZMkWgMg/R1dV
 gNktUOB7iZtf6anN+hAk8Kiz/yD8ra6EUGRRpVOiUMkul6YqrAP4V1WZpUG+b1GzuS9LB3xB/l9
 iva9rI4yH6aw6m13ax0tHYpXu0o8SQMBI9GjajN0OAbktDtItshMOq+o4ag5EoSZb6OTITKVXom
 h1t2d1Zm6DVfFq0zjIcSdWLCDriw3+ohR8tK2u0wLj+KLP2lBlrIxvc/kXR4zZTFVIvSmFyGdm0
 10XVd6kqHxHyLjzrmMitJe66dC05DUtqaJTi0nT6a/CsmZU6TAlur6vad/J9JYmVuoUv3GLZ+wh
 eXGJWMxSPl4TNFZxWK5E8RgmgJcCfU7dHsKNLz0X/gfCo3ByXMg7KVOha193PWbKxeux8og0Kvs
 BR/micAMuuGaw4PhslQ==
X-Proofpoint-ORIG-GUID: hS_ivi-XI0-q2C4zxBE5qyOZQ-Mt0-8Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131906_071227_C22BAE14 
X-CRM114-Status: UNSURE (   9.72  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

Skip the read-back that flushes the MSI-X mask write. Parent domains
that mask on behalf of PCI/MSI keep using their own irq_mask().

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/irqchip/irq-msi-lib.c | 1 +
 drivers/pci/msi/irqdomain.c   | 6 ++++++
 drivers/pci/msi/msi.h         | 7 +++++++
 3 files changed, 14 insertions(+)

diff --git a/drivers/irqchip/irq-msi-lib.c b/drivers/irqchip/irq-msi-lib.=
c
index a1e12aa820e7d..852f79b9d4b0c 100644
--- a/drivers/irqchip/irq-msi-lib.c
+++ b/drivers/irqchip/irq-msi-lib.c
@@ -127,6 +127,7 @@ bool msi_lib_init_dev_msi_info(struct device *dev, st=
ruct irq_domain *domain,
 	 */
 	if (info->flags & MSI_FLAG_PCI_MSI_MASK_PARENT) {
 		chip->irq_mask		=3D irq_chip_mask_parent;
+		chip->irq_mask_noflush	=3D NULL;
 		chip->irq_unmask	=3D irq_chip_unmask_parent;
 	}
=20
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f44112e..2b9a5a0c305fb 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -162,6 +162,11 @@ static void pci_irq_mask_msix(struct irq_data *data)
 	pci_msix_mask(irq_data_get_msi_desc(data));
 }
=20
+static void pci_irq_mask_noflush_msix(struct irq_data *data)
+{
+	pci_msix_mask_noflush(irq_data_get_msi_desc(data));
+}
+
 static void pci_irq_unmask_msix(struct irq_data *data)
 {
 	pci_msix_unmask(irq_data_get_msi_desc(data));
@@ -182,6 +187,7 @@ static const struct msi_domain_template pci_msix_temp=
late =3D {
 		.irq_startup		=3D pci_irq_startup_msix,
 		.irq_shutdown		=3D pci_irq_shutdown_msix,
 		.irq_mask		=3D pci_irq_mask_msix,
+		.irq_mask_noflush	=3D pci_irq_mask_noflush_msix,
 		.irq_unmask		=3D pci_irq_unmask_msix,
 		.irq_write_msi_msg	=3D pci_msi_domain_write_msg,
 		.flags			=3D IRQCHIP_ONESHOT_SAFE,
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index 9fbb96906a6ba..c358059215fb2 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -60,6 +60,13 @@ static inline void pci_msix_mask(struct msi_desc *desc=
)
 	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
 }
=20
+/* The device may still send an interrupt after this returns */
+static inline void pci_msix_mask_noflush(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
--=20
2.52.1


