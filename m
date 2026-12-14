Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD073606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cd53ki7L;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=KcW7UPAL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BpPtSqEc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sAybNGUl;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=myyvppGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8vmRyynC4mNjxWCbn6rqaRaV1YDAIeqwe8Xx/iuxf/U=; b=Cd53ki7LgXHhtO
	qD4iVRqIFJZ5I/58SRugVpEp1iisXvojM1B4g94DHaXURLysujr+Q19MIgDqHqmsZpYMKhFwSeeG8
	v4RcrK8UHAQlZwEnYHTRp0x50e6G2EQIvjdPklnATo2BdsxIAW5bb9X58K6rH3z42reqxoJvlFWoo
	rUu0Pp/WmKdAqvDAi0tLQTJ954n2nYXmtaHpveZ1Oi3i0pBMlJ4mvzCq32m4xZo3nN9eJJLVRUQzU
	/G8TEtCly7ZKloWjvjPFi4qSJHYlbk5QtNREuAG8tkmb0WxAtHQLt39V98D5o4s3OLn8wo5Nbp3bS
	u2gWINBd5qi6YSxBg/bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6UE-00000007kZK-3VKk;
	Mon, 14 Dec 2026 13:53:06 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6UA-00000007kXk-1x1F
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 13:53:04 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 789862272A;
	Mon, 14 Dec 2026 13:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797256380; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8vmRyynC4mNjxWCbn6rqaRaV1YDAIeqwe8Xx/iuxf/U=;
	b=KcW7UPALk1DDIrB0KIjzko90hNyOC2uivj3whdSe//Y8ROw+GwRbqkeE1fA7m/cwxg7nFD
	M7tqP/znEs1DKao4ZcInVBqMeOZbsI5YHi9kpiQxMs0nsT3I80e2Y8HNKt3l5TdQgU+qP8
	RdCCWZasTLDHgDM+7wSjbB/SuGf6AtM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797256380;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8vmRyynC4mNjxWCbn6rqaRaV1YDAIeqwe8Xx/iuxf/U=;
	b=BpPtSqEctktywpqQSzpNzHIa6GlVQqvqBiNaSZcvzSKac43sA/Iuh3Ks+e/i77wUZ61c8s
	NBrSfxZqGdNDU5BA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797256377; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8vmRyynC4mNjxWCbn6rqaRaV1YDAIeqwe8Xx/iuxf/U=;
	b=sAybNGUlm/jshi/IrHOd897X+t39b0KzJg2huVaJ7HTfCpW9W+eF3sQ/S/VzC2g4HGneAL
	k2XK0oWYiX+BmQWr/jUtensHQ2p9Nj0VYfq1TuAyPlkFW6EdKWCowZ/nkrXl9sabTx+oQ/
	b6K5ig3lyABQslGGKX7McKMNPQjgVss=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797256377;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8vmRyynC4mNjxWCbn6rqaRaV1YDAIeqwe8Xx/iuxf/U=;
	b=myyvppGcBi4uVZXOHfap5zc6nbJTyXuiATbepJMqF36nTaVrMuUrWSEcEK3hyvcniXGyai
	MzeJRRcBXCm5uHDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 37FFE1344F;
	Mon, 14 Dec 2026 13:52:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3WGEBLn0H2tzFQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 13:52:57 +0000
Message-ID: <20e95ba7-ff3a-4fa2-bb8b-d47dc8964c7b@suse.de>
Date: Mon, 14 Dec 2026 14:52:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet-auth: keep PSK inputs until AUTH_Success2
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261211184452.74067-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261211184452.74067-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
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
X-CRM114-CacheID: sfid-20261214_055302_947368_2AE352C3 
X-CRM114-Status: GOOD (  20.70  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 7:44 PM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_execute_auth_receive() frees C1, C2 and the session key after
> AUTH_Success1, so nvmet_auth_insert_psk() fails with -EINVAL and no TLS
> PSK is generated when a host requests secure channel concatenation with
> bidirectional authentication. Keep them until AUTH_Success2 and free
> them in nvmet_auth_expired_work() if the transaction expires.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.
> 
> Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested with a host patched to request bidirectional concat: the
> -EINVAL is gone with the fix, but no TLS connection was completed.
> 
> A reproducer is available on request.
> 
>   drivers/nvme/target/fabrics-cmd-auth.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
> index 34c2e14d0bd9..5a212463b65f 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -29,6 +29,7 @@ static void nvmet_auth_expired_work(struct work_struct *work)
>   		 __func__, sq->ctrl->cntlid, sq->qid, sq->dhchap_tid);
>   	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
>   	sq->dhchap_tid = -1;
> +	nvmet_auth_sq_free(sq);
>   out_unlock:
>   	mutex_unlock(&sq->auth_lock);
>   }
> @@ -647,7 +648,8 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
>   	status = nvmet_copy_to_sgl(req, 0, d, al);
>   	kfree(d);
>   done:
> -	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
> +	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
> +	    !(ctrl->concat && req->sq->dhchap_s2))
>   		nvmet_auth_sq_free(req->sq);
>   	else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
>   		nvmet_auth_sq_free(req->sq);

Ah, _that_ was the problem.
I had wondered ...

Thanks for the fix!

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

