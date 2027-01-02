Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA882606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMZmB4Ko;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDFlSLTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+ABCBP1OHHPjW4igGLyq/wngZL/ikpkAKa0heZWVhXU=; b=VMZmB4KoJw4xQZ
	TWksYi7tjTDi30a5TtcYhQ66DHma74JfWxp6eY6hkl6t6m3i8Fm4xeTKcOqXcwaG9X3d6A/kaZ8Ss
	q64oPcd5o/426VXJRSTRKgE9zZKeKMQgMymhjlUPDh8hk9W1r3B/7irYqPeCtcjvZaIst5sGVA5ZM
	9Mji5Qh8qVM/evNmkrufTMP2cdwXUirb/qQIrrfUUmj0DMG3ZiBah9MnWbBxLkjgpjKyEerJohda9
	9FFxGbS4gGnxHWxt9Seo3BO9YddoM2t1kCvPf/jZBQRv9k5sQP0PkUyYuvsqD3ntly8d+IOCVf0V5
	xQ0f+rUtTqe5spE6LkCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzod-00000002bvt-1btU;
	Sat, 02 Jan 2027 14:10:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzoc-00000002bvZ-0mls
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 759AE6110E;
	Sat,  2 Jan 2027 14:10:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17DA71F000C4;
	Sat,  2 Jan 2027 14:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899037;
	bh=+ABCBP1OHHPjW4igGLyq/wngZL/ikpkAKa0heZWVhXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDFlSLTvIcN5cNLWmnA0za48tyfQ+O851+SC0cyx2EQgTzIqAK8Zc1THnRd9IfDqS
	 TYRsNXRmFEyTzCi5f+ocek3+vy5HDlFypeOvvyRkdnPqCDaxZxH1XUeTLscnok/XeM
	 zTXBQ2uKRVtlzJPuq9sydH/AgOsTWS0hBcXdFhfRtM2PU0ipdFQg1IMOkIdiNAjj41
	 Xyg3mlJBEW2r4FEqzDq8gEsHGPE3oM0kdQXjehL75/zrbHKgXzrWXReLR6Os8yDycM
	 LT+iB3FopC+E/8T1KP54CpfUmfkOO0ksJVMlDhZ/gbkn7i2rBFjkOTxFRQlq1HSBli
	 hxWRHmgw2Wbeg==
Message-ID: <sashiko-outbox-295504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme-rdma: reject a second completion for a command
 already answered
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135320.2182800-1-yhlee@isslab.korea.ac.kr>
References: <20270102135320.2182800-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:10:36 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nvme-rdma: ABA tag-reuse race in nvme_rdma_process_nvme_rsp()
  direct poll
- [Medium] nvme-rdma: unconditional cross-cacheline cmpxchg() on every
  completion
--

commit b0ae82f2efbbf99e743c22ce677a3655221174c5
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-rdma: reject a second completion for a command already answered

This commit adds a per-request rsp_seen flag to struct nvme_rdma_request,
resets it in nvme_rdma_map_data(), and uses cmpxchg() in
nvme_rdma_process_nvme_rsp() to reject duplicate completions and trigger
error recovery.

> diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> index c45e45dec2878..55d2a540b570b 100644
> --- a/drivers/nvme/host/rdma.c
> +++ b/drivers/nvme/host/rdma.c
> @@ -82,6 +82,7 @@ struct nvme_rdma_request {
>  	struct nvme_rdma_sgl	data_sgl;
>  	struct nvme_rdma_sgl	*metadata_sgl;
>  	bool			use_sig_mr;
> +	bool			rsp_seen;
>  };
> =20
>  enum nvme_rdma_queue_flags {
> @@ -1560,6 +1561,7 @@ static int nvme_rdma_map_data(struct nvme_rdma_queu=
e *queue,
> =20
>  	req->num_sge =3D 1;
>  	refcount_set(&req->ref, 2); /* send and recv completions */
> +	req->rsp_seen =3D false;
> =20
>  	c->common.flags |=3D NVME_CMD_SGL_METABUF;
> =20
> @@ -1730,6 +1732,14 @@ static void nvme_rdma_process_nvme_rsp(struct nvme=
_rdma_queue *queue,
>  	}
>  	req =3D blk_mq_rq_to_pdu(rq);
> =20
> +	if (unlikely(cmpxchg(&req->rsp_seen, false, true))) {
> +		dev_err(queue->ctrl->ctrl.device,
> +			"Duplicate completion for command_id %#x on QP %#x\n",
> +			cqe->command_id, queue->qp->qp_num);
> +		nvme_rdma_error_recovery(queue->ctrl);
> +		return;
> +	}
> +
>  	req->status =3D cqe->status;
>  	req->result =3D cqe->result;

[Severity: High]
Can a stale duplicate completion on an IB_POLL_DIRECT poll queue still
claim a recycled request through an ABA race?

blk_hctx_poll() calls nvme_rdma_poll() -> ib_process_cq_direct() in
preemptible process context without per-queue serialization.  Because
nvme_find_rq() checks the generation counter separately from
cmpxchg(&req->rsp_seen, false, true), a poller preempted between the two
can match a recycled request after tag reuse resets rsp_seen:

CPU0                                    CPU1
nvme_rdma_poll()                        nvme_rdma_poll()
  ...                                     ...
  nvme_rdma_process_nvme_rsp()            nvme_rdma_process_nvme_rsp()
    nvme_find_rq() /* gen G */              nvme_find_rq() /* gen G */
    cmpxchg(&req->rsp_seen, ...)            /* preempted */
    nvme_rdma_end_request(req)
      /* gen -> G+1, tag T freed */
nvme_rdma_queue_rq() /* reuses tag T */
  nvme_rdma_map_data()
    refcount_set(&req->ref, 2)
    req->rsp_seen =3D false
                                            cmpxchg(&req->rsp_seen, ...)
                                              <-- ABA match on gen G+1
                                            req->status =3D cqe->status
                                            nvme_rdma_end_request(req)

CPU1 then overwrites the new request's status and result, races on
req->mr, and drops req->ref from 2 to 1 so the send completion can
prematurely complete and DMA-unmap host memory while the target is still
executing the command.  The plain req->rsp_seen =3D false store in
nvme_rdma_map_data() also forms a data race with the concurrent cmpxchg().

Serializing nvme_rdma_poll() per queue (like nvme-pci's cq_poll_lock) or
binding the atomic claim to the request generation counter would close
this race.

[Severity: Medium]
Is the unconditional cross-cacheline cmpxchg() on every completion worth
the hot-path cost?

Admin and default I/O queues use IB_POLL_SOFTIRQ CQs in
nvme_rdma_create_cq(), where irq_poll_sched() already serializes CQ
polling, yet every non-AEN completion now pays a full-barrier 1-byte
cmpxchg() (increasing completion-path atomics per I/O from 2 to 3, and
requiring a 32-bit masked CAS/LL-SC loop on architectures without native
1-byte CAS).

Placing rsp_seen at the end of struct nvme_rdma_request also puts it 3-4
cachelines away from req->result, req->status, and req->ref, dirtying a
second cacheline on every completion despite the 2-byte alignment hole
between req->status and req->ref.  Serializing nvme_rdma_poll() per
queue, or folding the response-claimed bit into an atomic state word
alongside req->ref, would avoid the extra cross-cacheline atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135320.2182=
800-1-yhlee@isslab.korea.ac.kr?part=3D1

