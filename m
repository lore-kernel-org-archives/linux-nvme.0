Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BEA606A683
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SsjM4sF0;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GvEZDbe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Message-Id:MIME-Version
	:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Subject:Cc:To:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bu8/avkfZmy3ki1pd8vOlFCaYL/6WQAkttykAY6AnUE=; b=SsjM4sF0mTsrS3
	oo5DcZsXSMFhhVvm6PEMOGsH4+5p/ljHjD1HWAYIQRjhTl+/yCsIKTB45tHZHvG0d5rschU0KxAau
	mADp4XNO6CDqyOzVQGkyW3A8qb9XJq6nQ+3X0LygznDl/TO2DTvaPd+L/PKRbx5H7jMUGFJBmMsxn
	YPZvn+Aw8JV6/xukPLrlj0iYINC75F7jcIo0XzZdjvBniml8T4xMJzy1WsVGQOsP+h+pwhvBxRcRu
	KH0XpBFnSUDGfsjM7eEmdEN1N1JA1vS0V8iXFvslCVIvQe229DA+WokwW52TaVDqNaxPOq+h1flkh
	cmddx5K1OOZalG/fCy2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9p-00000005ERx-2xtV;
	Wed, 30 Dec 2026 08:35:41 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9h-00000005EKu-2QpZ
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 08:35:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=bu8/avkfZmy3ki1pd8vOlFCaYL/6WQAkttykAY6AnUE=;
	b=GvEZDbe47xoYLa8ShB0kQQ609bB2mEBn3nKTHoyommfTMw2V4T/EgH005wXReK
	i5FTiptWzUAwqeM0q3o4VRsdREzcpkLCyOzU/E1GLCatMOlKJXnnX/XleIP1lOts
	/5QX1+y3Fb0fwNlJ5MrV9HU9JYpvj22D7CEbyEeNRB1Jc=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-nvme@lists.infradead.org
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>
Subject: Re: [RFC PATCH] nvmet-rdma: Destroy the QP before its cm_id
In-Reply-To: <6B34BC61.4E7122.00008@m16.mail.163.com>
References: <6B34BC61.4E7122.00008@m16.mail.163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgBXv3w2wjRrbDJeOw--.44757S2
Message-Id: <6B34C236.47B0F2.07620@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF4rXw1DAw1rGrWrXr17Awb_yoWxCwc_Jw
	4vyr9rWa4kXF92kFyIkF1rZrsru3y3WryFkFW8tr4av3s5JwsrCrsIkw17C3W8JF1xJwsx
	AFy3XayYyry7WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xREuc_JUUUUU==
Date: Wed, 30 Dec 2026 16:35:03 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7halkGs0wjbU4wAA3R
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003534_010673_9842A15F 
X-CRM114-Status: UNSURE (   6.35  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear maintainers,

Thanks for the review. The Critical finding is correct: calling
rdma_destroy_qp() before rdma_destroy_id() does not fence CM callbacks,
and nvmet_rdma_cm_handler() may still access cm_id->qp / queue after the
QP is destroyed or id_priv->id.qp is cleared. I withdraw this RFC patch.

The original ordering (rdma_destroy_id() before ib_destroy_qp()) exists
to synchronize against CM events; any fix for the QP-event window would
need to protect that path without breaking the CM-handler synchronization.
I will not submit the proposed QP-first change.

Best regards,
Yao Zhang
Information Engineering University
zhangyaohao@163.com


