Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6BE606A682
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0KM9OuEp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/bVlswU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2XW62VV0URK7bOkEckkJpBsK3XHJ3YT/WLg51kiBmWM=; b=0KM9OuEp+B8tv8
	bbl/0IoPcUrKNqbnhyLu2Oumz9NYC+gLbu6IzbzGLm7fUaUZLtLBAYhJ90mF89ESIrQiwM4gYUoGM
	C6mIlcgHeAqmm9kwsYrpwQPCNv64gJNNPigkwYGYdIXfGNeocIfnKOrnVKJQPWWpV2aL12S6NQE3k
	DbSeZlJcgrABc8TF4PERvqq277x+i0JTM+b6hBswIQeUz2xJ/DSM6d0dZNvFHD2S/4gLG/EfzcejG
	6FQdu2KmdIyQJdZlgCHQJX5BbfWg7L5SePblwwo+8Y8EbVlj24xzQq0jCAoM+jrDW4MoyCPR0yS5A
	xjwPnX4iHwx3Fc/6m/eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7M-000000064f9-0Fy1;
	Mon, 07 Dec 2026 14:55:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7K-000000064dz-3H5p
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54B01429F1;
	Mon,  7 Dec 2026 14:55:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1DD81F00A15;
	Mon,  7 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655302;
	bh=2XW62VV0URK7bOkEckkJpBsK3XHJ3YT/WLg51kiBmWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A/bVlswUL2YHwMZWysmaxlvp364FEQa2ZI5SmKFIPpeHQGxN5aLmFY3RO5lshdod7
	 JlZqEZEsXqJIT2RElFDDIBtRB1fwEAVI6/j3te1FY2/rEdRr51OcA/zcWBZFtKuLeb
	 FQa9AZdypfraaAypqLZvQRoqgmtVgcrbMtV6QGE8RLYt1DGARsDln7S3vbwVH9MaIL
	 /3Y+tV1eQfBhk2iZu0jYGLFQQFUJbhu6o9YY0CwkK3CQ5okp0xsYlOrOzxVUp/XL1J
	 XpwMLJkpSqjrePjJacUogrJa58R6jhgMr0RDhkYG8iXJ6VmIISfGCLwuUNuzW/eB9X
	 gHoEN5niYmsvg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group is negotiated
Date: Mon,  7 Dec 2026 14:53:26 +0000
Message-ID: <20261207145416.3697979-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

nvmet_auth_reply() only computes the Diffie-Hellman session key when
dhvlen is non-zero.  If a DH group was negotiated (ctrl->dh_tfm is set)
and the host sends dhvlen == 0, the DH step is skipped and
authentication proceeds with an empty session key, bypassing the DH key
exchange.

Return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD when dhvlen is zero
and ctrl->dh_tfm is non-NULL.

Fixes: 7a277c37d352 ("nvmet-auth: Diffie-Hellman key exchange support")
Closes: https://sashiko.dev/#/bug/linux-7531dbf0-44f0-49fe-9d48-917996e69355
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..f2e479c23fdd 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -179,6 +179,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
 					    dhvlen) < 0)
 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+	} else if (ctrl->dh_tfm) {
+		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 	}
 
 	response = kmalloc(data->hl, GFP_KERNEL);
-- 
2.56.1.915.g69d5ec7298-goog


