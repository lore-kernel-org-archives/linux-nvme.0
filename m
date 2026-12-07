Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE61606A698
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 21:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQYGJHeE;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiHWpNZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jDQM3xpbZcrFPtSgtibMH0DAZqhLzBSLwJZ84+MsaWU=; b=hQYGJHeEjOL4wMXUJt1DwG72nE
	pvcM2D7J5t8CFrSZal5fTeOm9mYi0VKjvpKSFGMzBPrJA5Zs2AhtyIQQNRmD7kPsiNnb5QxL9P+NC
	h+vDjnuzKDrMsEbWEAqCcateqQsw5m6GGeNR3j1neRsE67D3LhbXkLtxTaygGoRhaDF3iBC9IoMlE
	Dbo5CDeLsWHVvoo0KxI6t9RfxrWoRjWLfTnv9EMsxDF6re7KbH6E/t4OT/8IG5J6dCv/hKXbTXhBR
	XTLE0kiTmf0xvPG7PjQTXzoHheER3EmK1qYfe3ylTrk1pqyEbABVxj79IFf3PUw0nmUSgh7jC7bbH
	yr26NIlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdp-00000007XSJ-1Dlr;
	Mon, 07 Dec 2026 21:53:01 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdn-00000007XPF-0sOu
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 21:53:00 +0000
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWIDR817204
	for <linux-nvme@lists.infradead.org>; Mon, 7 Dec 2026 13:52:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jDQM3xpbZcrFPtSgtibMH0DAZqhLzBSLwJZ84
	+MsaWU=; b=TiHWpNZSx3iMzcXoG5lTuap15GD3jO9f6EX0N1zXFmZEdhPuck2Ja
	LcNb565DqMpEdY2pZMuJ+rSA9D0p3Q0exztHxx+u7MCSS/+xHU18kTgHEwT3lOOa
	4ofnqkW23zMLawyFwU0bY+rK/+3/n7jQHIdjMgXmM9dipDd9SuwU1sKhU83qv/XY
	Ca9vSARRGe+tKv8NGoHdPDdUXQf0Wz4LsE+pJk9HqxPcYP1xf1+1HYFe1YDuKsVC
	OlqjaCCCKkp+XeuUzIeoLUer5DWRZ8Lc8Vw4lj+AydvYDjJyxpCPrpUzprIAXVT1
	6mG3MZG7/6B5fpocxgNMDpHMI5EELimpQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4je00vb3wc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 13:52:57 -0800 (PST)
Received: from twshared7279.02.snb1.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 21:52:57 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id B97B2304BC5E8; Mon,  7 Dec 2026 13:52:37 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>, <hch@lst.de>, <tglx@kernel.org>,
        <changfengnan@bytedance.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH 3/4] nvme-pci: return completion count from nvme_poll_cq
Date: Mon, 7 Dec 2026 13:52:19 -0800
Message-ID: <20261207215220.2842115-4-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261207215220.2842115-1-kbusch@meta.com>
References: <20261207215220.2842115-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXzcAoGEJKiN3Q
 QMa3kB5bdq+S78uyqkcxXxVSibirHlBiGWbo4bl/zLrkiv+1mBMza6yc6dyIixIbgo3QdUJzsXl
 EXMBGJm4J4oJMc7+CyA+eMovZC9cMU/NcSgBcJyXKShlQZIybM5lg5c/jx18bnQVSv1qIOiLWjg
 yoeollo5IhSwz8d/lWZwoEz9N/IAmchnZ/ayiibTICfLrY+rDb5qThbnbwUyJ00F2kszHSLd7Wz
 6COlKXlxwKL1Wwk7UWZ/2CF9Hom6h+3mAhKwqrA/Z7L4vjrHzbLG1Pw0bvMaI65wozqBDKvh9+4
 DDaiYX/VfPvSryW6C0Bt0wJal2USwbuDiiUy5zBolQuuYrMcmBBt8ii6ktXDE95Uht5aj1LIDcQ
 AKLU0uCcHgF7KcNrT4l/hd/gfVhcl9GwQf2TOvQMeYd7sHtQDx5zfiBveHyUPh3oehWSz2wITln
 3PsdiNbYeCHSAAp5QsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX25D3uigCVsLP
 LtplfZ6hu+5MAXmfovDf7j0tYTCDIqjuzS2xe01MAwQ4uYtbDD4wh311TCYe5F47iW9v04JbS29
 MzGoHi6qo9v09fAPtREwcjHS71/2Ps8=
X-Authority-Analysis: v=2.4 cv=ILuXmQvG c=1 sm=1 tr=0 ts=6b172aba cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=xtH7KyWI9dI7BmFOsl-x:22 a=968KyxNXAAAA:8 a=VwQbUJbxAAAA:8
 a=8kNU6Bw-xt04y0bp7GAA:9
X-Proofpoint-GUID: aOCqPjo6nb-4JKVn2HN8kLUTqkBK5Ewg
X-Proofpoint-ORIG-GUID: aOCqPjo6nb-4JKVn2HN8kLUTqkBK5Ewg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135259_394514_06E3467A 
X-CRM114-Status: GOOD (  14.10  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fengnan Chang <changfengnan@bytedance.com>

Return the number of completions consumed by nvme_poll_cq() instead of
a boolean. Existing callers still treat zero vs non-zero as before;
nvme_poll() keeps returning 0/1 via a bool local.

Check for an empty batch in nvme_pci_complete_batch() so nvme_irq() and
the adaptive handler in the next patch can call it unconditionally.

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
[kbusch: check the empty batch in the helper instead of a new irq helper]
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/pci.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df01abb..61b8df8632514 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1758,7 +1758,8 @@ static void nvme_pci_complete_rq(struct request *re=
q)
=20
 static void nvme_pci_complete_batch(struct io_comp_batch *iob)
 {
-	nvme_complete_batch(iob, nvme_pci_unmap_rq);
+	if (!rq_list_empty(&iob->req_list))
+		nvme_complete_batch(iob, nvme_pci_unmap_rq);
 }
=20
 /* We read the CQE phase first to check if the rest of the entry is vali=
d */
@@ -1837,13 +1838,12 @@ static inline void nvme_update_cq_head(struct nvm=
e_queue *nvmeq)
 	}
 }
=20
-static inline bool nvme_poll_cq(struct nvme_queue *nvmeq,
-			        struct io_comp_batch *iob)
+static inline unsigned int nvme_poll_cq(struct nvme_queue *nvmeq,
+					struct io_comp_batch *iob)
 {
-	bool found =3D false;
+	unsigned int found =3D 0;
=20
 	while (nvme_cqe_pending(nvmeq)) {
-		found =3D true;
 		/*
 		 * load-load control dependency between phase and the rest of
 		 * the cqe requires a full read memory barrier
@@ -1851,6 +1851,7 @@ static inline bool nvme_poll_cq(struct nvme_queue *=
nvmeq,
 		dma_rmb();
 		nvme_handle_cqe(nvmeq, iob, nvmeq->cq_head);
 		nvme_update_cq_head(nvmeq);
+		found++;
 	}
=20
 	if (found)
@@ -1864,8 +1865,7 @@ static irqreturn_t nvme_irq(int irq, void *data)
 	DEFINE_IO_COMP_BATCH(iob);
=20
 	if (nvme_poll_cq(nvmeq, &iob)) {
-		if (!rq_list_empty(&iob.req_list))
-			nvme_pci_complete_batch(&iob);
+		nvme_pci_complete_batch(&iob);
 		return IRQ_HANDLED;
 	}
 	return IRQ_NONE;
--=20
2.52.1



