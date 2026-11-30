Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36066606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LkN/gdPS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq/pMsk/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eJ9CwrLX0Xu01fyCiaMURxv6Oqmwl24lj6Doo0EDgpA=; b=LkN/gdPSwpSf9CelBTchk0hvH3
	MbD1H9al38TuJs9nj9Qacmj2ZAGktu/jFg+hlIJC/FNKXKDt7eB1E7LkGnAFrXR8pcjIvWcqX2pyE
	5jSnmxFhFOWXyBuo+ccHVq0LMF7jUXV9dKrpIcQsb1CQXp5lN9UyGlN09DlmLNzmmNvLdONoiUdj7
	rksSHdXK3evnjCYgSc7GMvrxy14VMjpVsBLsAWdi7FAteKq7twaAIn1A9LrWZFwmmsZC29IhEt1Ft
	M87NquFgNMwRh0dGjvvp06MQrtwNv6Y8RB8b8LRczWX0Z6tz4ut3jPDOpWWWjwq8pgHYPU7oxjDSd
	77NFTgCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3sV-00000005CJB-2ACC;
	Mon, 30 Nov 2026 16:05:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ob-00000005AOZ-0s32
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:01:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F28E2440AA;
	Mon, 30 Nov 2026 16:01:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7282C1F00897;
	Mon, 30 Nov 2026 16:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054476;
	bh=eJ9CwrLX0Xu01fyCiaMURxv6Oqmwl24lj6Doo0EDgpA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pq/pMsk/YyTRwmrsfd13E8mx+wt+IQHQLQY7p4K6Jn2CNf8py70jJo0Bo7sqXwuFn
	 hZLD5qvuEyr1a8wJsn5TFY3v9GB5q6UkDRQQzYR1+2IC0AGIaGvZ4c20K4guZYfcDC
	 OjbmFH0CcKsY2H4t/Ci1rkGdDnLMfFxugiuebCVSPuEHISyMNrmNUFiLCITrflL+Up
	 dbdmbIXerJRXYK3IaxI/I4N09uiCg2lWryxiCL7qtbw5hNQgodSOu1EnpUdpd2LnWI
	 VgWyZG0+E7PWIID93+ktuw3N1px3zWpdUsZNb8rqndtUi92N247xoNhAcedxz6VN3z
	 FawKBsGfmOBxg==
Date: Mon, 30 Nov 2026 09:01:15 -0700
From: Keith Busch <kbusch@kernel.org>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: Erwan Velu <e.velu@criteo.com>, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme: honor the volatile write cache enable state
Message-ID: <aw2dy_pU3Hybg1Nf@kbusch-mbp>
References: <CAL2Jzuz1qFwLSA=iivp5qLCTL6-4rvKmvFzJbOQzjPu6j_7Y2A@mail.gmail.com>
 <atJeazM_rJ0uj3vt@kbusch-mbp>
 <CAL2Jzux8v6zCxfcdd=MY5n0zQMVSa-_8Lki9z-fz7bFShNf7vw@mail.gmail.com>
 <atJk_2FmzjUZYO_Z@kbusch-mbp>
 <f665dc3e-fc5c-4352-8e41-a46b7ae97946@criteo.com>
 <CAL2JzuwuZp0gg1D7wSn7cdgpnhotnuLP6YpPd-SrdVyqhkeiJw@mail.gmail.com>
 <atqZmctbU0siYmVX@kbusch-mbp>
 <7fec6534-9e57-4041-8699-72c5950c7e2a@criteo.com>
 <auId5RuBhMFGirJ1@kbusch-mbp>
 <CAL2JzuyZ9C0pGoBR6kBD1p7Hn8DOBVL_XEkENtNqNmad_GdTGg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL2JzuyZ9C0pGoBR6kBD1p7Hn8DOBVL_XEkENtNqNmad_GdTGg@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 11:07:41AM +0100, Erwan Velu wrote:
> Le mer. 28 oct. 2026 à 17:08, Keith Busch <kbusch@kernel.org> a écrit :
> [...]
> > > This patch is really about matching the spec and it would be probably a
> > > great positive impact for many stable users to benefit from this patch.
> >
> > There's just a gap with the multipath head: if you start up with WCE
> > cleared, then turn it on, the head isn't updated to indicate flush
> > limits. Let's get that fixed, then I'll queue this up.
> 
> Hey Keith,
> Any update on this additional patch you mentioned and status on mine ?
> Erwan,

Sorry for the confusion here. I was suggesting you spin up a new version
that doesn't have that gap rather than volunteer to write a separate
patch on top of it.

