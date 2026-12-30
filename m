Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D62A606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 19:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N+wz2itS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLTQkgcT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/gjfYhdHkNytn460Ug7aldLBnFcpka3XkYT5RLWJydc=; b=N+wz2itSZjl395EiyhXoBvdPkr
	mUbxYuP2ybrRiRZUGgW5KrcpWG6vQCZUhbSZNyy8zpg2+F65CV9VkhJ5xEeEp8Ta02s2L6ISStfTL
	2Mm/nAd7SnIfKcKT1je9U8R9c+xn5QmWpOQ02XFaood/3ds5v/ug0Z+YTonf9wzA/n9kx1gLT+D2z
	URPgrjjomvTte33vV0pjzyHG4XwkQuRKc7090WmOqg3Ft62dXPu8l9f1+8tjEiute96WFDN+i6Yu9
	HfetjsT3gaf1YUEMqxtYJkOOPNhj3T/h//pHVVa3aEwwoGf7IP+1ik7J4HfjP0JacO4OMby8x0yd9
	9kxWxiiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizK1-00000006HjZ-19mT;
	Wed, 30 Dec 2026 19:26:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizK0-00000006Hj7-1wRC
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 19:26:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A092060CEA;
	Wed, 30 Dec 2026 19:26:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798658811;
	b=sby/HlvUQWJraoIA/1fMcOFKT9m/ZZUHlZVR35DbogZ6AkmZU3SeOSkupNcE62pWRBy0
	 /8U9hupds0gIYX+Zck6oy+v+sIV4VC9QaFhpNWJl4q1rX9Op9yBXnIxnyakaGehhJ6IYY
	 gqjL7vRhvqr89kSQ/EKihiW1nyADDkzaqI/REBPUu9foZQxK3qwYeA+73TUbfgImZwlS/
	 6koDD/n96aT8I9yTWQnEWbZ7u5s/nrRErKforDWX1n7o3R/JeeKCR1aOIPGk47UogtnEM
	 nDcAMp8UuQZlXNcnlcbNyGKQN93puRvmyRhqCrNe7FHBANW9730HvRw2cAZF6mCS9hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658811;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/gjfYhdHkNytn460Ug7aldLBnFcpka3XkYT5RLWJydc=;
	b=mxkqr9ueVC1r0ju9hBXFPLBwszPAJ/Q5I1d3nj2xxXisIXS0RSTHA7V75txQ40b5r9MW
	 53i19wOSt7xLux7+NMYmRbIepdthiXttwdZgpbC2CVoygafPdhVfo24kT0RwEUFWQb3sG
	 3814HTEUN3fmshSlfvA4h24xKxaC2627RbUeilbj54Uu3KF85jVg94tqExDP9Xs5vDxWu
	 Iu2MdS2kUaXk7x6C3A2G2Zf0WdDNx5UY8aS7XLVUrETQjiBAS5Dz8VwfUyK1A2XjDrewz
	 RrMik/TkUOrZPTtFlKnifw78LrvPyJ3LpWtG/qB8y8lNau09k01I2n4f3+fZTYGHNag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFD181F000DB;
	Wed, 30 Dec 2026 19:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658811;
	bh=/gjfYhdHkNytn460Ug7aldLBnFcpka3XkYT5RLWJydc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eLTQkgcT/aKYdy9QTJDwp2olj29DLKo7jHuLqckmvGxtgN/pOZLze9xPIk0X/VPPs
	 /n8/1FyhTlAf5/B77wetO7/JWhFkq0xqwHGTwilTL+pkRD6Q0kDKL/6oDGB72vlDUM
	 doRzw9sCbawTgARlp/0wogOnvpYaFWj88idxPzk5CC765RepNvIqrkUGRYQedk51Mh
	 hAqkX1Pq26C7aZInTORnEx6T0y1UrgED7ntba4Ef6vMBcOqPqeVYEeZ5zZpaYpEJIv
	 a526n4sdQLKq1h5DNktxGu3lPMhbUkk0rFYL0UvRZYJ5zx0ncr1DJM9suytle+19bP
	 KRPY1STMShEKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B31E58C15;
	Wed, 30 Dec 2026 19:26:50 +0000 (UTC)
