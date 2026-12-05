Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D80E606A322
	for <linux-nvme@archiver.kernel.org>; Sat,  5 Dec 2026 12:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sLlzIeBx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUHFOLJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gtt1IkNCvp7WOnFYwl/eRAm23VLMBFTBjLBWfK36v1Q=; b=sLlzIeBx6Exut9HRn5AEF16ZLw
	A7PqO9NUhraE6MXuQpOytfuukAh8th8X4nJTb5gCdoDRuKFeD+Tggec9V02IZ8FqZUsFtiU3ObiIO
	HhtJVHdUJt76NW0pnpupUhfEbnj9llM3JSd8VLbPjVpV/60Jg8QTlaSwjYMWUsH+vKnlV63l3fYd8
	wWNky36rXPMO8HYz74N6TeTFhxQFeUxzDSvePspzcM3zYnZBoDCojt29GnxkxFw2Kty76eExjCUHf
	cwOcDGYK475iD7skfFAXwmvXId+WxNyubOcK96N8XfTq2jIMVBvY/9JaVNIdzvkk8FWfJExLbTGFw
	O+Mtd7tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZorW-00000002QnW-2fCn;
	Sat, 05 Dec 2026 12:27:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZorV-00000002QnP-0EGb
	for linux-nvme@lists.infradead.org;
	Sat, 05 Dec 2026 12:27:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71F1842393;
	Sat,  5 Dec 2026 12:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39A761F00936;
	Sat,  5 Dec 2026 12:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473652;
	bh=gtt1IkNCvp7WOnFYwl/eRAm23VLMBFTBjLBWfK36v1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JUHFOLJU53Pu6en/LjTCA64sZ05Qcogg5y8ZP81UeKEewIxBkQs4HYDlnp/RnfKHt
	 T4/Gi2tNtVg5kDQSA+KfWVNewXyJNWMttiRwUKt9Vpl1zTPiGB9RUu7dh69ktVjcWR
	 O08+73Iki4DbQvOUQ0IVgNaU+/LbsMRR2pXRZ6IeWRDvNWE1gBLneTO9hqb9Xs/TlA
	 vYq9WYMeriri5y7x8qJ9wo4Q28TL1ive5xOn6/8MN5biCUVheIDGMw20e3Xfue1yJe
	 dMpiJb/lnyNiKExlLuNrEsWX8i7MzWYccp42pKsaJnS4UHva7aWfvX5zB7VZNg91xb
	 vr+gf5QFKkesQ==
Message-ID: <sashiko-outbox-251491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] nvme-tcp: do not refer to a timed-out request after
 completing it
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261205114759.3239590-1-yhlee@isslab.korea.ac.kr>
References: <20261205114759.3239590-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:27:31 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] nvme-tcp: UAF on sock and pdu racing with
  nvme_tcp_alloc_queue()
- [High] nvme-tcp: RX/TX PDU framing corruption after dropping timed-out
  request
- [High] nvme-tcp: double completion and retry abort from stop_queue
  before locks
- [Medium] nvme-tcp: list corruption in nvme_tcp_drop_queue_ref() on
  stale req->entry
- [Medium] nvme-tcp: dangling queue->sock on sock_alloc_file() failure
- [Medium] nvme-tcp: req_list self-loop in nvme_tcp_drop_queue_ref() on
  retry
- [Medium] nvme-tcp: nvme_tcp_drop_queue_ref() strands requests without
  io_work
- [Low] nvme-tcp: inaccurate commit message claims on data_ready and
  nvme_tcp_poll()
--

commit aea7ab2f5094c7c6483c1a10b23c0d5ee1788322
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-tcp: do not refer to a timed-out request after completing it

This commit updates nvme_tcp_complete_timed_out() to retire the timed-out
request's command ID, drop its send queue references, and reset the
receive context under queue_lock, send_mutex, and the socket lock before
completing the request.

> Stopping the queue is not a fence: it keeps its data_ready callback, so
> io_work is queued again right after the cancel, and nvme_tcp_poll() guards
> only on the bit just cleared.

[Severity: Low]
Is this description of __nvme_tcp_stop_queue() and nvme_tcp_poll()
accurate?

