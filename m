Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D548B606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 00:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pW+AEZe0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiJT5NPa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fYVq21YjDRBvrjIwFKxDeUMJIPk1k+8eh9x8gRyvnVo=; b=pW+AEZe0AXYIS0
	FKCGTiGIKQ9vPrJD/eSmugGE3o55Xa/+dO61H3WDhPo9ch9GtX/czthZfYUngSiyD9Cl50bYB2nKA
	B619p+jRzECoOr5FkGaAoJaamLjYvpKKdajw15c2T0giLp42YHhmGFFIITEncEHD0BsaH9kb1rhOS
	UtT966YZiFH5v0hklolHspsS5Q4aZssURj5fpejMUjBdD6E+IrfNTlvtjgoGAmTk4LJ3m3vjspatc
	xkeqjk8H0aN3tJO6fOYoym3h1yKGCIjqj7npBL/3V9hPdyGTkpxrUIUU7pB2CHMYv5hITnJVtSSfP
	GBk4tWSnW0CZa9m2gn2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQOc-00000000kDP-2lOX;
	Fri, 01 Jan 2027 00:21:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQOb-00000000kD6-3vcv
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 00:21:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5525B43A8E;
	Fri,  1 Jan 2027 00:21:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2603F1F000D4;
	Fri,  1 Jan 2027 00:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762885;
	bh=fYVq21YjDRBvrjIwFKxDeUMJIPk1k+8eh9x8gRyvnVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FiJT5NPaij4bUwz5+bmat5VpYcLrnliWH2OCW3zsZZ2Y+9XwR+qYVaK0Pf8EFICU5
	 7I7Vy2bf9GOKUp6mJEkHqGJtkK21aGmuPcGx5uzuUbJjGX+1xdyD2w5OqVnPBuEejb
	 l8XNoysQNfbf2WSd2C2srtXw4J63XEwhfiBul3iveAbCR/Qzq732h0rhGNP71vue7i
	 ufsVUVM1m5MTZ7SEqA6GZXBpH4NgfCGQMGWpI8Fk0FPsZTCyC9aTx6C0FvfoPZpa/L
	 Z/FJsSi6vyqNoMfU1qc/QM9QjXYCFIoGbVBSzsCg46RLMBuvqf774DgEnq4cCxBfXX
	 FgkYyhRkV+crQ==
Message-ID: <sashiko-outbox-294361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme: don't dereference a missing hctx in
 nvme_req_qid()
To: "waltuh ." <Petv11@hotmail.com>
Cc: =?utf-8?b?bGludXgtbnZtZUBsaXN0cy5pbmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <1798761898047.2181.569348755713739725@petv11.hotmail.com>
References: <1798761898047.2181.569348755713739725@petv11.hotmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:21:24 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme: nvme_req_qid() guard leaves NULL deref, UAF, and QID 0
  misreport
- [Medium] nvme: unlocked double-read of req->mq_hctx in nvme_req_qid()
  causes TOCTOU
- [Low] nvme: malformed commit message with mbox headers and Author/SOB
  mismatch
--

commit ad86e3d5cf5c35bebc7c49f9c48867b7ddf757c1
Author: waltuh <Petv11@hotmail.com>

