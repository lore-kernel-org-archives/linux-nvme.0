Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1BC606A322
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 20:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yvvjTzz0;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=gqjfhBqP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p3mnGqkP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sfoTdBx7crHx4uwbnBDsfKtdw2Cw3BKa2Z7CwSSEBTY=; b=yvvjTzz0UQz9WA
	6PGjL0Uz8SU/bnlzt284ITNC0C8hqbXkyo9KI62GLNfrDFtz69+ixhRFiiv+tjfLLWcvf7ErC3eaF
	yWWLKA++eGB3Rf3OqEWFubXQUr+tRitohkd4GPkqSVDrSyqxDa578BwXNS2aw1x3/QF3Pm09WZetp
	XTclimlzPcTUznC+faF28lYjjoh7rHJg9WMwdOyjJHKU7yc+tjzuCAWLpZUGivPdSkIIzg2A87Am/
	H3eQ+pPN8H48StbZ2fZxVjpI2xL89a8Ri7cqfQ1O4nXWR7n/HsLWMYCty9AavZDVQGb7E8fv/+LHc
	vegE1yZUUSJ2Mib5GdfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYw1-0000000BXcr-34Sn;
	Tue, 15 Dec 2026 20:15:41 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYvx-0000000BXcU-3s3d
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 20:15:39 +0000
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id 56F561D00087
	for <linux-nvme@lists.infradead.org>; Tue, 15 Dec 2026 15:15:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Tue, 15 Dec 2026 15:15:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797365733;
	 x=1797452133; bh=sfoTdBx7crHx4uwbnBDsfKtdw2Cw3BKa2Z7CwSSEBTY=; b=
	gqjfhBqPW9rTq6+ErYQqBPknNjuYrjHhMcYMY9l7dB1l2x6I3ug/wza5jTFpol9j
	HPXv5JKO8D5Ef/Rf1FeP5GUPxRMSHBun4Cv8EOHXx8SXZKHQTnSMvDbIEfwD5U4s
	Tnoiewm/pOKh2vzi49gzTBq212CS3JcUDOqZUFhnt0eLqVKPYq41XQv85JO2S43c
	VCElI8fSDarIdQjmRlw4WnF9DS6LDrhk/DpwOgdj0Z11hySl52f67+LaWUhR1y7f
	yz9DCRLZsIzjnKUJn6td3twaahMsaf/0inhpxZq2KEHgIBjsmSHbhVLMB2CmZ64z
	b3941sP466A72p9RmBbraA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797365733; x=
	1797452133; bh=sfoTdBx7crHx4uwbnBDsfKtdw2Cw3BKa2Z7CwSSEBTY=; b=p
	3mnGqkPuZkUuR4N8URE8sAAm4Bk6PxCH1qkfiQqU7Pkmo2pehikZ60khZtrAtLjR
	JU9rZVPOd7uf3VfWYUJS5mOMTkIGJ/6JwwYvvh7+Yi6fFBeXXQmPgPgk2/xF8zur
	WqVZ/Kc3EMzfIP2lPG4Ruh0NtcXSU0cPU5Pm+qr1mrUzqinmpYI+H4onWmSXZC6r
	YyfKzNK9jD7MTFuNjXZuihzc2amPG9FlXGkGVsIxz8RIBbG39JZ7HO8ohnMWo8vt
	NXkChow4BLeIfVOayYPxRLmvR92l2m6H8rXR3n+1flDYKl/NoppZbVaCl+uvt8h5
	rO2W297gl3tQVxvaPEXIw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797365733; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:bGiWwh+X8rGXjZj9QomfqBkwYtRUu8YC++e780CWqjBS5o7
	sjuTbt31ackaHRGKu6kMSFej6/7p8o+Z15vuoXZIMVxLwPTrftmMscrrAmfWVMvp
	kxSZ2iXPrQZhUpJcNPahpQeEAW4m4Qafnt8NWvQTmVOrt9cKguNUF10buh8R/UX7
	qBmHntRr+9diRRkK0LDL7Bg3CrR+sRYIZ8kq7OWRavCK7QxQHmZELofW5TT80345
	CCH/9u7xmgY/ICUldud95Hi6mc8JTvFe4zm3itvejgtfHvsCVTs23MvM80wBqNS9
	Rkc0WmwcZLeuRVBKdcBNVbDj9Hg7u9tbwo8b5NQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UHVhRMFQNFnV/6LNX53POWreJzdGHHIcukuvhAOm2YQ=:yxxY+o8w1fJCqvAs7Z3WY/add0TDovnkYXPapgsICTY=;
X-ME-Sender: <xms:5J8ha2GgFNbVXhnqUdEoPQZZnN_X3KuVPYzH2X3Gwqpn1to7X4VAjQ>
    <xme:5J8ha90OuQs9392__qsk82UMu1w6Nrq5Psqu0H2vtardxWT3mr7XxrMceXiR1oF7Y
    y5spdkyDNyZCBJU1lyPUy_ZBrXvvbWk8CiapoxLsyoiFUnkU_zC6UI>
