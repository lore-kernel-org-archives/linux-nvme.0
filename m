Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133A3606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 11:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUsiPiDp;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HxT0mUN3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N829mr97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=; b=oUsiPiDpXxTFWP
	NuGZLq4O9K4BfAdvE6MmD/PEsc7dfVU/F9rSLkk7BgqzpEo9w4PYrkM9ykuSjQnfvDAHF2FgC3tCZ
	qrsVUw9MPsQscmnDVBIRA+cjjvCG0Oszc1RzKNCnV0KkAkhX+01ctnxZW+yn+ErfJ4PML4Gq770nP
	hZLXAslFH+/K8ZO0y+QCp3y1FEMVKqdcOJ0sc3QRvbbXQBZkWgw3Nvar6QvFPw1SOgGLWW+GG/fZx
	idHzNUGO1zr8VaUeMS0kSqUe1zZ4+v4chAUJPa3a4VgahCzHUlqJAUVjS9x7+7HWCH3p9i1OjlZYE
	WxcHhV0zzhmkIYN55H1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3oR-00000007F8V-1MHb;
	Mon, 14 Dec 2026 11:01:47 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3oP-00000007F83-1jsI
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 11:01:46 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5AEDA1FD73;
	Mon, 14 Dec 2026 11:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=HxT0mUN3xGPazN70DgZar94RShXIVjz9U73UBNhit0fxb0kLRXWbBrQRNUA1OW0oyGnEl6
	mzwbhFl3gE0GqvKz4B/C+D7G9a+7QzRB52zm2S3YvvaK7ZwsZhcjitEPDIhaGBd3ZMCnSD
	R3umCz8CcJMsibOh5P0TiZB5tKcBzlo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246103;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=N829mr97N87rFhygcAxOp1Bdn2wOR1qqbwnhi2QMNVIKbHFG/Hv7akFQQLYQ7koLW0a8Cv
	aq7vOQFlOupeWVDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=HxT0mUN3xGPazN70DgZar94RShXIVjz9U73UBNhit0fxb0kLRXWbBrQRNUA1OW0oyGnEl6
	mzwbhFl3gE0GqvKz4B/C+D7G9a+7QzRB52zm2S3YvvaK7ZwsZhcjitEPDIhaGBd3ZMCnSD
	R3umCz8CcJMsibOh5P0TiZB5tKcBzlo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246103;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6RjOR/JoJjnR3u5ZrtQM5dcuo4UnX7e4b2IFjjN3Qo=;
	b=N829mr97N87rFhygcAxOp1Bdn2wOR1qqbwnhi2QMNVIKbHFG/Hv7akFQQLYQ7koLW0a8Cv
	aq7vOQFlOupeWVDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1763713353;
	Mon, 14 Dec 2026 11:01:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R42YOJbMH2uWXAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:01:43 +0000
Message-ID: <7f8385c1-4ebf-45ef-b332-4d525716003b@suse.de>
Date: Mon, 14 Dec 2026 12:01:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: reject TCP ports with TREQ required and no TLS
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261212175854.36801-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261212175854.36801-1-bugs@stellman-greene.com>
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
X-CRM114-CacheID: sfid-20261214_030145_606796_8882BC6D 
X-CRM114-Status: GOOD (  22.94  )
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

On 12/12/26 6:58 PM, Andrew Stellman wrote:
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
> v2: Move the check after the request_module() block so a concurrent
> addr_trtype write can't get past it (reported by Sashiko AI review).
> v1: https://lore.kernel.org/all/20261212032433.8960-1-bugs@stellman-greene.com/
> 
> Tested on nvme-7.5 23d20e47c809: with a private 3-second delay, a
> concurrent addr_trtype write got past v1's check; v2 refused the link.
> 
> A reproducer is available on request.
> 
>   Documentation/ABI/stable/configfs-nvmet | 3 ++-
>   drivers/nvme/target/core.c              | 7 +++++++
>   2 files changed, 9 insertions(+), 1 deletion(-)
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
> index 4a8c1b989f5b..69f9037adea0 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -336,6 +336,13 @@ int nvmet_enable_port(struct nvmet_port *port)
>   		}
>   	}
>   
> +	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
> +	    nvmet_port_secure_channel_required(port) &&
> +	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
> +		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
> +		return -EINVAL;
> +	}
> +
>   	if (!try_module_get(ops->owner))
>   		return -EINVAL;
>   
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

