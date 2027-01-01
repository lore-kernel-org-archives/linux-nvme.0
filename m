Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8734606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 16:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wdW+xXp2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkMV/4c8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cldXIY4fp1bHQTn5/X/Y9uEnBCeYZ1Rsr8wzIbDJj0w=; b=wdW+xXp2F2qOYX
	TRgKh9TpEKejPEt8r2nuGec8FJZp8wIVSg8J9nOuhxA9shohzTmIR7C0CcwKn/6iWTRe2sLQQYCY5
	nP9jZvPoW7naqF85oi3+HAjwIjxoEhRRcOSrDI0TMfsfiUgH2tJqwqChVhjVJifSMdzDBO3cKfAkN
	AjfiNxdkEIp8+xTVVHwNUQsbt1ZSBN9DuaG8YOzYkCAq29USqTBDk7gLHhcBcYGgmkFB1GOYHbu4n
	Fce5lseU0mDP2uIsxZAwgKR44I32AZ7PH6HxhuSmXKn0Pu6eHxpwKQlz5qY9riqvuC3QRfjYMJ9vd
	wyDn5Nuauh848b9k+/bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjfXq-00000001gVC-2Sg3;
	Fri, 01 Jan 2027 16:31:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjfXo-00000001gV6-3Q7v
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 16:31:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03B3060D58;
	Fri,  1 Jan 2027 16:31:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6251F000C4;
	Fri,  1 Jan 2027 16:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798821115;
	bh=cldXIY4fp1bHQTn5/X/Y9uEnBCeYZ1Rsr8wzIbDJj0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bkMV/4c8VAOOhFzejKQ7ph6liKWrRh1nZ+Xi89D/V825RSyvT4RbeLRXqHgMAaHYI
	 x+4UL0SexUVCGd/gLrdNSGCnov1b5lO55q4by3VVcMR9GH9YX0CBvkU3Byz4QBLAFr
	 elFlWSdQ13DiF6ergLT+geEJOJSjPL06EmQ5XEwPwxoSKQbhImsbm7J+YgcsiQ/ZtQ
	 IwcspcdBTjri9t1FjCRwqAqF5jR3y6wdI55xbk/I13NXYK4Zw2jrmTGLXrYOT9Z7N8
	 2YqSnLEnKQxlQtuRpAZVI8Br9wc83B82HK1ZAcbHHSVkzWKizLooXAHD1hhJIPrcN4
	 R8id5frVfgcRw==
Message-ID: <sashiko-outbox-294856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-rdma: reject a second completion for a command
 already answered
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270101161851.2088411-1-yhlee@isslab.korea.ac.kr>
References: <20270101161851.2088411-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 16:31:55 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nvme-rdma: non-atomic rsp_seen check races on IB_POLL_DIRECT
  poll queues
--

commit dc779ee1d3bd22118f54700bc4240790b179d142
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-rdma: reject a second completion for a command already answered

This commit adds a per-request rsp_seen flag in nvme-rdma to detect and
reject duplicate NVMe completions for the same command_id and trigger
error recovery.

> diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> index c45e45dec2878..940e1ae7cc61f 100644
> --- a/drivers/nvme/host/rdma.c
> +++ b/drivers/nvme/host/rdma.c

[ ... ]

> @@ -1730,6 +1732,15 @@ static void nvme_rdma_process_nvme_rsp(struct nvme=
_rdma_queue *queue,
>  	}
>  	req =3D blk_mq_rq_to_pdu(rq);
> =20
> +	if (unlikely(req->rsp_seen)) {
> +		dev_err(queue->ctrl->ctrl.device,
> +			"Duplicate completion for command_id %#x on QP %#x\n",
> +			cqe->command_id, queue->qp->qp_num);
> +		nvme_rdma_error_recovery(queue->ctrl);
> +		return;
> +	}
> +	req->rsp_seen =3D true;

[Severity: High]
Can two concurrent pollers race on the non-atomic req->rsp_seen check?

Poll queues use IB_POLL_DIRECT in nvme_rdma_create_cq(), and
nvme_rdma_poll() calls ib_process_cq_direct() locklessly.  When two CPUs
poll duplicate completions for the same command_id via blk_hctx_poll(),
both can enter nvme_rdma_process_nvme_rsp() and read req->rsp_seen as false.

Both callers then proceed: on the local-invalidation path both call
nvme_rdma_inv_rkey() using the same req->reg_cqe and underflow req->ref; on
the immediate-completion path, two nvme_rdma_end_request() calls can unmap
DMA and return req->mr and rq to their pools before nvme_rdma_send_done().

Claiming the response atomically with xchg(&req->rsp_seen, true) or
test_and_set_bit() would close this race on poll queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101161851.2088=
411-1-yhlee@isslab.korea.ac.kr?part=3D1

