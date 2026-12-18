Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DE8606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 10:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ghLJB8q8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UtlYKV26;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LpjqITqQ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UtlYKV26;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LpjqITqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GUkY6JsktXa1I9LQQlnRuTNQX+lQG8B9nbMcTLF+5EE=; b=ghLJB8q8KOtj0M
	ghSZsO74+tpx73dU0o0uW1s2R3Aee9bkQZRzzFdogjz5b7+rpGQmRR+Lu4Q1K5bJS0c6ZVvjAElbh
	yJBr/k8kf0Fhmwhrgqx293mXJ5AR52KfXAiJwldNbCD8KkqOkXBGCioy1KLIZJxTF8NPoDMSj5GRc
	w0TXb8Ma8OKjGncX/yVBLwRQ2VqAl9GT/wzVQP92zV31OflI4+JmEvyblb8quOQKvAJvkRe4aV6NG
	AzBtRsu0jDhoopkkoZpE9vRnS3EXFEvDxy7OirgR9L9khR6qpF157A8gSLEhXnHiTGlWGGKNfReFu
	VjCQP8Nj2tRkQkOrr62A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqz-00000001xXx-3M93;
	Fri, 18 Dec 2026 10:06:21 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqj-00000001xPv-0AVd
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 10:06:07 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2E2AC1F74D;
	Fri, 18 Dec 2026 10:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588363; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GUkY6JsktXa1I9LQQlnRuTNQX+lQG8B9nbMcTLF+5EE=;
	b=UtlYKV26kM6DcLXe3eFfYHCoDgBe9LeE/e8efFrPDVfoDQseGW4tbw1AATYw3tvHdKlWy/
	BpiJ2sW5HLBYUOQPRBhM2uO2WCZEkI8H1uDOrAd+JIP8SDIsVxse0JXEfMToj9mpk9YKta
	PkvAZ18C8UP8+PFIDXGgzs6z/QKKEFk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588363;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GUkY6JsktXa1I9LQQlnRuTNQX+lQG8B9nbMcTLF+5EE=;
	b=LpjqITqQI2GFDv78cfsBn2ZJ2DkPcq2ETKreiYIVhOCe39UnobV+vd3RKN9FMWAvJakA/7
	RviVe+P2Do/rSTDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588363; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GUkY6JsktXa1I9LQQlnRuTNQX+lQG8B9nbMcTLF+5EE=;
	b=UtlYKV26kM6DcLXe3eFfYHCoDgBe9LeE/e8efFrPDVfoDQseGW4tbw1AATYw3tvHdKlWy/
	BpiJ2sW5HLBYUOQPRBhM2uO2WCZEkI8H1uDOrAd+JIP8SDIsVxse0JXEfMToj9mpk9YKta
	PkvAZ18C8UP8+PFIDXGgzs6z/QKKEFk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588363;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GUkY6JsktXa1I9LQQlnRuTNQX+lQG8B9nbMcTLF+5EE=;
	b=LpjqITqQI2GFDv78cfsBn2ZJ2DkPcq2ETKreiYIVhOCe39UnobV+vd3RKN9FMWAvJakA/7
	RviVe+P2Do/rSTDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0DE811348F;
	Fri, 18 Dec 2026 10:06:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6639AYsFJWtbdQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 10:06:03 +0000
Message-ID: <c1a82734-275d-4df4-9457-cb545514ce0b@suse.de>
Date: Fri, 18 Dec 2026 11:06:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] nvmet-auth: fix use-after-free and out-of-bounds
 read across queues
To: Lee Seong Hyeon <ihopenre@gmail.com>, linux-nvme@lists.infradead.org
Cc: hare@kernel.org, hch@lst.de, sagi@grimberg.me, kch@nvidia.com,
 linux-kernel@vger.kernel.org
