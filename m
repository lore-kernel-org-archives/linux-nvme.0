Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1340606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 12:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/G7KloY;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm1 header.b=VZqTRwg4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=105lum6Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGuaEYEye0B0=; b=h/G7KloYrd2UPCs8dqINRb8oCW
	jK173gYSgqAdYq9wzoSLAjl0PWEYlXRJHW6p5HUjzlIgPN/n1ulHdScGU/JSkP84qsbAgrKRg3Ibp
	71ijz69Q/zCvKpvxB4JYt5ZWyY8y3c1rtx8mUp+Lm4rq/K7PjPhSY0CZD8abUyUDGu/EGAZ0PTVy3
	Q670daWeX9qPqJTYISmSrbgvjYHcjwo3WySs9od69mN7U0dE/QQGinDGe1hxugpnrdY0GzUn9ZOjP
	nWSfDxnb19D1+szHNmXhYV7Wdsbn4/E98xYTIbBkNrST6tNGEnNb9OIm7/iBqa4T16lXJABR/f2ZL
	d77oipHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1E-00000007mH1-0I4i;
	Tue, 01 Dec 2026 12:31:36 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN0z-00000007mCo-20oD
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:34 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id D0EC01380E55
	for <linux-nvme@lists.infradead.org>; Tue,  1 Dec 2026 07:31:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 07:31:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796128277; x=
	1796135477; bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGuaEYEye0B0=; b=V
	ZqTRwg4dIe98oTZTXROy4yElm/l2RCxTp2HH+FZvzJPv2Yzx6wP2CuCT+XUEEip2
	QC74mmasfoi0xVe/yTuncZ6J7nr9Y2qFZfjM46EKR094El30AaMdEB2oq+fYFrgE
	pnthQfbBUrf9T4PXXVbjxiFnGu5ng7GIHNtqiw7EudhNUDyz0d0mv4keSuM/lK00
	D1JLf5hXll3lOuAOwb63OuqD+nqRmW/hmX+PM6+Up2He02fliFMoo5LOPlsMMVsd
	ZMaDZSjfAjAuBaj3nZw3WMTG0eVdyNTBBwTvVZ3re3hMebsFcFF7ilWqlxgMfPbE
	aCblA/K210nfdKBaZzJdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796128277; x=1796135477; bh=mKpjYv855zpTKoJVZKahxP7KoZpRMUYCGua
	EYEye0B0=; b=105lum6ZpvfQs/Q+CZapYqGwl0QtmZeGJg/iaQgC7wXdHNN+dAb
	QLmNwL/GxO4M6yvbBVBwNxbALeWmbJ1qGu+40208+zrQVkgldKc5jVxWpTiAuSSg
	jEl5CMQLzQy959fSMOkGJvOmsPy7f7ucT+mx2/3c5rnB9cdWTdToz/XkcJdSpnMT
	2ErwdbrIDwLJvznqZ/u+DMQ2jkK3K5OMekzkGeyjoT1lDyN0+Jye8vNJ8k7Eae7a
	8JwoVnfrpuuuDiYEEtbvbbtxX8t3JwPV/YXEbjAsg7cnG++xlkwSOx5IDDPAGDws
	938DHmNolVNMiyzBu0eHD3t5nyHf5qsz4NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796128277; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:oEgL7gQd27jcznBx9kdczvc7CLxCB6BE/9HRw6ed54TTk6Z
	GcDyIlxiMKme8dSEvRv8157DGj1SFfv+KPUiEX84OAcWPEpe3Zvvp3kkl0Qt698f
	63szafCFk2TIfpKzVrq0XS/7ev/2IF/fROfDL/SyBirVwE2ArkI1mRyONDzSP2M9
	r1JI7XU6C1+FZot9T6GIKLzFkETYJLU+BVOJS61YOnGpBJw9Y0VEDWpFnpXYQRhk
	gX3LDBIbNY5uxD0FTzAag5Zne8eiFscVTsOQTc2WRA7LTPAXZXEg6GGUvJD9In3W
	4MVvkTsQHjAaHG9uphxaqPUp+fc8pqdOHBNMIAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9KYBCXogruwFMu+WiS6SwN07w3d+sRa3GLR+00WwwYM=:We2jSTTWhsa3UnWy2oyA3Vx2lOoyJeYa0bTssdwnqD8=;
