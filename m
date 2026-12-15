Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B035606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=034dUXe3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ANt8KtSD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QLq59k0q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=; b=034dUXe3Vygc5R8CrRo/TBU0Ga
	tHcrXlwzZnvuUuomIpo+uapDHdRgXRggok8qiGm9griPdKaE5+RMST7NwEyom1kh2WTDfjtmK0CmZ
	yHLjGFvybfuTcSwlzeKLWqpvvREBMuZE3gqRRP/V5T7ZOp9KPJOak6XqNyk1G6lmq640Scvwcvct6
	/HSOPQWa/RkyO3/a1Q0smYW1CjPWbAufy3O7Mgtawr3f7vhtm8/l1F4qvTBqzG2bGkA+OtJCYL+fz
	3Ga6Q18vMrjoNZcj6V4qdmhqxgFOROzDLQ/QTvyV63ruF8yCEWIu+ToBFEBjRKS2OJIkxhyW8Vanw
	AO2ao6cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQGl-0000000AHD2-46VX;
	Tue, 15 Dec 2026 11:00:31 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQGg-0000000AHBZ-2yPS
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 11:00:28 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 31F8522428;
	Tue, 15 Dec 2026 11:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332423; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=ANt8KtSD2ago+HE/aX6lt2ULm3IpTreGzz4+VIvW9PQ9S/VGgQaHAyTEuyrAzJwPqbS5HO
	CvsP8h50GC26B+FPi/MrzcWh++nYZIjxTJOPIGz7A8Jy/a+3LF3bgSiDVUS2+SRyGCufln
	g9DmrHiPg6qKWCPQX2V/HTlnUGgq6rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332423;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=QLq59k0qhWxvjZYwAnv72f52SfiOsbX1LcUikECwrKGe2/j3Mo3wuWXeYr3Jbt5iUiDpoA
	WPAIsyEMS9U+6zBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332423; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=ANt8KtSD2ago+HE/aX6lt2ULm3IpTreGzz4+VIvW9PQ9S/VGgQaHAyTEuyrAzJwPqbS5HO
	CvsP8h50GC26B+FPi/MrzcWh++nYZIjxTJOPIGz7A8Jy/a+3LF3bgSiDVUS2+SRyGCufln
	g9DmrHiPg6qKWCPQX2V/HTlnUGgq6rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332423;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hDwLlghLu+ob6dXMClkEP/+xQW4Qv8XRKzVWltdd7kY=;
	b=QLq59k0qhWxvjZYwAnv72f52SfiOsbX1LcUikECwrKGe2/j3Mo3wuWXeYr3Jbt5iUiDpoA
	WPAIsyEMS9U+6zBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1E0AB1344F;
	Tue, 15 Dec 2026 11:00:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cOOaAMYdIWvPBQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 11:00:22 +0000
Date: Tue, 15 Dec 2026 11:00:20 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chris Mason <mason@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org, 
	Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
Message-ID: <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
References: <20261211172730.32051-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030026_906187_B759BF39 
X-CRM114-Status: GOOD (  30.58  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:42:55PM -0500, Chris Mason wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 

The idea looks relatively sane, but:

> TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
> fails with -EFAULT, even though a copy would work. nvme-tcp then gives
> up in the middle of a PDU, and the target takes the next PDUs for the
> rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
> connection.
> 
> skb_splice_from_iter() has no socket to allocate from or wait on, so the

This read a bit confusing. Yes, skb_splice_from_iter() can't allocate. I'm
not sure you need to mention that.

> fix used here is to switch to TCP's existing copy path. Zerocopy TLS
> offload still gets the error, which it needs to limit its own page
> references.

Why?

> 
> nvme-tcp mishandles other send errors the same way, and that needs a
> separate fix.
> 
> Found by LLM code inspection, and confirmed with LLM generated
> reproducers on an unmodified kernel. Fixed by LLM, and tested with
> the reproducers and existing kernel selftests.

What is fixed? nvme-tcp still mishandles send errors, so that wasn't fixed.
Is there a separate bug? I assume not, or this would be Cc: stable?

> 
> Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> David Hildenbrand wanted to fail here instead of copying [1], but that was
> before nvme-tcp came up.  I posted fixes for nvme-tcp, and Christoph would
> rather have this part in the networking core [2].
> 
> UDP, KCM and AF_UNIX still fail at the limit.  Their callers only report
> the error, lose a datagram or stop using the socket, so I left them out
> of this fix.  skb_segment() can also still fail on pages that were
> already spliced.
> 
> [1] https://lore.kernel.org/all/8e4ac3be-8d0e-4846-9577-6c968ceab776@kernel.org/
> [2] https://lore.kernel.org/all/20261211064715.GC26950@lst.de/
> 
>  net/ipv4/tcp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef9..f4a0afa862ba9c 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1375,6 +1375,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
>  					tcp_mark_push(tp, skb);
>  					goto new_segment;
>  				}
> +				/* TLS offload needs the error to limit its own
> +				 * page references.
> +				 */
> +				if (err == -EFAULT &&
> +				    !(flags & MSG_SENDPAGE_DECRYPTED)) {

This is IMO too flimsy, perhaps MSG_ZEROCOPY_OR_FAIL (or some
less-horribly-named variant) would be good. At least internally.

We're also not falling back on any other zerocopy errors. What makes this
special?

Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
(or the inverse semantic, but I don't think it's useful to switch semantics
for userspace consumers of zerocopy)

-- 
Pedro

