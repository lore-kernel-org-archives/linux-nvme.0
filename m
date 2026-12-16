Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA96606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gS9/wMFB;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NK08qhbn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=; b=gS9/wMFBsbZUrQFUEl/NK11TLY
	k8crUhlTtEGnguROCOvkpqxchs42gsI8YAnu1EslznOee4ukz9puz0lL2KqMHsI5quIdnR2eac94A
	GIf/vPMV7APj0oZoqlxoyjeJjOrZUWeXwaSKrDViPD71gvUrBjubUq2rrBxgorxn+eIQIs5L0yB+W
	BvhXKCHlNZ6Da4f3Os01Fnf40Ubk2/lo/7tHPDL3hWQIiSvrBaazHB7Pq6DLkwPel3I8YrY2k35FS
	8JCYFXTXMyqS/rd1fhbC4mi2s6E680JFUshCmfyuwzWnmBidFRgigNJljfDXZRopp4FImxlCnDQaX
	KzZZCTww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmt-0000000EAZU-2U6S;
	Wed, 16 Dec 2026 15:19:27 +0000
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmk-0000000EAVd-3Mr2
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:19:23 +0000
Received: by mail-qt1-x836.google.com with SMTP id d75a77b69052e-55ade1de0b4so20220991cf.3
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434357; x=1798039157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=;
        b=NK08qhbnHR/rHTB4MkT6IELXas8S91J4LhIMMVgwIMyngoYv9sIS+t5aT3GrUZGkRE
         fH0nqsOTRt+YTJaEruhNYoD/Q3XOc5NC4G0glb3qTClfb7Dz3DNbA3poLKYm28BA54QB
         UuVEVHy/NwscGireaKbeB3hy/PcnkIkbOrCvZXj2B0mFimP96JcZ2SVTY4WMf9BoVZv+
         C7sSyk53YmsphCTD6b892PVOe+CPOweIv3x2tPXVbotzwD+8smdeLWqQUiiQ/pWQfmcz
         lfbQeIdWkTGSaVIWT19CxIuoScShvRBAib1me54ZAH1YCtMHwPuLdbiN4tL/K9KScSHw
         5aLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434357; x=1798039157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=;
        b=CWjdsmvnlNqtScImrxGsPxAygRzZvTxgcDCzm4kQls+MHqtT+6rZBcDFv+yfjfNrzG
         Ip1lGLnkZVXC1NGXG8U2QnPHIinBOUC0SoDDXpgtDvOUFKxkf74pRZFin9/rJAaQgmhE
         l4PkTK80/RNOAJhkerOZL+JDR+Ix7DM6PAlA3Tjrd0GPzJ7BNfJ6GOFdBhsP4BhMdTD2
         pa6hsqHfD1h94TqSUmcWl625Ymg0oEMy3IxTW0t3g6pnQJ9ANt1fFaDZqG/sqpIiKPpP
         ldhBtAXxCwqXGn81CNcMnXOOqqiD/Ikc353eG10VRZNOPdsnWa95qxDiq9yxAvAi+YNn
         cyBw==
X-Forwarded-Encrypted: i=1; AL+hErFMLrESEUQJ2nmc9PyNWJSpX2X+NE17b5iLgFVuxO0GtuEec+9lr/t0JsbxPLcW42ypq5xmgw8NG1zd@lists.infradead.org
X-Gm-Message-State: AB4q+uEYKL6OJSGZkRNq8bNWdi01eRIKgMEgy9b50sL35GSJK/JVrO5E
	mRdZlspWf0aoW6maDi38p13CGc5NmGclsDs7dCUKPc1WPI++2kQ1daLs2luF1bgzNtc=
X-Gm-Gg: AZFdTZdp1DSSCP3wuWlb7bpa/MhnViB0uccMr1fAVtMuXg1vKA0qLXKNB1nUwWNINp/
	FF9WshiGusex0HpXNBKxSNrSqifAhiew/u1dVPQgrsNZguccVukDYtG45LnWBJGsfhdb85o9lVI
	UypbvLBDz32iZPru2yyfAmb6myD7RNQuHzIxKX6HEsq0VoghG5IsvIz2fqT+NcoIFx5GyiRJJ5S
	o3DaNc0TrlbPxM7q5nalDDX5tuCrtGRqEuvQ40ayv0qIqAYfD0xoxVja3JvVdeaLqcGLtq0N96I
	kRRnfPUa7dlGroDlFx0kacVHEBQ6zKVvcuJ4b5A2YBQDqSO+4wwaC+jDUcMLPCdHPex1seOf6F7
	SozzL4I+rLiSI+9kfO3zIBsUc6C5uamWKE1AiYPSf3ozLi6Da9hk1OWjugQJWnSiHFNImu2wDOX
	h9h+eD8Isb0Gn7vyij7m+7exL6sIPElR0QJa8TbEAdoC7Bq48DL0Zy2CFjW1TxHkxntoa3o7/2z
	0M5PP2pOdtpSio7CEsNV4Cz+Xxy6smatlf8sNg8M7EtWxEGznIM7HuFQa7RlXFvXXXSgmwlqvt2
	OSA64iES8LfT16ImyP6qVqBFUWtpUwNQi7qj5WkRM4xGv5D/+HUu4T2roZy73dD1Ny8kRrIrABg
	2vYDgNzK8xKMFUbniDbjd/g==
X-Received: by 2002:a05:622a:8d15:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5603de3ea93mr44789581cf.72.1797434357420;
        Wed, 16 Dec 2026 07:19:17 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm21626131cf.2.2026.12.16.07.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
Date: Wed, 16 Dec 2026 10:19:16 -0500
Message-ID: <20261216151916.84147-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071921_039185_ED081A9B 
X-CRM114-Status: GOOD (  12.21  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

The endpoint records which CQ an SQ is bound to but uses the SQ ID to
select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
allocating the IOD.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested only with pci-epf.c compiled into a userspace test on mainline
368c8aaaef5e; no PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 4199fead04ff..d9f502c00e95 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -664,7 +664,8 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
 	iod->req.port = ctrl->port;
 	iod->ctrl = ctrl;
 	iod->sq = sq;
-	iod->cq = &ctrl->cq[sq->qid];
+	iod->cq = container_of(sq->nvme_sq.cq, struct nvmet_pci_epf_queue,
+			       nvme_cq);
 	INIT_LIST_HEAD(&iod->link);
 	iod->dma_dir = DMA_NONE;
 	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);