__nvme_tcp_stop_queue() calls nvme_tcp_restore_sock_ops() before
cancel_work_sync(&queue->io_work), so a stopped queue does not keep its
nvme_tcp_data_ready callback.  Instead, a non-LIVE queue skips
__nvme_tcp_stop_queue() altogether, and submission paths can still queue
io_work.

Similarly, nvme_tcp_poll() holds queue->queue_lock across both the
NVME_TCP_Q_LIVE check and nvme_tcp_try_recv(), so clearing NVME_TCP_Q_LIVE
under queue->queue_lock in nvme_tcp_stop_queue_nowait() already fences it.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8a5040b3cb7ac..4e8de7a30f7c2 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -3031,13 +3031,75 @@ static void nvme_tcp_submit_async_event(struct nv=
me_ctrl *arg)
>  	nvme_tcp_queue_request(&ctrl->async_req, true);
>  }
> =20
> +static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
> +{
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +
> +	lockdep_assert_held(&queue->send_mutex);
> +
> +	if (queue->request =3D=3D req)
> +		queue->request =3D NULL;
> +
> +	/* a single entry cannot be unlinked from a lockless list */
> +	nvme_tcp_process_req_list(queue);

[Severity: Medium]
Can draining queue->req_list here strand other requests on
queue->send_list without scheduling queue->io_work?

nvme_tcp_process_req_list() moves all pending requests from req_list onto
send_list, and this function only unlinks req.  Previously, only
nvme_tcp_io_work() and inline nvme_tcp_queue_request() took send_mutex,
and both ensured io_work remained scheduled when work was left.

CPU0 (timeout)                    CPU1 (nvme_tcp_io_work)
mutex_lock(&queue->send_mutex)
                                  mutex_trylock(&queue->send_mutex) -> 0
nvme_tcp_process_req_list()
  /* moves req2 to send_list */
                                  nvme_tcp_try_recv() -> 0
                                  /* got_send_mutex =3D=3D false, skips
                                   * pending check and exits */
mutex_unlock(&queue->send_mutex)  <-- req2 stranded on send_list

The same stall occurs with batched dispatch (bd->last =3D=3D false), where
nvme_tcp_commit_rqs() only checks !llist_empty(&queue->req_list) and
misses requests already moved to send_list.  Other commands on the queue
then sit until their blk-mq timeout expires.  Scheduling io_work when
nvme_tcp_queue_has_pending(queue) is true after dropping req would avoid
stranding them.

> +	if (!list_empty(&req->entry))
> +		list_del_init(&req->entry);
> +	init_llist_node(&req->lentry);
> +}

[Severity: Medium]
Can init_llist_node(&req->lentry) create a self-loop in queue->req_list if
a retried request is concurrently re-dispatched?

For a retryable command (such as an auth command submitted with
NVME_SUBMIT_RETRY), a concurrent completion can requeue rq via
__blk_mq_requeue_request(), which resets rq->state to MQ_RQ_IDLE and
clears RQF_TIMED_OUT without waiting for bt_iter() to drop rq->ref.
nvme_tcp_queue_rq() can then push req->lentry onto queue->req_list without
holding queue_lock, send_mutex, or the socket lock:

CPU0 (timeout)                    CPU1 (retry re-dispatch)
nvme_tcp_process_req_list()
                                  nvme_tcp_queue_rq(rq)
                                    nvme_tcp_queue_request(req)
                                      llist_add(&req->lentry, &req_list)
init_llist_node(&req->lentry)     <-- req->lentry.next =3D &req->lentry

The next nvme_tcp_process_req_list() walks req->lentry.next in an infinite
loop while holding queue->send_mutex, locking up nvme_tcp_wq and
corrupting queue->send_list.  If llist_add() lands after
nvme_tcp_drop_queue_ref() instead, completing rq leaves req->lentry on
req_list after its bio is freed.

> +static void nvme_tcp_drop_recv_ctx(struct nvme_tcp_request *req)
> +{
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	struct nvme_tcp_data_pdu *pdu =3D (void *)queue->pdu;
> +
> +	if (nvme_tcp_recv_state(queue) =3D=3D NVME_TCP_RECV_PDU)
> +		return;
> +
> +	if (nvme_cid_to_rq(nvme_tcp_tagset(queue), pdu->command_id) !=3D
> +	    blk_mq_rq_from_pdu(req))
> +		return;
> +
> +	nvme_tcp_init_recv_ctx(queue);
> +}