> nvme: don't dereference a missing hctx in nvme_req_qid()
>
> Hi Keith, Jens, Christoph, Sagi,
>
> syzbot's report for the NULL dereference in the nvme_sq tracepoint is sti=
ll
> open. nvme_req_qid() checks req->q->queuedata before using it, then
> dereferences req->mq_hctx without checking, and __blk_mq_free_request()
> clears that. During a reset the tracepoint runs on a request that has
> already been through there, and the fault lands on offset 0x218 of NULL,
> which is where queue_num sits.
>
> The patch adds the missing check next to the existing one. It builds for
> powerpc64le with CONFIG_BLK_DEV_NVME and checkpatch is clean, but I have =
not
> tested it against a controller that is actually resetting.
>
> Thanks,
> Mahmoud
>
> From c10d8461b87f964abb6921288549865fbe37cc82 Mon Sep 17 00:00:00 2001
> From: Mahmoud Ahmed <petv11@hotmail.com>
> Date: Fri, 1 Jan 2027 02:04:10 +0200
> Subject: [PATCH] nvme: don't dereference a missing hctx in nvme_req_qid()
>
> syzbot reports a NULL pointer dereference from the nvme_sq tracepoint,
> with tracing enabled:
>
>   nvme nvme0: Disabling device after reset failure: -19
>   KASAN: null-ptr-deref in range [0x0000000000000218-0x000000000000021f]
>   Workqueue: nvme-reset-wq nvme_reset_work
>   pc : nvme_req_qid
>   pc : trace_event_raw_event_nvme_sq
>
> nvme_req_qid() already guards against a request whose queue has no
> queuedata, but it then dereferences req->mq_hctx, which
> __blk_mq_free_request() clears. During a reset the tracepoint can run on a
> request that has already been through there.
>
> Check both, the same way.
>
> Reported-by: syzbot+3b1e06f40c5c8709a288@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D3b1e06f40c5c8709a288
> Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>

[Severity: Low]
The commit message includes the email greeting and raw format-patch
headers, duplicating the changelog.  Because the in-body From: header is
not on the first line, git recorded Author: waltuh <Petv11@hotmail.com>,
which mismatches Signed-off-by and fails checkpatch FROM_SIGN_OFF_MISMATCH.

Non-changelog notes belong below a --- separator, with the greeting and
embedded mbox headers stripped so Author and Signed-off-by match.

> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 18c8c3cbf4bfc..3e06ba0f12993 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -301,7 +301,7 @@ static inline struct nvme_request *nvme_req(struct re=
quest *req)
> =20
>  static inline u16 nvme_req_qid(struct request *req)
>  {
> -	if (!req->q->queuedata)
> +	if (!req->q->queuedata || !req->mq_hctx)
>  		return 0;

[Severity: High]
Does checking !req->mq_hctx here prevent the NULL pointer dereference?

Right after trace_nvme_sq(), nvme_handle_cqe() calls
nvme_try_complete_req() -> blk_mq_complete_request_remote(), which
unconditionally dereferences rq->mq_hctx->nr_ctx.  Downstream
nvme_unmap_data() also dereferences req->mq_hctx->driver_data.

Before !req->mq_hctx is even evaluated, trace_nvme_sq() reads
req->q->disk and nvme_req_qid() reads req->q->queuedata.  Once
__blk_mq_free_request() calls blk_queue_exit(), nvme_remove() ->
nvme_remove_namespaces() can free req->q, causing a use-after-free.

Returning 0 when req->q->queuedata is non-NULL also misreports an I/O
request as admin queue qid 0, which parse_nvme_cmd() uses to distinguish
admin from NVM commands.  Should stale requests be rejected in
nvme_find_rq() or nvme_cancel_request() instead?

> =20
>  	return req->mq_hctx->queue_num + 1;

[Severity: Medium]
Can req->mq_hctx become NULL between the check and this dereference?

nvme_handle_cqe() -> trace_nvme_sq() -> nvme_req_qid() shares no lock
with __blk_mq_free_request(), and req->mq_hctx is read twice without
READ_ONCE() into a local variable:

CPU0                                  CPU1
nvme_handle_cqe()
  trace_nvme_sq()
    nvme_req_qid()
      if (!req->mq_hctx) // non-NULL
                                      __blk_mq_free_request()
                                        rq->mq_hctx =3D NULL;
      req->mq_hctx->queue_num  <-- NULL pointer dereference

The compiler is free to reload req->mq_hctx on the return statement,
causing a data race and a NULL pointer dereference despite the guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798761898047.2181.=
569348755713739725@petv11.hotmail.com?part=3D1

