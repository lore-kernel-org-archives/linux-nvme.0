Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509BD606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 13:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kv+dAiHN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOIJQ3pX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i3hR24eVUPVNn4NsecEVjHZ0QhQ1vYGKVHCtJA59JNc=; b=Kv+dAiHNgeu4P2
	TvueYHbBMFsZ7zYMbCFkq698uATQbcC8Z4KwMmOtFsNV4+h6uiNAKIo8/bcSSlI8e4bT1Gqj3hpUE
	bFNPGpfxEZsS0X7Q7dWBcCRXehZDlqubPsiWXPem5UWchIqvS+Zc2FD3KY2Rchqq8wpbHdfmlFCVw
	xP8+qZGbMGNYic5eKfHoj9V1nIBKpLQUaUyHSo1JhZEpgy0iYS5MWM8x5u9gLVgNFI/uqG/dcJpGl
	5Nzg9pzyCv0w5zhi7K5OfWDLbodJN/GC3HHURMDzvBZy/9tTuEVRaY9XjLpfGYfyQaeEVXYstEU8r
	z+vXoZNYzgUdCo/gcIyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMoK-000000035cy-3IfO;
	Sat, 12 Dec 2026 13:06:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMoJ-000000035cs-0T9K
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 13:06:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12CCE60D80;
	Sat, 12 Dec 2026 13:06:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9271F00936;
	Sat, 12 Dec 2026 13:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080805;
	bh=i3hR24eVUPVNn4NsecEVjHZ0QhQ1vYGKVHCtJA59JNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jOIJQ3pX7XqHO8CS/YPW38BChxh06PsWcK5ihNz7ZogSZHuLIEC0fx90rjQTuTkoo
	 xkbdyqwwFmftCSYUwKZdeYAcKvZAyn4sknGboRdT7R/scrIbFGw83UW9OSrTKa7+55
	 H8mK8BEfztgop41nHevDMc3Fsj4jDF4dJUEVFqQ6iFipilA9HXnFwCC1kHylmEGwjL
	 yJIJB4UPhbiXlYB2bPt8l4ZUHt9k8PZ2B54K5P4VAc0umb5QxIYhyUOfTrmEhRTEVf
	 wtWjGt3iySoxTKyLYoDHysq2BleSBSmgND6WCi5j79/UKnjfQAxFg59HRGf4Izcq7x
	 S7VC+V3WRKk8g==
Message-ID: <sashiko-outbox-265570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12] nvme-tcp: stop a queue that never went live
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261212124110.355936-1-yhlee@isslab.korea.ac.kr>
References: <20261212124110.355936-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:06:44 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-tcp: nvme_tcp_queue_rq() leaves stale nvme_request on host
  path error
- [Medium] nvme-tcp: fabrics_q and connect_q synced too early during
  queue teardown
- [Medium] nvme-tcp: nvme_tcp_start_queue() stops queue without holding
  queue_lock
- [Medium] nvme-tcp: connect timeout race leaves permanently dead queue
  on LIVE ctrl
--

commit 6573568ba5812253291794a47b9e852640fa06f9
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-tcp: stop a queue that never went live

This commit tracks queue started state separately from NVME_TCP_Q_LIVE
so that nvme_tcp_complete_timed_out() stops queues whose connect or
authentication command timed out before going live.  It also flushes
receive and send paths during queue stop, fails dispatches to stopped
queues with nvme_host_path_error(), and syncs connect_q and fabrics_q
before freeing queues.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8a5040b3cb7ac..1d227fbe0d5aa 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -2368,9 +2388,16 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *=
nctrl, int idx)
>  		ret =3D nvmf_connect_admin_queue(nctrl);
> =20
>  	if (!ret) {
> -		set_bit(NVME_TCP_Q_LIVE, &queue->flags);
> -	} else {
> -		if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
> +		mutex_lock(&queue->queue_lock);
> +		/* a timeout may have stopped the queue while it connected */
> +		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
> +			set_bit(NVME_TCP_Q_LIVE, &queue->flags);
> +		else
> +			ret =3D -ECONNRESET;
> +		mutex_unlock(&queue->queue_lock);
> +	}

[Severity: Medium]
Can a racing connect timeout still stop the queue after
nvme_tcp_start_queue() releases queue_lock, leaving a permanently dead
I/O queue on a live controller?

CPU0                                   CPU1
nvme_tcp_start_queue()                 nvme_tcp_timeout()
  nvmf_connect_io_queue() returns 0      ctrl state !=3D NVME_CTRL_LIVE
  mutex_lock(&queue->queue_lock)         nvme_tcp_complete_timed_out()
  set_bit(NVME_TCP_Q_LIVE)                 nvme_tcp_stop_queue_nowait()
  mutex_unlock(&queue->queue_lock)           /* waits on queue_lock */
nvme_tcp_setup_io_queues() returns 0         mutex_lock(&queue->queue_lock)
ctrl transitions to NVME_CTRL_LIVE           clear NVME_TCP_Q_LIVE/STARTED
                                             __nvme_tcp_stop_queue()
                                             mutex_unlock(&queue->queue_loc=
k)
nvme_tcp_queue_rq()
  !test_bit(NVME_TCP_Q_STARTED)  <-- permanent host path error

Because nvme_tcp_setup_io_queues() does not sync ctrl->connect_q or
recheck queue liveness on the success path, the controller transitions to
NVME_CTRL_LIVE with that queue stopped.  Once live, nvme_check_ready()
returns true unconditionally, so the new !test_bit(NVME_TCP_Q_STARTED)
check in nvme_tcp_queue_rq() fails every request on that queue with
NVME_SC_HOST_PATH_ERROR without ever triggering nvme_tcp_error_recovery().

