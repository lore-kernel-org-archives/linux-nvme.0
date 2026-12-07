Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C026B606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2YkmAnJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YowIDgED
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6briPuYF/Hdqil7mMkfvSxANyxb7TwneefZfWi//TQU=; b=p2YkmAnJuA/VobHi3qHvlcmk+J
	qrVd3kb5q+kakrd1ENnt/A6n065yuUc5P3LLoEaHd4NEQyJ3GlEKqCdVPKSiRCAygzPN8G8dv4/zz
	N0R+qp0ZI/W2nkDQy6ytb4rJCPQDS9Oeo8UKQ2OvdChZvkB3PTZSqxP5IlJy0kflUKjT6r6Yh4fuP
	A7lLAyFg9yoWUSq23lnck7ZhD88I4XT+iJMPNPKf7EM/KSCBDYuKP+wfIYR4905KKX/O89kHxprCr
	mpud1lp038LYlrpZOlnsJfJ8SxecP6vt4gSqfTnw81KKpn6TXUY0JFmU9jfU2wEH6isGn440mfk58
	c/BQIZ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZxZ-000000062Ru-11qX;
	Mon, 07 Dec 2026 14:44:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZxX-000000062Qy-0vc6
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:44:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A41841631;
	Mon,  7 Dec 2026 14:44:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EC21F00A11;
	Mon,  7 Dec 2026 14:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654694;
	bh=6briPuYF/Hdqil7mMkfvSxANyxb7TwneefZfWi//TQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YowIDgEDgqfx7/Fu7wNk7YMMhxGTRWfFAxJEPgYcczVsru4S+kCunA6WwtIB7jtET
	 AQZ50qtInI0UcELZirH84pa4GOv9S9i0BpxRVoaAupagrWDjk6FpJyrzJZJ8+t5hDX
	 l0z7kYAcKtHqG1cwS+mumOtaA9P+gClx8mpuJtK7RhczXsAFf2RTny6WJLg7K6nAHT
	 U9+2gBefu2GZ0SMj5xIK/ONXZBKhlWByapCErx+lMz667BvWemVaGRxTsNSZf++cSX
	 ne66+dGo0OWPpapKYGwBei9RhInq1qKr/oDfZFlVoo31SJo65u64B5ADQAtquYkdfX
	 dQ6UqNW/NIl3Q==
Message-ID: <sashiko-outbox-254275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] nvme-tcp: do not refer to a timed-out request after
 completing it
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261207135741.3649557-1-yhlee@isslab.korea.ac.kr>
References: <20261207135741.3649557-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:44:53 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme-tcp: clearing queue->request on unstopped socket corrupts
  PDU framing
- [High] nvme-tcp: nvme_tcp_complete_timed_out() races with send failure
  and retry
- [Medium] nvme-tcp: missing io_work requeue in
  nvme_tcp_complete_timed_out()
--

commit 82e8f41b997be63b52b1a062873fcafffae7b293
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-tcp: do not refer to a timed-out request after completing it

This commit retires the command id and drops queue send references under
queue_lock, send_mutex, and the socket lock before completing a timed-out
request, and switches nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() to
nvme_find_rq() so stale data transfers are rejected.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8a5040b3cb7ac..1477bd6578452 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -3031,13 +3040,62 @@ static void nvme_tcp_submit_async_event(struct nv=
me_ctrl *arg)
>  	nvme_tcp_queue_request(&ctrl->async_req, true);
>  }
> =20
> +static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
> +{
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	LIST_HEAD(pending);
> +
> +	lockdep_assert_held(&queue->send_mutex);
> +
> +	if (queue->request =3D=3D req)
> +		queue->request =3D NULL;

[Severity: High]
Can clearing queue->request here corrupt NVMe-TCP PDU framing on an
unstopped socket?

During nvme_tcp_start_queue(), the socket is open and active while
NVME_TCP_Q_LIVE is still unset, so nvme_tcp_stop_queue() skips
__nvme_tcp_stop_queue() and leaves the socket open.  If a partially sent
DH-HMAC-CHAP auth command times out in that window, clearing
queue->request abandons the unsent remainder of its PDU or payload on the
wire.  Because nvme_auth_submit() sets NVME_SUBMIT_RETRY and
__nvme_check_ready() allows auth commands during NVME_CTRL_CONNECTING,
the retried command (or the failure2 auth_send from
nvme_dhchap_auth_work()) is then written into the middle of the truncated
PDU.

On the receive side, returning -ENOENT from nvme_tcp_recv_data() or
nvme_tcp_recv_ddgst() causes nvme_tcp_recv_skb() to clear
queue->rd_enabled and call nvme_tcp_error_recovery(), which is a no-op
during NVME_CTRL_CONNECTING, stalling replies for subsequent retries
until they all time out.  On an unstopped socket, MSG_SPLICE_PAGES sends
can also remain in the socket TX queue after nvme_tcp_wait_queue() times
out, leaving spliced page references in flight when rq is completed.

[ ... ]

>  static void nvme_tcp_complete_timed_out(struct request *rq)
>  {
>  	struct nvme_tcp_request *req =3D blk_mq_rq_to_pdu(rq);
> -	struct nvme_ctrl *ctrl =3D &req->queue->ctrl->ctrl;
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	struct nvme_ctrl *ctrl =3D &queue->ctrl->ctrl;
> +	struct sock *sk =3D NULL;
> +
> +	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
> =20
> -	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
> +	mutex_lock(&queue->queue_lock);
> +	mutex_lock(&queue->send_mutex);
> +	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags)) {
> +		/* pairs with the publish in nvme_tcp_alloc_queue() */
> +		smp_rmb();
> +		sk =3D queue->sock->sk;
> +		/* the receive path runs under the socket lock */
> +		lock_sock(sk);
> +	}
> +
> +	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq)) {
> +		nvme_tcp_retire_command_id(rq);
> +		nvme_tcp_drop_queue_ref(req);
> +	}
>  	nvmf_complete_timed_out_request(rq);

