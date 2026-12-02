Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF0E606A32F
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 09:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smve0KXI;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dikQJwGj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s3gTUBSKHbEfKVIWdTL7aoQee4hjar3Z0u47LY7+snY=; b=smve0KXIrG3l3K
	7OsyD347xj7DETpmFWbLPn2g6fnDk0V6DlvFM/mC7nyZt0jlx9c0ey7dN/jFe7lyBykJcDeusHVUV
	BCQlxBJ7pJar4/LqglstNHpDuUYBkSQ+MHtcx6tzHTrk6P5FUqBl5gEf4B/9EMoOrSeQWAO9+nxNx
	Ei8u92bsqXOj5PgRcqeQ4XAQE1MHJfQTgJ+86ZSTtUhrJr/NkOBEU7wC5bBK16e21enjSoAwREN80
	vALh3/9T8EobJbG+62wwMREbN7cU4I0wHUuzuYJ4W4EKnOjb17I+fkV/3I+YjmN7WkMAjyFxITSrS
	/jh9SERV8AD27T9nbmfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgnl-0000000Asp3-1uTD;
	Wed, 02 Dec 2026 09:39:01 +0000
Received: from mailout4.samsung.com ([203.254.224.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgng-0000000Asix-024Y
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 09:38:59 +0000
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261202093851epoutp04746831f37940be951aabda63867bdfcf~tZlKWruKf0190201902epoutp04U
	for <linux-nvme@lists.infradead.org>; Wed,  2 Dec 2026 09:38:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261202093851epoutp04746831f37940be951aabda63867bdfcf~tZlKWruKf0190201902epoutp04U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204331;
	bh=s3gTUBSKHbEfKVIWdTL7aoQee4hjar3Z0u47LY7+snY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dikQJwGjT9ON7X/XujhEzy/hHxfUvVYgLG3eTVFlN1Iiojlx5LeeMBwYmlq5EhIPW
	 PS8QZ4454Gc9yibRFySIosxIsEkeMTObsO+HM0E/iVduq7sdMicAw2TA+LM++h5wmV
	 WK0nmjV62Gi6uS/DxDuWziJNfbxKRxFXnqDfs6OA=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261202093850epcas5p4c68c39182e86ab1fe156b2916e0b7c4e~tZlJy4zIQ2480924809epcas5p4l;
	Wed,  2 Dec 2026 09:38:50 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.91]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jfXkx549nz3hhT9; Wed,  2 Dec
	2026 09:38:49 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e~tY8aYSBV-2690826908epcas5p2U;
	Wed,  2 Dec 2026 08:52:10 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085209epsmtip1da7037d54a23e022f87eae4660eb5248~tY8ZF6n3k1504915049epsmtip1T;
	Wed,  2 Dec 2026 08:52:09 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 3/4] block: map dma-buf iterators in
 blk_rq_map_user_iov()
Date: Wed,  2 Dec 2026 14:21:05 +0530
Message-Id: <20261202085106.2566419-4-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202085106.2566419-1-anuj20.g@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e
References: <20261202085106.2566419-1-anuj20.g@samsung.com>
	<CGME20261202085211epcas5p22ffbf44d8df8d8955563e5f3d449194e@epcas5p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013856_389578_EF7BDE28 
X-CRM114-Status: GOOD (  15.96  )
X-Spam-Score: -4.4 (----)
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

A dma-buf iterator can't fall back to a bounce copy, so map it directly
with blk_rq_map_user_bvec(), which already handles it through
bio_iov_iter_set(). Fail with -EINVAL where a copy would otherwise be
needed, and update the blk_rq_map_user_bvec() comment to match.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 block/blk-map.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/block/blk-map.c b/block/blk-map.c
index 7369aba74771..a65b255b229c 100644
--- a/block/blk-map.c
+++ b/block/blk-map.c
@@ -459,7 +459,7 @@ int blk_rq_append_bio(struct request *rq, struct bio *bio)
 }
 EXPORT_SYMBOL(blk_rq_append_bio);
 
-/* Prepare bio for passthrough IO given ITER_BVEC iter */
+/* Prepare a bio for passthrough I/O from a directly mapped iterator. */
 static int blk_rq_map_user_bvec(struct request *rq, const struct iov_iter *iter)
 {
 	unsigned int max_bytes = rq->q->limits.max_hw_sectors << SECTOR_SHIFT;
@@ -506,6 +506,19 @@ int blk_rq_map_user_iov(struct request_queue *q, struct request *rq,
 	struct iov_iter i;
 	int ret = -EINVAL;
 
+	if (iov_iter_is_dmabuf_map(iter)) {
+		if (map_data || (iov_iter_alignment(iter) & align))
+			return -EINVAL;
+		ret = blk_rq_map_user_bvec(rq, iter);
+		/*
+		 * -EREMOTEIO asks the caller to fall back to a bounce copy,
+		 * which a dma-buf can't do.
+		 */
+		if (ret == -EREMOTEIO)
+			ret = -EINVAL;
+		return ret;
+	}
+
 	if (map_data)
 		copy = true;
 	else if (iov_iter_alignment(iter) & align)
-- 
2.25.1