X-ME-Sender: <xms:Fb4OayPcXe6aTyu6nQt5fcoj0hrGNo4HeU31BCcagKSevlDD2e4Q2A>
    <xme:Fb4Oayk0yzF6pzQ55BceBvZHcGMOo7BbhESjL15WG9MS7nq02lf0emSKJkCuJzGS3
    ZxznZfcpua4O6kJ9_a1od7sYjRb94VTvRas7c6R_c1ni4o4hfeJEzts>
X-ME-Received: <xmr:Fb4Oa9Xw787lYwL563mzQY6gdIfIRwJjRWmrM7ze40_MooWHGDp8b0N-WCE>
X-ME-Proxy-Cause: dmFkZTFtMMYSM3THGm5plAUDtQJmZKCxc7W8H0ITdaBhowHxYW8eWvF1zIo6sP4nikvFa2
    3drIbQ5+vvHwjvACEZu4BkR2JnK1PqjDgO7ogMp0C6huXDlxhmZosi5qY9SsvrVUbsMVrv
    vP1pSV6OLTSV8bfA7+gmPBi40uQdN7JlWflP+OsauBVXYMIG6y0EyfWeXPVMAwrTTFH2AP
    +3gNpk/pSaxQktVA/pRJnCtU/9dSYcXbpq83aoeles4FWRl/kMQ76AJUR/e3ZXL26gOBb9
    M3DWz/yFm7qEx/voJvoDpOIBISaYQG1kxm3wyGNmYHHz2iTWC09KeTI8g9xQPIArHAdsdL
    CQkYpiOZan5LkB6OuWiHadUDquXgUcz8Miq//umd8mnSthLDf1j6Qv7SsEbtalHZdeGyEj
    kBq8EeCISFNgBngBYrlYFCXFaSghbJcCi8izCVUK0XcpfVz+/Ks2NUSzEBUl4OHzZKxgMY
    TAq439qceab6rEKkbSg5rz+OfGSF6Ry5QOiY9H+zy2w9Gtdz3rSzCiRoi9SOSSE9WMYGhx
    0npa9gAHDzu9ghA6oMfqciJH4JoOz5rcJLGCICYbfB0+ZVQe88bHGmghoQGAhiejvFy0mK
    wVr2DcD8udmcxHCXrJ0hSFeyCVJH7nlOpzjrwgEyGGk4O7u2s7FhKxQeQ/1w
X-ME-Proxy: <xmx:Fb4Oa5KP9i4LYxj83XtL-7ovfRcTP7UVsn4AAaZOAg_SfmU_x7iq4g>
    <xmx:Fb4Oa5bpikjWvJPXrxkSk8CepDZU8Q3Qe-CJxbfa02dTMb5IcB_fyQ>
    <xmx:Fb4Oa1Qsmx1oECCcECbRUXBZgxH3gW_N-nRgkzfj8jkn6IfUN2NEyA>
    <xmx:Fb4Oa5hogRJ3AIuylUphWvahQswFnYGvRxyrTykYce8zbG-URiUsIg>
    <xmx:Fb4Oa5VQc8HcOOVNVDa7119sXYs3F4LBaB530UjUJs1PTOOGE1jUw7-J>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 07:31:16 -0500 (EST)
Date: Tue, 1 Dec 2026 13:31:14 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org,
	Alistair Francis <alistair.francis@wdc.com>,
	Martin Belanger <martin.belanger@dell.com>,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
Message-ID: <aw6-EhjhIh5TuHIt@krikkit>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit>
 <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043121_815136_1C6D6B6E 
