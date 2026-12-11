Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26788606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 10:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JsPB+8K0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKICA/Vk;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij484gZX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZKICA/Vk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=; b=JsPB+8K0TZ5y44
	Fp5uH4TfqG3uQOHI1C/znt8Vz6vxrPDrXua1qRiQDXOdvGiSn6pOZzzPZsrUb9IjosjzEpPl27vE2
	DRmtmvNudFl2dDmaToHKwbFZV45vUEGYRbQm1DEArvR6OuJFGHGgVm/rKTpuLO69FaVV/c1nOAfJO
	IfDGOgzkGO/aG3jT+a2IA9fMw1qXq3OgSKnyJPcSJ3n0lJ/IPc8wX66SX9qmtT62u5YcLmfS+eOpf
	3mirEP2K4QZkWYaaY1znQhfOalSwwOAbqnlQmuGtFN+yBaikS0B7M9TQCPkA8oiOZWrq/IjB5+jmi
	++ddCZDjvhEaNWX8RC4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby89-00000000TCD-1vxa;
	Fri, 11 Dec 2026 10:45:37 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xby87-00000000TBm-099Y
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 10:45:36 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1E12121F48;
	Fri, 11 Dec 2026 10:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985933; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ij484gZXbna3s8RphMfe8VBG13IF/xZM5fP3TwVzopeXZBBIPg696F2KKoXl4UFE8onlrH
	2vtFgOrmD1731yX/1iudYH5VWKcVpxABi13Ww3hHHLyZI4vT+dotNUPewIVv532ZiqkuM5
	8Vb7G4nPa2sd7phayixIbFqBJtHciFM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985933;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ZKICA/VkLdLePd86esWXz6f25cN3qQM6NbuMnur0hUjuFMVLXMPpQ66Z773zx5dVcraq/2
	EMK2sZxsCMFWFUDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796985933; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ij484gZXbna3s8RphMfe8VBG13IF/xZM5fP3TwVzopeXZBBIPg696F2KKoXl4UFE8onlrH
	2vtFgOrmD1731yX/1iudYH5VWKcVpxABi13Ww3hHHLyZI4vT+dotNUPewIVv532ZiqkuM5
	8Vb7G4nPa2sd7phayixIbFqBJtHciFM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796985933;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XgL60bYHA0akGCyGCMdDZBYbBmw2wF32UxbaKZR9jrE=;
	b=ZKICA/VkLdLePd86esWXz6f25cN3qQM6NbuMnur0hUjuFMVLXMPpQ66Z773zx5dVcraq/2
	EMK2sZxsCMFWFUDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7183D134B2;
	Fri, 11 Dec 2026 10:45:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oxkUE0zUG2v7EAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 11 Dec 2026 10:45:32 +0000
Message-ID: <9cb5c760-6190-472a-b16b-5914f06698b0@suse.de>
Date: Fri, 11 Dec 2026 11:45:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
To: Chris Mason <mason@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Sagi Grimberg <sagi@grimberg.me>, Christoph Hellwig <hch@lst.de>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org
Cc: David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-4-mason@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261210192717.31744-4-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_024535_245215_A5CFBEF8 
X-CRM114-Status: GOOD (  32.21  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 8:43 PM, Chris Mason wrote:
> nvme-tcp corrupts data on disk if a send fails in the middle of a PDU.
> 
> A send can fail while the connection is still up, e.g. if kTLS can't
> allocate a record. nvme_tcp_try_send() then moves on to the next
> request, which the controller treats as the rest of the truncated PDU:
> 
>      nvme_tcp_try_send()             /* write */
>        nvme_tcp_try_send_data_pdu()  /* announces 64 KB of data */
>        nvme_tcp_try_send_data()      /* fails after 16 KB */
>        nvme_tcp_fail_request()
>      nvme_tcp_try_send()             /* next request */
>        nvme_tcp_try_send_cmd_pdu()   /* stored as the write's data */
> 
> The fix used here is to stop sending on that connection and start error
> recovery. Do the same if an H2CData PDU fails before its first byte,
> because the controller keeps waiting for that data.
> 
> New I/O waits for the next connection, so that it doesn't use up its
> retries. Error recovery can't start while the controller is connecting.
> If I/O is waiting then, the connect attempt fails after the I/O timeout,
> as if the controller had stopped responding. That delay is new for an
> unsent H2CData PDU. If no I/O is waiting, the next request on that queue
> fails and starts recovery.
> 
> Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>   drivers/nvme/host/tcp.c | 29 +++++++++++++++++++++++++++++
>   1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 4db4b8040c527..97a26a762b47d 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -163,6 +163,7 @@ struct nvme_tcp_queue {
>   	struct nvme_tcp_ctrl	*ctrl;
>   	unsigned long		flags;
>   	bool			rd_enabled;
> +	bool			wr_enabled;
>   
>   	bool			hdr_digest;
>   	bool			data_digest;
> @@ -1424,6 +1425,14 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
>   	}
>   	req = queue->request;
>   
> +	if (unlikely(!queue->wr_enabled)) {
> +		/* recovery can't start while connecting, so try again */
> +		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
> +		nvme_tcp_fail_request(req);
> +		nvme_tcp_done_send_req(queue);
> +		return -EPIPE;
> +	}
> +
>   	noreclaim_flag = memalloc_noreclaim_save();
>   	if (req->state == NVME_TCP_SEND_CMD_PDU) {
>   		ret = nvme_tcp_try_send_cmd_pdu(req);
> @@ -1453,6 +1462,16 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
>   	} else if (ret < 0) {
>   		dev_err(queue->ctrl->ctrl.device,
>   			"failed to send request %d\n", ret);
> +		/*
> +		 * If part of the request was sent, the controller waits for the
> +		 * rest and may take whatever follows for it, so send nothing
> +		 * more. On a closed connection, nothing can follow.
> +		 */
> +		if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
> +		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
> +			queue->wr_enabled = false;
> +		if (!queue->wr_enabled)
> +			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
>   		nvme_tcp_fail_request(queue->request);
>   		nvme_tcp_done_send_req(queue);
>   	}
Why is this gated with NVME_TCP_SEND_CMD_PDU?
Surely the same reasoning goes when we're trying to send the
command pdu?

> @@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
>   	int ret;
>   
>   	queue->rd_enabled = true;
> +	queue->wr_enabled = true;
>   	nvme_tcp_init_recv_ctx(queue);
>   	nvme_tcp_setup_sock_ops(queue);
>   
> @@ -3182,6 +3202,15 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
>   	bool queue_ready = test_bit(NVME_TCP_Q_LIVE, &queue->flags);
>   	blk_status_t ret;
>   
> +	/*
> +	 * If nothing more can be sent, I/O waits for the next connection. The
> +	 * rest fails in nvme_tcp_try_send(): a reset can wait for commands, and
> +	 * connecting for the I/O of a namespace that is being removed.
> +	 */
> +	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
> +	    !test_bit(NVME_NS_REMOVING, &ns->flags))
> +		queue_ready = false;
> +
>   	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
>   		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
>   
I don't get it. We can send request when NVME_NS_REMOVING is set?
Or did I read that wrong?

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

