Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E16606A682
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 10:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbRR+1od;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1o6GEX6H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V5GTPmJI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rI+xnh8z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Wh6egH6j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=; b=lbRR+1odNNYaGV
	VKpSczYfnp+3tWwr3l0dTIJsUlUr4wfbB8VPDZ0W65MSdHZ7T2MjN5W80LcIWo0efLhBPGuXSX2cI
	yKi2nUHeuME9fHw2oT++T+Wv8Vcq/N5l65ZAm7VNm3bo62FfQQoTBP6egYTFgvvFL/4M4v8jJbNWu
	PGEOKcSPF/jty2b1f03ltHpUxfa60VBAxtCjbbjVQLv3OG7BnlxKGMrI8ssa9BHerwtstfZbSAdZ6
	TtXTUe2QHwin9fivycO2M7wgPU3aLS3gfLEesjwQ0jVvmrXO1KSlTTm2NiXro10gvhAkJ7o5lNYdA
	KKTXO4xFDjgxy0KcDvrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUp6-00000001wwe-1GZr;
	Fri, 18 Dec 2026 10:04:24 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUp3-00000001wvk-2OB7
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 10:04:23 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 86F0E22465;
	Fri, 18 Dec 2026 10:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588259; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=1o6GEX6HV3ZOonW9RmnqdREsm+hUld+0xm8rDVF2vt2z5xr2kzBRph4DkadWUewVr7sDRh
	GFHlEzNpxWdNKTHItbXfhEmX5bGdYNT258Rd1bzr4ZtYjGiPO0ClbDxDbQ2wyP3pCPwZ9W
	Ktz8MWTsv1jpref5p3d0degXpPoz3l8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588259;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=V5GTPmJIh57QgDflMKJI72stzc5EgJEv7bhle/T3CpNQyfS8grpm9uT+YyS4yvKxti/nQ3
	5KTMj8OIfOwg/JAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797588258; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=rI+xnh8z3YtuKvWCvfX12nefX/izTWXqCXRf7FzkeVI0I++ucAAqcjVeTEl2oK6RyCONdN
	PgtQLOpPyznFKot4ZDv7M92RiwsuKfCkyWl+Jcorm1Oc9L6LpHF2MGzWMPULi4SJpVP+Hn
	rH6fqHh4JBmCmWBVJBVTojozZvB3/Ss=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797588258;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IO2ctAElCmOhwdRiYYBq2wLh+GViWcFwAyGiv1I0Ees=;
	b=Wh6egH6jL/yjQeW2tMrNyozb27doMSXEz/ZQEw1lYXjdHF9k8Es4JWo+fe/Wn/2r8VP1tr
	t0dONtTw8EsqjbCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42B521348F;
	Fri, 18 Dec 2026 10:04:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id toLuDCIFJWvEcwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 10:04:18 +0000
Message-ID: <0e29ee6b-daa1-4721-919d-c1684102a3cb@suse.de>
Date: Fri, 18 Dec 2026 11:04:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet-auth: generate a DH key pair for each transaction
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212175856.36822-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212175856.36822-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	RCPT_COUNT_SEVEN(0.00)[7];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[stellman-greene.com:email,imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020421_757641_1E0608E1 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-23.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 6:58 PM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_setup_dhgroup() generates a DH key pair when the controller is set
> up, so nvmet_auth_challenge() uses the same DH value for every
> authentication transaction on that controller. Generate a new key pair
> in nvmet_auth_challenge() for each Challenge and free it after
> nvmet_auth_ctrl_sesskey() derives the session key. This moves the cost
> of generating the key pair from controller setup to each Challenge.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nvme-7.5 23d20e47c809 (arm64 QEMU, KASAN, ffdhe2048): one DH
> value in a connect and two reauthentications before, three after.
> 
> A reproducer is available on request.
>   drivers/nvme/target/auth.c             | 134 +++++++++++++------------
>   drivers/nvme/target/fabrics-cmd-auth.c |  21 ++--
>   drivers/nvme/target/nvmet.h            |   8 +-
>   3 files changed, 87 insertions(+), 76 deletions(-)
> 
Hmm. Yeah, okay.

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