[Severity: High]
Can nvme_tcp_complete_timed_out() still leave req on queue->req_list
after completing rq, or complete rq twice?

nvme_tcp_stop_queue() runs before send_mutex and lock_sock(sk) are
acquired, so an in-flight nvme_tcp_io_work() can hit -EPIPE and fail rq
with retryable NVME_SC_HOST_PATH_ERROR.  For a retryable command such as
an auth request, __blk_mq_requeue_request() resets rq->state to
MQ_RQ_IDLE and re-dispatches rq to nvme_tcp_queue_rq(), which takes none
of these locks:

CPU0                                 CPU1
nvme_tcp_complete_timed_out(rq)
  nvme_tcp_stop_queue(...)
                                     nvme_tcp_try_send() -> -EPIPE
                                       nvme_tcp_fail_request(req)
                                       ...
                                         __blk_mq_requeue_request(rq)
                                           rq->state =3D MQ_RQ_IDLE
  lock queue_lock, send_mutex, sk
  blk_mq_request_started(rq) -> 0
  (skips retire and drop_queue_ref)
                                     nvme_tcp_queue_rq()
                                       nvme_start_request(rq)
                                       llist_add(&req->lentry,
                                                 &queue->req_list)
  nvmf_complete_timed_out_request(rq)
    blk_mq_request_started(rq) -> 1
    blk_mq_complete_request(rq)      <-- req still on queue->req_list

Once retries reach nvme_max_retries, completing rq frees rq->bio while
req remains on queue->req_list, reproducing the slab-use-after-free in
nvme_tcp_try_send_data() (the same race also happens if
nvme_tcp_drop_queue_ref() runs between nvme_start_request() and
llist_add()).

Separately, both this check and nvmf_complete_timed_out_request()
evaluate blk_mq_request_started(rq) && !blk_mq_request_completed(rq)
with two separate READ_ONCE(rq->state) loads, so a concurrent remote
completion that moves rq->state from MQ_RQ_COMPLETE to MQ_RQ_IDLE
between the two loads can trigger a double completion.

> +
> +	if (sk)
> +		release_sock(sk);
> +	mutex_unlock(&queue->send_mutex);
> +	mutex_unlock(&queue->queue_lock);
>  }

[Severity: Medium]
Can unlocking queue->send_mutex without requeuing queue->io_work strand
pending requests?

nvme_tcp_io_work() acquires send_mutex with mutex_trylock() and relies
on the holder to send pending requests and requeue io_work after
releasing it.  Because nvmf_complete_timed_out_request() and
release_sock(sk) run before mutex_unlock(&queue->send_mutex), a retried
auth command or a new request after a late connect completion can miss
its wakeup:

CPU0                                 CPU1 (nvme_tcp_io_work)
nvme_tcp_complete_timed_out(rq)
  mutex_lock(&queue->send_mutex)
  lock_sock(sk)
  nvmf_complete_timed_out_request(rq)
    (requeues auth cmd -> req_list,
     queues io_work)
                                     mutex_trylock(&queue->send_mutex)
                                       -> fails (got_send_mutex =3D false)
                                     nvme_tcp_try_recv()
                                       blocks on lock_sock(sk)
  release_sock(sk)
                                       wakes, reads -EAGAIN
                                       got_send_mutex is false -> exits
  mutex_unlock(&queue->send_mutex)   <-- req stranded until timeout

In addition, nvme_tcp_drop_queue_ref() briefly leaves both send_list and
req_list empty while splicing and draining req_list, letting a
concurrent nvme_tcp_queue_request() skip scheduling io_work, and moves
batched requests (bd->last =3D=3D false) onto send_list where
nvme_tcp_commit_rqs() only checks req_list.  Completing rq after
releasing the locks and requeuing io_work when pending work remains
after unlocking send_mutex would avoid stranding requests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207135741.3649=
557-1-yhlee@isslab.korea.ac.kr?part=3D1

