Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A113A606A684
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 14:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VjFRHchI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xkL4IeSa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YUCga7Yh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xkL4IeSa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YUCga7Yh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H690WEXXf6/gpeut38qy+9OcG1ZAbIbg22VLcHb9//g=; b=VjFRHchIm5/z7Z
	kX+/X3oj/FvJanNl7nVyAS5ItkroclZ8U3D3qTm8Bq1pd7S+cZtsMOiyROWx8FqppPzdYCwaITb0h
	Xp45wyOe2IkHyaMzvuPXZYNdbCJgM8VRqA1KhOw0Gki7avLWg/3Mrke7eoUcbmPTQKuWbL/o6RQlP
	zphhjUjP2CV46iQyFB5OPwERZ4oZ36u/xHS6lauG3rgOuRTlZHcVkkp2gHgzKqtW6qwa8sRbKo1lB
	uO48FvxUoOQXaEsT/KOnn7qkWujKj6ywFn8QX6L+VGJyUZxCSGfzIGfOSeGe4T6ti6KtBtYTBzTfJ
	RrjCsrYdNCpQb2fenR0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTq7-00000000VhR-18Vc;
	Fri, 04 Dec 2026 14:00:43 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTpd-00000000VbR-2XEw
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 14:00:42 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8636F1FC24;
	Fri,  4 Dec 2026 14:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H690WEXXf6/gpeut38qy+9OcG1ZAbIbg22VLcHb9//g=;
	b=xkL4IeSa3ODMyFOBIoV8aWF5PWv39mVYnoKhKA+9xP3x2ipYh0+DEnMwjSGbJ46X/KrkV5
	SS11gC9whf9E6ZbLMqpMd8yjipRj3SdooVSSffShyNkP3k5hw3ZXDCIs+jcbGL9/fwBUhA
	YtEeTIMCMkUFk3KSzll59NqjPg2dlBw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H690WEXXf6/gpeut38qy+9OcG1ZAbIbg22VLcHb9//g=;
	b=YUCga7YhnNpCZjx0vzAKyafq3TkNGXLSOett5Zm/rmvqgZIONwbTQgqtCjr4or0a7JvTvD
	0GEF6cIixVJ8q1Cg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796392811; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H690WEXXf6/gpeut38qy+9OcG1ZAbIbg22VLcHb9//g=;
	b=xkL4IeSa3ODMyFOBIoV8aWF5PWv39mVYnoKhKA+9xP3x2ipYh0+DEnMwjSGbJ46X/KrkV5
	SS11gC9whf9E6ZbLMqpMd8yjipRj3SdooVSSffShyNkP3k5hw3ZXDCIs+jcbGL9/fwBUhA
	YtEeTIMCMkUFk3KSzll59NqjPg2dlBw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796392811;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H690WEXXf6/gpeut38qy+9OcG1ZAbIbg22VLcHb9//g=;
	b=YUCga7YhnNpCZjx0vzAKyafq3TkNGXLSOett5Zm/rmvqgZIONwbTQgqtCjr4or0a7JvTvD
	0GEF6cIixVJ8q1Cg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4D5DD1352B;
	Fri,  4 Dec 2026 14:00:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 47bZCGvHEmuzKQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 04 Dec 2026 14:00:11 +0000
Message-ID: <f6f666c1-736a-49a7-af93-47321d7c0b6f@suse.de>
Date: Fri, 4 Dec 2026 15:00:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] nvmet: complete the passthru request after
 applying command effects
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-4-kanie@linux.alibaba.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261202115856.2235187-4-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_SEVEN(0.00)[8];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[alibaba.com:email,suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_060025_738129_B559557D 
X-CRM114-Status: GOOD (  25.96  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:58 PM, Guixin Liu wrote:
> nvmet_passthru_execute_cmd_work() completes the target request before
> applying the command effects. With the loop transport the nvmet_req is
> embedded in the host request's pdu, and completing it lets the submitter
> free that request, so the subsequent nvme_passthru_end() read of
> req->cmd is a use-after-free. Completing early also drops the passthru
> reference that keeps the backend controller alive across
> nvme_passthru_end().
> 
> Apply the effects before completing the target request. The backend
> request is still freed first, so it is idle before nvme_passthru_end()
> flushes scan_work and the reset deadlock does not return.
> 
> Fixes: bc8fb906b0ff9 ("nvme: handle effects after freeing the request")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
> 
> Reproduced in a QEMU/KVM guest with nvme-loop and nvmet passthru to a
> QEMU nvme backend. Identify Controller takes the passthru work path
> (use_workqueue) with non-zero command effects, so nvme_passthru_end()
> runs after nvmet_req_complete(). A TEST-ONLY msleep after completion
> (not part of this patch) widens the window.
> 
> Address tracking shows the host loop request, whose pdu embeds the
> nvmet_req, is freed by the submitter ~0.6ms after the completion wakes
> it, while the work reads req->cmd ~100ms later (stale opcode returned).
> This is a use-after-free. KASAN does not print a splat for this access
> in the test kernel (a known module-side detection gap, also seen
> elsewhere); the free/read ordering of the same object is the evidence.
> 
> Patched: the effects are applied and req->cmd is read before
> nvmet_req_complete(), so the request is still alive; the backend
> request is freed first to keep the reset deadlock fix intact.
> 
> Regression: identify and I/O over loop passthru work, and eight rounds
> of backend controller reset concurrent with passthru identify complete
> without deadlock or use-after-free.
> 
> Changes since v1:
> - Apply the effects before completing the target request instead of
>    snapshotting req->cmd onto the stack. This also keeps the passthru
>    reference alive across nvme_passthru_end(), avoiding a use-after-free
>    on the backend controller (Sashiko).
>   drivers/nvme/target/passthru.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
> index 2d1aeb84637c..26d16f4e0df2 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -253,11 +253,19 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
>   		status = NVME_SC_INTERNAL;
>   
>   	req->cqe->result = nvme_req(rq)->result;
> -	nvmet_req_complete(req, status);
>   	blk_mq_free_request(rq);
>   
> +	/*
> +	 * Apply the command effects before completing the target request:
> +	 * nvmet_req_complete() may free req (the loop transport embeds it in
> +	 * the host request pdu) and drops the passthru reference keeping ctrl
> +	 * alive. Free the backend request first so it is idle before
> +	 * nvme_passthru_end() flushes scan_work, or a concurrent reset of ctrl
> +	 * deadlocks.
> +	 */
>   	if (effects)
>   		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
> +	nvmet_req_complete(req, status);
>   }
>   
>   static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