X-CRM114-Status: GOOD (  46.40  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026-11-09, 07:14:01 -0500, Martin Belanger wrote:
> Hi Sabrina,
> 
> On 11/6/26 16:40, Sabrina Dubroca wrote:
> > I'm on a medical break so I won't be able to give this a proper review
> > for another week or two, but since it keeps landing in my inbox, I
> > want to make a comment.
> [...]
> > So this is kind of a "can we slow down until we agree that we
> > really want that?"
> 
> I am sorry to hear that. I hope you feel better soon. There is no
> hurry. I will not send a new version before we agree on the
> direction.

Thanks. I'm back now, I'm not fully caught up on everything but
getting there.


> >> kTLS does not currently handle TLS 1.3 KeyUpdate. It never sends a
> >> KeyUpdate.
> >
> > Because it isn't meant to handle any part of the handshake at all,
> > just the record layer.
> [...]
> > So what you're proposing is a very fundamental change to how kTLS
> > works, I'm not convinced we want to go this way.
> 
> KeyUpdate is a handshake message, but it changes only record layer
> state: the traffic key and the record sequence number. The new
> secret is one HKDF-Expand-Label of the current one. Nothing else from
> the handshake is needed.

"nothing else but change the keys" is already significant IMO, even if
recomputing them is quite simple.

> > If userspace libraries don't do the right thing, we can fix the
> > libraries.
> 
> I agree. The main users of this series are kernel consumers:
> NVMe/TCP (host and target) and sunrpc (client and nfsd). They have
> no user-space process above the socket. tlshd does the handshake,
> hands the keys to the kernel and exits.

Not a TLS expert (beyond what's in the kernel), but that feels wrong.

> > And that can't be handled with the existing handshake subsystem?
> 
> Not without new problems:
> 
> - A handshake daemon cannot write the KeyUpdate record to a kernel
>   socket. It has no file descriptor for it.

That sounds like something is missing in net/handshake.

> - NVMe/TCP sets sk_set_memalloc() on its sockets so that it can
>   write out pages under memory pressure. A daemon has no such
>   guarantee. With root or swap on NVMe/TCP, the daemon can wait for
>   a page-in from the queue that waits for the daemon. An upcall or a
>   reconnect every few minutes makes this deadlock possible every few
>   minutes.

Is swap on NVMe/TCP really a thing? This whole paragraph sounds
bonkers to me.

> - The traffic secrets must reach the kernel in any design. If each
>   consumer does the KeyUpdate itself, NVMe/TCP, nvmet-tcp, sunrpc,
>   nfsd and every future kTLS consumer need the same state machine.
>   In kTLS it is one implementation, which user-space applications
>   can use too.

I think almost all of it could be in net/handshake.

> >> the 2^24 limit can be reached in less than 10 minutes in many cases.
> >
> > My math says that's 28k records/second, it's a lot.
> 
> Storage traffic is different from HTTPS. The NVMe/TCP host sends one
> TLS record per command, and a 4 KiB read is a 72-byte record. The
> record count follows I/O operations, not bytes. 28k operations per
> second on one queue is normal for NVMe. I measured one queue reaching
> 2^24 records in about 80 seconds. Connections stay up as long as the

I know rekeys in 1.3 are pretty lightweight, but this feels kind of
silly.

> host does, so even at 1000 records per second the limit comes after
> about 4.7 hours.
> 
> Without KeyUpdate, the consumer must reconnect at the limit. For
> NVMe/TCP this tears down all queues of the controller, stops the I/O
> in flight and repeats every handshake. NVMe/TCP is storage for
> critical systems: databases for banking and stock trading, AI
> training data, and systems that hold personal data. These systems
> cannot reset their storage every few minutes.
> 
> > I'm not yet convinced this is a strong enough argument to justify
> > changing the model under which ktls operates
> 
> RFC 9846 4.7.3: after a KeyUpdate with update_requested, the receiver
> MUST send its own KeyUpdate "prior to sending its next Application
> Data record". If a sendmsg() or sendfile() is in progress on another
> thread, nothing above kTLS can stop it before its next record. kTLS
> checks before each record.

And the next paragraph says "oh well there may be some messages in
flight", so I don't understand what difference it makes to stop a few
records earlier.
"rekey ASAP" sure, anything else makes no sense to me.


[answering your new message here, since it arrived as I was finishing this:]
> The series is not only for kernel consumers. User-space libraries
> benefit as well.

Not much, since they can't rely on the new feature being present. So
they will still have to implement everything needed to handle rekeys
in userspace.

> A library above kTLS cannot count records
> precisely, because the kernel splits and merges the bytes it writes.

Yeah, you're not meant to do that, but you get getsockopt() and get
the recseq back.

> It also cannot place a KeyUpdate at an exact point in the record
> stream.

Why not?

> With the series, GnuTLS or OpenSSL can register the traffic
> secrets when they install the kTLS keys. The kernel then handles
> KeyUpdate in both directions, also for sendfile() and splice().
> Without the secrets, nothing changes.

Stealing handshake messages under a full TLS implementation's feet
doesn't seem right.

> If the direction is acceptable, I would like to post v7 before
> net-next closes for the 7.5 merge window. v7 drops TLS_TX_KEY_UPDATE
> and addresses the Sashiko findings on v6. If you still have doubts,
> I will wait for your review and not post v7.

I'm not convinced right now.

If we end up going further with this approach, please CC some crypto
folks on at least the first patch, so they can comment on that bit. At
least the maintainers of lib/crypto, maybe also Herbert Xu (crypto/).

-- 
Sabrina