[Severity: High]
Does resetting the receive context mid-C2HData or mid-DDGST without
disabling reads or shutting down the socket desynchronize PDU framing?

When an auth_send or auth_receive command times out during
NVME_CTRL_CONNECTING, NVME_TCP_Q_LIVE is not set yet, so
nvme_tcp_stop_queue_nowait() skips __nvme_tcp_stop_queue().  The socket
stays open with callbacks armed and queue->rd_enabled set to true.

Calling nvme_tcp_init_recv_ctx() here discards data_remaining and
ddgst_remaining without draining the remaining bytes from the TCP stream,
so trailing payload or digest bytes are parsed by nvme_tcp_recv_pdu() as
new PDU headers.

On the send side, clearing queue->request in nvme_tcp_drop_queue_ref()
similarly abandons a partially sent PDU on the still-open socket; because
nvme_auth_submit() sets NVME_SUBMIT_RETRY and __nvme_check_ready() allows
auth commands while CONNECTING, the retried command is spliced into the
middle of the truncated PDU.  Even on a previously LIVE queue,
kernel_sock_shutdown() leaves already-queued skbs in sk_receive_queue and
keeps queue->rd_enabled true.

[ ... ]

>  static void nvme_tcp_complete_timed_out(struct request *rq)
>  {
>  	struct nvme_tcp_request *req =3D blk_mq_rq_to_pdu(rq);
> -	struct nvme_ctrl *ctrl =3D &req->queue->ctrl->ctrl;
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	struct nvme_ctrl *ctrl =3D &queue->ctrl->ctrl;
> +	struct sock *sk;
> =20
> -	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
> +	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
> +
> +	mutex_lock(&queue->queue_lock);
> +	mutex_lock(&queue->send_mutex);
> +	sk =3D queue->sock ? queue->sock->sk : NULL;
> +	if (sk)
> +		lock_sock(sk);

[Severity: Medium]
Can reading queue->sock without checking NVME_TCP_Q_ALLOCATED dereference
a dangling pointer left by a failed sock_alloc_file()?

In nvme_tcp_alloc_queue(), sock_create_kern() stores the socket in
queue->sock before calling sock_alloc_file():

drivers/nvme/host/tcp.c:nvme_tcp_alloc_queue() {
	...
	sock_file =3D sock_alloc_file(queue->sock, O_CLOEXEC, NULL);
	if (IS_ERR(sock_file))
		return PTR_ERR(sock_file);
	...
}

On failure, sock_alloc_file() calls sock_release(sock) and frees
queue->sock, but nvme_tcp_alloc_queue() returns without clearing
queue->sock to NULL.  Because other readers of queue->sock gate on
NVME_TCP_Q_ALLOCATED or NVME_TCP_Q_LIVE, this unchecked read exposes a
use-after-free on struct socket.

> +	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
> +		nvme_tcp_retire_command_id(rq);

[Severity: High]
Can calling nvme_tcp_stop_queue() before taking the locks and checking
rq->state with two separate loads cause a double completion or abort a
freshly re-dispatched retry?

__nvme_tcp_stop_queue() calls kernel_sock_shutdown(SHUT_RDWR) without
queue->send_mutex before cancel_work_sync(&queue->io_work), and
nvme_tcp_wait_queue() then sleeps up to 100 ms while req is still on the
send path.  A concurrent nvme_tcp_try_send() hits -EPIPE and completes
req via nvme_tcp_fail_request() -> nvme_tcp_end_request().

CPU0 (timeout)                    CPU1 (send / completion)
nvme_tcp_stop_queue()
  kernel_sock_shutdown()
                                  nvme_tcp_try_send() -> -EPIPE
                                    nvme_tcp_fail_request(req)
                                      blk_mq_complete_request_remote()
                                        /* rq->state =3D MQ_RQ_COMPLETE */
blk_mq_request_started(rq) -> 1
                                      blk_mq_free_request(rq)
                                        /* rq->state =3D MQ_RQ_IDLE */
!blk_mq_request_completed(rq) -> 1
nvmf_complete_timed_out_request() <-- double completion

Because blk_mq_free_request() resets rq->state to MQ_RQ_IDLE without
waiting for bt_iter() to drop rq->ref, the two-load check in both this
guard and nvmf_complete_timed_out_request() can pass and complete rq a
second time, prematurely dropping rq->ref.  If the concurrent
NVME_SC_HOST_PATH_ERROR instead triggers nvme_retry_req() while
nvme_tcp_wait_queue() sleeps, blk_mq_requeue_work() can re-dispatch rq
back to MQ_RQ_IN_FLIGHT, and this handler then retires, strips, and aborts
the new retry.

> +	nvme_tcp_drop_queue_ref(req);

[Severity: Medium]
Can calling nvme_tcp_drop_queue_ref(req) unconditionally corrupt
queue->send_list after the request was cancelled and the queue
reallocated?

Neither ctrl->fabrics_q nor ctrl->connect_q is drained with
blk_sync_queue() during teardown.  When teardown cancels a timed-out
request on one of those queues via nvme_cancel_admin_tagset() or
nvme_cancel_tagset(), nvme_cancel_request() completes rq without unlinking
req->entry from queue->send_list.

CPU0 (timeout)                    CPU1 (teardown / reconnect)
nvme_tcp_stop_queue()
                                  nvme_cancel_request(rq)
                                    /* req->entry still linked */
                                  nvme_tcp_free_queue()
                                  nvme_tcp_alloc_queue()
                                    INIT_LIST_HEAD(&queue->send_list)
mutex_lock(&queue->send_mutex)
nvme_tcp_drop_queue_ref(req)
  list_del_init(&req->entry)      <-- writes into new send_list / peer

Because nvme_tcp_alloc_queue() reinitializes queue->send_list without
send_mutex or detaching orphaned entries, req->entry still holds non-self
pointers into the reinitialized list or a reused sibling request, so
list_del_init() corrupts the active send_list.

> +	/*
> +	 * nvme_tcp_free_queue() frees queue->pdu once it has dropped
> +	 * queue_lock, so only read the receive context while sock is set.
> +	 */
> +	if (sk)
> +		nvme_tcp_drop_recv_ctx(req);

[Severity: High]
Does checking only queue->sock under queue_lock guarantee that sk and
queue->pdu are valid and initialized?

Because ctrl->fabrics_q and ctrl->connect_q are not synced with
blk_sync_queue() during teardown, a lingering nvme_tcp_complete_timed_out()
can overlap nvme_tcp_free_queue() and an immediate nvme_tcp_alloc_queue()
during reconnect, reset, or secure concatenation restart.
nvme_tcp_alloc_queue() never holds queue->queue_lock or queue->send_mutex:

CPU0 (timeout)                    CPU1 (nvme_tcp_alloc_queue)
                                  /* queue->pdu still dangling from
                                   * prior nvme_tcp_free_queue() */
                                  sock_create_kern(..., &queue->sock)
                                  queue->pdu_remaining =3D 0
                                  queue->ddgst_remaining =3D 0
mutex_lock(&queue->queue_lock)
sk =3D queue->sock->sk
lock_sock(sk)
nvme_tcp_drop_recv_ctx(req)
  /* state =3D=3D NVME_TCP_RECV_DATA */
  pdu->command_id                 <-- use-after-free on queue->pdu

Because nvme_tcp_recv_state() returns NVME_TCP_RECV_DATA whenever
pdu_remaining and ddgst_remaining are 0, nvme_tcp_drop_recv_ctx()
dereferences pdu->command_id on the freed queue->pdu (or NULL on initial
allocation).

Two more windows open during nvme_tcp_alloc_queue(): after kmalloc()
allocates queue->pdu (unzeroed) and across blocking connect, TLS, and
ICResp calls before nvme_tcp_start_queue() initializes the receive
context, pdu->command_id reads uninitialized memory and lock_sock(sk) can
race with nvme_tcp_reclassify_socket().  On the err_rcv_pdu and err_sock
error paths, nvme_tcp_alloc_queue() frees queue->pdu and calls
__fput_sync(queue->sock->file) without queue_lock, causing a
use-after-free on both struct sock and queue->pdu.

Gating on NVME_TCP_Q_ALLOCATED (and bailing out when rq is already
completed) or synchronizing nvme_tcp_alloc_queue() with queue_lock would
prevent racing with allocation and teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205114759.3239=
590-1-yhlee@isslab.korea.ac.kr?part=3D1