References: <20261213013009.244493-1-ihopenre@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261213013009.244493-1-ihopenre@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_SEVEN(0.00)[7];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020605_295028_5BDBBBF7 
X-CRM114-Status: GOOD (  28.90  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 2:30 AM, Lee Seong Hyeon wrote:
> The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
> and are shared by all queues, but each queue processes AUTH_Send and
> AUTH_Receive on its own.
> 
> 1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
>     while a Reply on another queue uses it (KASAN use-after-free read).
> 2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
>     its challenge for SHA-256 and replies with hl=64 after another queue
>     negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
>     32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).
> 
> Changes in v4 (patch 2 only, patch 1 is unchanged):
> - Drop the hash check on Success2. nvmet_execute_auth_receive() frees C1,
>    C2 and the session key once Success1 has been sent, so Success2 reads
>    none of them and a hash change after Success1 must not end the
>    transaction. This reverts the Success2 part of the v2 change (Sashiko).
> - When building Success1 fails, move the queue to the Failure1 step so the
>    challenge values are freed and the controller is torn down, as on the
>    other Failure1 paths. Before, the queue stayed in the Success1 step
>    after the Failure1 was sent (Sashiko).
> - Not changed: Sashiko also suggested keeping the hash per queue instead
>    of in ctrl->shash_id. After this series a hash switch between Negotiate
>    and Challenge only gives the queue a Challenge for the current hash,
>    whose length matches its C1; nothing is read out of bounds. Moving the
>    hash into the queue changes how it is shared with secure concatenation,
>    so I left it for a separate change if that is preferred.
> - Retested modes 1, 3, 4 and 5 of the reproducer with KASAN and lockdep
>    (results below). The Success1 failure path is not
>    reached by the reproducer, which cannot build a valid Reply.
> v3: https://lore.kernel.org/linux-nvme/20261212190417.45849-1-ihopenre@gmail.com/
> 
> Changes in v3 (patch 1 only, patch 2 is unchanged):
> - Removed sq->auth_lock. In v2 it was only ever held around
>    ctrl->auth_lock, so it protected nothing on its own. The transaction
>    expiry work, its only other user, now takes ctrl->auth_lock through
>    sq->ctrl. sq->ctrl is valid there because the work is only armed by an
>    authentication command and nvmet_sq_destroy() cancels it with
>    cancel_delayed_work_sync() before it drops the controller reference.
>    No caller of nvmet_sq_destroy() holds ctrl->auth_lock (Sashiko).
> - Dropped Hannes' Reviewed-by from patch 1 because of this change.
> v2: https://lore.kernel.org/linux-nvme/20261212154801.1981-1-ihopenre@gmail.com/
> 
> Changes in v2 (patch 2 only):
> - A hash change seen on Success2 ends the transaction with Failure2
>    instead of setting Failure1 and returning success (Sashiko).
> - nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
>    of the transaction instead of ctrl->shash_id (Sashiko).
> v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/
> 
> Tested (v3) in QEMU with KASAN and lockdep (CONFIG_PROVE_LOCKING) over
> nvmet-tcp on 007722b8211f. Both KASAN reports from the reproducer are
> gone with the series. The in-kernel nvme-tcp host still connects with
> dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
> the namespace; a wrong secret is still rejected. lockdep reported
> nothing in these runs. W=1 is clean.
> 
> Tested (v4) the same way with KASAN and lockdep: no report in modes 1
> and 3 of the reproducer, the in-kernel host authenticates with and
> without bidirectional authentication (so Success1 with C2 and Success2
> are exercised) and reads and writes the namespace, a wrong secret is
> rejected. W=1 is clean.
> 
> Not tested on v3: the expiry work itself (its timeout did not fire in
> these runs, so lockdep has not seen it take ctrl->auth_lock), the two
> Success1/Success2 cases from v2 (patch 2 is unchanged), DH groups other
> than NULL, TLS, RDMA, FC and loop.
> 
> Both patches were found and drafted with the help of an AI coding
> assistant; this is stated in each commit message.
> 
> 
> Lee Seong Hyeon (2):
>    nvmet-auth: serialize the controller authentication state
>    nvmet-auth: fail the transaction when the hash was changed
> 
>   drivers/nvme/target/auth.c             |  2 ++
>   drivers/nvme/target/core.c             |  3 ++
>   drivers/nvme/target/fabrics-cmd-auth.c | 50 ++++++++++++++++++++------
>   drivers/nvme/target/nvmet.h            |  4 ++-
>   4 files changed, 47 insertions(+), 12 deletions(-)
> 
Please hold off with this patchset, as the key lifetime will be
changed with my upcoming rework to use 'struct key'.
Can you re-evaluate your concerns on top of the patchset
'nvme-auth: switch to use kernel keyring'?

Thanks.

Cheers,

Hannes

-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

