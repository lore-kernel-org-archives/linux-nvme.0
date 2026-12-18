Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13935606A33E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 10:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YEkU0ygq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YD0BGSLu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xiw+DfF8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YD0BGSLu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xiw+DfF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VYHWOnoJpVJfCMnPT9HhHhaVy8uVr07PJ0gtXPXa2eg=; b=YEkU0ygqLlW9zy
	WREHHV9dwPln0KqOmpgyqu55R41T4BY3HEOrLLnLqm/OoNt4MNJzhdWJdeCXvpkppCsp4cLSdULYS
	ygxli0iNgEWgNjVJTNrAv1X92UONYeyHF/dw51Sjwu1rw6b9FiMUrF9L5h6F59QYYKARm8APVdtt7
	fcq2NAUQqpMQEpx4x1i2XLS8lNz9E+XyaLCK1hushiA3I+EZI9ha5LyOxVWnxRXrOWgXugK9v3hN9
	019bPiKGu/t9y1qy48b6hlr4Gj9WWR07UZsrJ7PseaDiKdYU0AHsEgguCWmoxKd91h7S99sYywuzo
	mcEB+EvfxaGEh6pjbmMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUmY-00000001wOq-2h6A;
	Fri, 18 Dec 2026 10:01:46 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUmF-00000001wLy-2qPc
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 10:01:44 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 08ADF21DAD;
	Fri, 18 Dec 2026 10:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588085; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYHWOnoJpVJfCMnPT9HhHhaVy8uVr07PJ0gtXPXa2eg=;
	b=YD0BGSLuNCHO7u+yq87dcLkQ8IILUwmqi/S5oGayjaapI3tHnqsOr/e0ldVfD8RcUmrmTb
	Jo+fQIKvBZ992FT1Ray+0pxHhD3WJLlimWwIPGeW5/wwRspVdL9dfUjllK1rmIwKALGNCE
	zAfDxQLqtlKMWlRc4kXbK6N+RucT0VU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588085;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYHWOnoJpVJfCMnPT9HhHhaVy8uVr07PJ0gtXPXa2eg=;
	b=xiw+DfF8x+GdX9MfCHFWsuOl2uZK4zKdtsnhCQg3ICTzTWbFrsezKgM4ApBp53Jw5q3d2z
	bQMypgn8JC68XDDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YD0BGSLu;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=xiw+DfF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588085; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYHWOnoJpVJfCMnPT9HhHhaVy8uVr07PJ0gtXPXa2eg=;
	b=YD0BGSLuNCHO7u+yq87dcLkQ8IILUwmqi/S5oGayjaapI3tHnqsOr/e0ldVfD8RcUmrmTb
	Jo+fQIKvBZ992FT1Ray+0pxHhD3WJLlimWwIPGeW5/wwRspVdL9dfUjllK1rmIwKALGNCE
	zAfDxQLqtlKMWlRc4kXbK6N+RucT0VU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588085;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VYHWOnoJpVJfCMnPT9HhHhaVy8uVr07PJ0gtXPXa2eg=;
	b=xiw+DfF8x+GdX9MfCHFWsuOl2uZK4zKdtsnhCQg3ICTzTWbFrsezKgM4ApBp53Jw5q3d2z
	bQMypgn8JC68XDDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B6E451348F;
	Fri, 18 Dec 2026 10:01:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4S2/J3QEJWsTcQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 10:01:24 +0000
Message-ID: <0d077e4b-3cea-4bba-be5a-0a788fe6f28e@suse.de>
Date: Fri, 18 Dec 2026 11:01:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] nvmet-auth: fix use-after-free and out-of-bounds
 read across queues
To: Lee Seong Hyeon <ihopenre@gmail.com>, linux-nvme@lists.infradead.org
Cc: hare@kernel.org, hch@lst.de, sagi@grimberg.me, kch@nvidia.com,
 linux-kernel@vger.kernel.org
References: <20261212154801.1981-1-ihopenre@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212154801.1981-1-ihopenre@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 08ADF21DAD
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:email,suse.de:dkim]
X-Spam-Level: 
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020137_967971_414D622F 
X-CRM114-Status: GOOD (  21.82  )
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

On 12/12/26 4:47 PM, Lee Seong Hyeon wrote:
> The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
> and are shared by all queues, but each queue processes AUTH_Send and
> AUTH_Receive on its own and sq->auth_lock is per queue.
> 
> 1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
>     while a Reply on another queue uses it (KASAN use-after-free read).
> 2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
>     its challenge for SHA-256 and replies with hl=64 after another queue
>     negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
>     32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).
> 
> Changes in v2 (patch 2 only, patch 1 is unchanged):
> - A hash change seen on Success2 now ends the transaction with Failure2.
>    v1 set Failure1 and returned success, so the host considered the queue
>    authenticated while the target kept waiting for a receive that never
>    comes (Sashiko).
> - nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
>    of the transaction instead of ctrl->shash_id, so that the host gets the
>    Failure1 instead of an "invalid field" error (Sashiko).
> - Dropped Hannes' Reviewed-by from patch 2 because of these changes.
> v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/
> 
> Tested in QEMU with KASAN over nvmet-tcp on 007722b8211f. Both reports
> are gone with the series. Both Sashiko cases were reproduced on v1 with
> a host that authenticates with a valid response on the admin queue,
> switches the hash from an I/O queue and then receives Success1 or sends
> Success2. On v1 that gives "invalid field" and a stalled transaction; on
> v2 the host gets Failure1 (hash unusable), and the controller is failed
> right after Success2. The in-kernel nvme-tcp host still connects with
> dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
> the namespace; a wrong secret is still rejected. W=1 is clean.
> 
> Not tested: lockdep, DH groups other than NULL, TLS, RDMA, FC and loop.
> 
> Both patches were found and drafted with the help of an AI coding
> assistant; this is stated in each commit message.
> 
> Lee Seong Hyeon (2):
>    nvmet-auth: serialize the controller authentication state
>    nvmet-auth: fail the transaction when the hash was changed
> 
>   drivers/nvme/target/auth.c             |  2 ++
>   drivers/nvme/target/core.c             |  3 ++
>   drivers/nvme/target/fabrics-cmd-auth.c | 41 ++++++++++++++++++++++++--
>   drivers/nvme/target/nvmet.h            |  3 ++
>   4 files changed, 47 insertions(+), 2 deletions(-)
> 
> 
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

Hmm. In principle, yes, but to my knowledge the nvme target only 
requests authentication on queue 0:

bool nvmet_check_auth_status(struct nvmet_req *req)
{
         if (req->sq->ctrl->host_key) {
                 if (req->sq->qid > 0)
                         return true;
                 if (!req->sq->authenticated)
                         return false;
         }
         return true;
}

So how do you get here?

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