From: Zeng Wenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Thu, 31 Dec 2026 03:26:47 +0800
Subject: [PATCH] nvme-pci: honor sgl_threshold=0 for single-segment I/O
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-nvme-sgl-zero-v1-1-7e0792ff12a8@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAPZaNWsC/yWMQQ6CMBBFr0Jm7SS2RSRexbCY1gHGSDEdJUbC3
 Wl1+X7+eysoJ2GFS7VC4kVU5pjBHCoII8WBUW6ZwR5tY6wzGJeJUYcHfjnNeHamJWrr/tQ4yM4
 zcS+fX+/a/Vnf/s7hVSLl4UkZfaIYxjJNJBG2bQfaXAf2iAAAAA==
X-Change-ID: 20261231-nvme-sgl-zero-7318aa84f563
To: hch@lst.de, kbusch@kernel.org, linux-nvme@lists.infradead.org
Cc: cryptoninja2008@gmail.com, axboe@kernel.dk, sagi@grimberg.me
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798658809; l=2023;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=YXnxNKQWrWPpDFbbP/qzSK9+aruN160DII2Y1NqWWgw=;
 b=mXhnVNXbmWkD3SumSme+aIf8jt8SPWVzSS1ujjqLN8V3A6iWxh5HroX+mps8COJsB0Tu0CXZw
 b2BMSROQywuDx/TJxCLnBVQ/wePN381TnpViDIlsVcKZeNJXT3LtVqI
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: zengwenzheng@ncti-gba.cn
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>

Setting sgl_threshold to zero still allows ordinary single-segment
requests to use an SGL if the data does not fit in two PRP entries.
This prevents users from disabling SGLs on controllers that reject
such requests.

Merging the simple PRP and SGL paths dropped the check for a zero
threshold. Fall back to the DMA iterator in this case so it can
build a PRP list. Keep using an inline SGL when the request requires
one, and leave the fast path unchanged for nonzero thresholds.

Developed with assistance from OpenAI Codex.

Fixes: cd71b52a559d ("nvme-pci: merge the simple PRP and SGL setup into a common helper")
Reported-by: Crypto Ninja <cryptoninja2008@gmail.com>
Closes: https://lore.kernel.org/r/CAPf6GdHALWxFRiQVJzMYFKRfvrizdbB6tVO=E0_hL2WtYSQ9TQ@mail.gmail.com/
Signed-off-by: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
---
Tested in x86_64 and arm64 QEMU guests using direct reads from an
emulated NVMe namespace. With sgl_threshold=0, QEMU traced PRPs
instead of inline SGLs for 12 KiB and 128 KiB reads. A 128 KiB
passthrough read still used an SGL. All reads returned the expected
data. The reported Solidigm hardware was not tested.
---
 drivers/nvme/host/pci.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23a7..6caaee4d514a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1438,7 +1438,8 @@ static blk_status_t nvme_pci_setup_data_simple(struct request *req,
 	bool prp_possible = prp1_offset + bv.bv_len <= NVME_CTRL_PAGE_SIZE * 2;
 	dma_addr_t dma_addr;
 
-	if (!use_sgl && !prp_possible)
+	if (!prp_possible && use_sgl != SGL_FORCED &&
+	    (use_sgl == SGL_UNSUPPORTED || !sgl_threshold))
 		return BLK_STS_AGAIN;
 	if (is_pci_p2pdma_page(bv.bv_page))
 		return BLK_STS_AGAIN;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-nvme-sgl-zero-7318aa84f563

Best regards,
--  
Zeng Wenzheng <zengwenzheng@ncti-gba.cn>



