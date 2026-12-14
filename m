Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F57D606A68C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 11:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cltWKe+q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jUOesS9s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RLr8Szve;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N7w1Ovau;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0VsWHTlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=; b=cltWKe+qA8TuF6
	oD+1UAgOdCSOsp6c7WdBHjoOwEKDt/MRTOutHxdhX9Uq6WEF+FNyScmxfh9/wPe9xsBBNz/IM4WsO
	C5eew3KRrFSlZjoxf8otZoxeKk2540CxtHkO99zMpvkYU7YoqH0aGH/qBNAQdYQGYirYXJ5l2Sgy3
	te01aM5efQ6XhNTo61wECblbHB+nNezlEYcGs047UxU1OOHxs9DRIshar9hOBxNYgy7mgBuEQtopy
	F3+S70Tm1/IoAmKXUDlc2f8wmVUgUNjrxKIaNVzZV3ViN6VLfxsp9ip7m5SpC2YM2d2nVXqPV4zuj
	n9vqFuWRC1EI50wTReqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3xa-00000007IXA-00Kh;
	Mon, 14 Dec 2026 11:11:14 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3xW-00000007IVe-2er6
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 11:11:13 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A24031FEED;
	Mon, 14 Dec 2026 11:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246668; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=jUOesS9sGvVjIWGJtFWdATlTXAwAEvxO2ne7tt2kQkfEcdhctK2LidQ0xN8WBkEgt5R8kD
	cYrTlEj/oqGCbQW3QJAAeSuGvlHDHCCIGIhk9kmIpFDJGk7S9PjcaCGOK8bOUyZ/D4sNvn
	OX1QBM9jes3qC20tbLPHU8qsU0slbUE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246668;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=RLr8SzvePySiYRQpw4t/KfyuRgY6IJ3BzzmqsMe0qgPUsYjTO2f+w61afHv+8GNpYJ457o
	LikBNiAeDAR98oBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246667; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=N7w1OvauZ26M/wznqTRqV8T5+cUUi9AN4zRF1XyorF0NplR3px3L+jQrPrzb1S55kYlxX2
	TklLhFSeq5n8G5zgv9Jpx8F+0tEzlnJWuh+M/oxW5x8hbmcFdgFNszoJakh8CRSgYjcUZf
	JnLYBBTI2xMQeaNvRGO8buqQ+q5r7Jo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246667;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r++wvU1ry6mZfvZPVJ8GnmOYuY6mmiVlSVjT84t/dt0=;
	b=0VsWHTlt2dm3sMYW1hcMW1dgbqAvYWe9ilCHeESmFmOIDQLVgrvTFm03cj871kl5QcrDsK
	SE0wA9JlXX9MPrCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6CB0913353;
	Mon, 14 Dec 2026 11:11:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4A4FEsvOH2ucZQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:11:07 +0000
Message-ID: <22ac8d46-01a0-435e-b9c7-7a578a1d2ede@suse.de>
Date: Mon, 14 Dec 2026 12:11:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212032433.8960-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212032433.8960-1-bugs@stellman-greene.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,stellman-greene.com:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031111_110832_280CC593 
X-CRM114-Status: GOOD (  21.52  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 4:24 AM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> It's possible for a TCP port's configuration to have TREQ set to
> required and SECTYPE set to none. nvmet_enable_port() accepts this
> configuration, leaving the port accepting plaintext connections even
> though discovery tells hosts that they need to use TLS. Have
> nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
> doesn't have TLS 1.3 configured.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: eb398812bd04 ("nvmet: Set 'TREQ' to 'required' when TLS is enabled")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: the port
> answered plaintext before the fix; linking failed with EINVAL after.
> 
> A reproducer is available on request.
> 
>   Documentation/ABI/stable/configfs-nvmet | 3 ++-
>   drivers/nvme/target/core.c              | 6 ++++++
>   2 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/stable/configfs-nvmet b/Documentation/ABI/stable/configfs-nvmet
> index 36b587404ee7..6c2aeebbb9c3 100644
> --- a/Documentation/ABI/stable/configfs-nvmet
> +++ b/Documentation/ABI/stable/configfs-nvmet
> @@ -26,7 +26,8 @@ Description:
>   		addr_treq: Shows or sets the transport security requirements.
>   		Accepted values: "not specified", "required",
>   		"not required". For TCP with TLS1.3, "not specified" is
> -		rejected.
> +		rejected. A TCP port with "required" needs TLS1.3 to be
> +		enabled.
>   
>   		All attributes require the port to be disabled before
>   		modification.
> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index e31d65228c11..88c032f85248 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -322,6 +322,12 @@ int nvmet_enable_port(struct nvmet_port *port)
>   
>   	if (port->disc_addr.trtype == NVMF_TRTYPE_MAX)
>   		return -EINVAL;
> +	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
> +	    nvmet_port_secure_channel_required(port) &&
> +	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
> +		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
> +		return -EINVAL;
> +	}
>   
>   	ops = nvmet_transports[port->disc_addr.trtype];
>   	if (!ops) {

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