X-ME-Received: <xmr:5J8ha-LsyzMfYX5jFYaxqHpVY6nLkJLfPreJezMkq17z9XVfYbNG1vOdOvDK_Q>
X-ME-Proxy-Cause: dmFkZTGVNQu2bUPlCZRqghHzqMJE7A33f1YGkX2oMKP5TQ7qqXGx8J6NfurCwyqvGl4ET2
    Q3jrzejLdi9nioriFnbzJWSn9rc4KwopL4zZGLh9QBNZPclF2ktqfNUdFO3pK15ztYBdGY
    CyidF3+PcPop2owsrGghZFl+0/kF1ivgV8lksW+iMEimzBFpwybDZs5MpGQM1us8ztUrhY
    COiWTZMOMtQK2KmxhWXKpO6L41psu8HBgLTVFBmE6XbY7dwsmjtC/3C6UZm3GZRma6i0lI
    iuW0vEJVBYzCqXJaT0RJOFP2OJTLi5LMPovNaNeQrh1C8D9UqfGvIw8WOJMaJxa2yyRKG3
    OLOYdnEDS+WcxVn5dCv3sUrb/G++hgKBYboEH+TKuEy0hvjf/weUeiep/E4vfigF9sefBQ
    zh6oqrjJkC6bGVMuphpiAFAgkAaBToqlm8qAC2TRPSWQd4OU6SNBP8RU8Tjh7qsWsbFrYk
    z1KBiVR0lT5l5G9p/sJKuToipceZIklE9hGqw+5x8Odcnnq3Udz6tHxSAM4rL3TG4U6meR
    358Tysv5qlQi3oZosNAC0QvlLYjIq80vMwlOGK0OM7vIk7J4jDuWjLP4OS/wNO+DUgMIBh
    wnkn/OcnCmIK3xtliSIDCGo/PadLIUjgSOBeuzAm4P3N8aBM62WvO+iAyCPw
X-ME-Proxy: <xmx:5J8hay00qa7ZS2GTah6oOJ1nCSt7r_uBsD3xz2HqkbGLE4zr49tJ9w>
    <xmx:5J8haymIVfx7NVt6Y1XyixxvU7nN4MR3J2hY3jna3GhpS83ewe_u1w>
    <xmx:5J8ha9jCUfoQz_fQRgRPpN4kfzoleN2XGqSmnQFwdo57bEMfS02ggg>
    <xmx:5J8ha5RTdcAvBae6lblVhe4W_5GqjausjX-DvLg3gLq1ZZjrQvOUgw>
    <xmx:5Z8ha9-c_Ag2oZATcvd-lr3qWHxNJXPBkyh4IWLRyNwY-4aw3vhp_IDj>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 15:15:31 -0500 (EST)
Date: Tue, 15 Dec 2026 13:15:28 -0700
From: Alex Williamson <alex@shazbot.org>
To: Christoph Hellwig <hch@lst.de>
Cc: David Matlack <dmatlack@google.com>, Jens Axboe <axboe@kernel.dk>, Josh
 Hilke <jrhilke@google.com>, Keith Busch <kbusch@kernel.org>, Sagi Grimberg
 <sagi@grimberg.me>, linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261215131528.1c2ac29f@shazbot.org>
In-Reply-To: <20261214072131.GA8257@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com>
	<20261204082456.GA17602@lst.de>
	<20261204091115.6a24dd76@shazbot.org>
	<20261211161142.GA26447@lst.de>
	<DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
	<1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
	<DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
	<20261214072131.GA8257@lst.de>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_121538_294077_7917767C 
X-CRM114-Status: GOOD (  18.84  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 08:21:31 +0100
Christoph Hellwig <hch@lst.de> wrote:

> On Fri, Dec 11, 2026 at 11:06:17AM -0800, David Matlack wrote:
> > NVMe is a standard PCIe device that is present on almost every modern
> > server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
> > Without it, most bare-metal machines, especially AMD and ARM64 hosts
> > without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
> > or KVM's irq_test at all.  
> 
> The kernel tree is still not the right place for this.

If I'm not mistaken, kselftest exists to provide unit and regression
testing of kernel internals and uAPI interfaces.  That's all this is.

The driver here stops at the minimum necessary to issue DMAs and
interrupts.  Nobody is trying to make a userspace NVMe stack with this
driver.  The device is simply the means to exercise the uAPI
functionality, with real DMA and real interrupts.

Until recently, testing vfio-pci had relied on having physical systems
and specific hardware to exercise each interface.  Even with such
hardware available, this has been historically restricted to broad
functional testing through things like SPDK, DPKD, and QEMU.

These vfio-pci selftests have unlocked unit testing, where we can
sequence specific scenarios with real hardware, scenarios that have been
troublesome in the past.  The igb driver further unlocked that we can
perform that sort of unit testing in a VM, removing the requirement for
specific physical hardware.  The NVMe driver here continues along that
path.  The physical device is even more ubiquitous than igb, there are
emulation models available, and eventually it will likely allow us to
test p2p DMA and migration interfaces.

This driver would (and should) be better characterized as "a vfio-pci
selftest driver for NVMe devices", rather than "an NVMe driver".  The
description and purpose need to make that clear in the commit log.

There's a proposal here to link an nvme header from the NVMe subsystem;
that can be dropped if it's an imposition.  Otherwise, I don't see how
this selftest driver infringes on or contends with the NVMe subsystem in
any way.  From my perspective as maintainer of the vfio subsystem, it
provides a useful and desirable mechanism for generating specific
responses from the device for unit testing.  It just happens to be an
NVMe device.

If there's a line between an acceptable kselftest and what we're trying
to do here that I'm not seeing, please identify it precisely.  Thanks,

Alex