> +	if (ret) {
> +		if (test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
>  			__nvme_tcp_stop_queue(queue);
>  		dev_err(nctrl->device,
>  			"failed to connect queue: %d ret=3D%d\n", idx, ret);

[Severity: Medium]
Does calling __nvme_tcp_stop_queue() here without holding
queue->queue_lock break stop serialization with
nvme_tcp_stop_queue_nowait()?

CPU0                                CPU1
nvme_tcp_start_queue()              nvme_tcp_complete_timed_out()
  test_and_clear_bit(Q_STARTED)       nvme_tcp_stop_queue_nowait()
  __nvme_tcp_stop_queue()               mutex_lock(&queue->queue_lock)
    /* io_work still running */         Q_STARTED already clear
                                        queue->tls_enabled =3D false  <-- r=
ace
                                        mutex_unlock(&queue->queue_lock)
                                      nvme_tcp_wait_queue()
                                      blk_mq_complete_request()  <-- early

If a connect or authentication error races with a timeout,
nvme_tcp_stop_queue_nowait() observes NVME_TCP_Q_STARTED already clear,
disables queue->tls_enabled while io_work is still running on a kTLS
socket, and returns to complete the timed-out request before
__nvme_tcp_stop_queue() finishes shutting down the socket and draining
io_work and send_mutex.  Taking queue->queue_lock around the clear and
__nvme_tcp_stop_queue() call would preserve the serialization.

[ ... ]

> @@ -2685,6 +2720,8 @@ static void nvme_tcp_teardown_admin_queue(struct nv=
me_ctrl *ctrl,
>  {
>  	nvme_quiesce_admin_queue(ctrl);
>  	blk_sync_queue(ctrl->admin_q);
> +	if (ctrl->fabrics_q)
> +		blk_sync_queue(ctrl->fabrics_q);
>  	nvme_tcp_stop_queue(ctrl, 0);
>  	nvme_cancel_admin_tagset(ctrl);
>  	if (remove) {

[Severity: Medium]
Is blk_sync_queue(ctrl->fabrics_q) called too early here, before queue 0
is stopped and the admin tagset is cancelled?

nvme_quiesce_admin_queue() only quiesces ctrl->admin_q, and
nvme_tcp_error_recovery_work() does not call nvme_auth_stop() until after
nvme_tcp_teardown_admin_queue().  A concurrent authentication request on
ctrl->fabrics_q can still pass nvme_tcp_queue_rq() and re-arm the timeout
timer after blk_sync_queue() returns:

CPU0                                CPU1
nvme_tcp_teardown_admin_queue()
  blk_sync_queue(ctrl->fabrics_q)
                                    nvme_auth_submit() -> nvme_tcp_queue_rq=
()
                                      nvme_start_request()  /* arms timer */
  nvme_tcp_stop_queue(ctrl, 0)
  nvme_cancel_admin_tagset(ctrl)
                                    nvme_tcp_timeout()
                                      nvme_tcp_wait_queue()
                                        test_bit(NVME_TCP_Q_ALLOCATED)
  nvme_tcp_free_queue(ctrl, 0)
    clear NVME_TCP_Q_ALLOCATED
    __fput_sync(queue->sock->file)
    queue->sock =3D NULL
                                        sk_wmem_alloc_get(queue->sock->sk)
                                          <-- NULL deref / use-after-free

nvme_tcp_stop_io_queues() has the same ordering problem for
ctrl->connect_q, which uses BLK_FEAT_SKIP_TAGSET_QUIESCE and is synced
before nvme_cancel_tagset() runs in nvme_tcp_teardown_io_queues().
Syncing both queues after tagset cancellation, as
nvme_tcp_configure_admin_queue() already does, would close this window.

[ ... ]

> @@ -3174,6 +3211,8 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq=
_hw_ctx *hctx,
> =20
>  	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
>  		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
> +	if (unlikely(!test_bit(NVME_TCP_Q_STARTED, &queue->flags)))
> +		return nvme_host_path_error(rq);
> =20
>  	ret =3D nvme_tcp_setup_cmd_pdu(ns, rq);
>  	if (unlikely(ret))

[Severity: High]
Does returning nvme_host_path_error(rq) here leave stale nvme_request
state on normal block I/O requests?

Unlike fabrics commands initialized by nvme_init_request(), fresh block
I/O requests reuse blk-mq PDUs without clearing nvme_req(rq) until
nvme_setup_cmd() or nvme_fail_nonready_command() runs.  If a normal I/O
passes nvme_check_ready() and then sees NVME_TCP_Q_STARTED cleared by a
concurrent nvme_tcp_stop_queue_nowait(), nvme_host_path_error() completes
it with stale nvme_req(rq)->flags and retries from the previous user of
the tag.

Stale NVME_MPATH_IO_STATS and NVME_MPATH_CNT_ACTIVE flags cause
nvme_mpath_end_request() to underflow multipath inflight accounting, and
a stale retries count at nvme_max_retries causes nvme_decide_disposition()
to complete the request with an error instead of failing over or retrying.
Non-multipath I/O during reset also bypasses nvme_fail_nonready_command()'s
BLK_STS_RESOURCE deferral and immediately burns retries.  Calling
nvme_fail_nonready_command() (or nvme_clear_nvme_request() when
RQF_DONTPREP is not set) avoids consuming stale request state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124110.3559=
36-1-yhlee@isslab.korea.ac.kr?part=3D1

