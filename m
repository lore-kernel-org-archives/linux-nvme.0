Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C703A606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4CDwVBCj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHXmJ6Uj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=; b=4CDwVBCjwRPLTx
	So4UIzDtRsyZebi37OMbSzAEkEvcA82PqpFQNpT82LaNcvdmqM0Mtcbzk4Sl/COuBnRXkmnVIrV3f
	3NXqyNQ1pF27L76k+g2aZShkYB8Kl1hH73s7QmmdvX7kuZl4DI+UhPrHlr5LZ8aFDsrkBdPWpZUWR
	t+Sh1vFFbciGpKvLMC+gD80S4GtmvnkJadSSg+aMQ2ChWgkwZPjxArGvf08i32Vu1aeznXT4K4aHJ
	5f5Pbl64gaUQXflAK2kwLZaURAWdZ+3c8ce7yns8gug0KA1fjL6ZKgo6MYz/PHyrteXBbs/Ly5cRZ
	rwb3TsQtO34G7AnwKSqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3iu-00000001N2e-1Rv6;
	Fri, 11 Dec 2026 16:43:56 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3is-00000001N28-1bJE
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 16:43:55 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso5075915e9.0
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 08:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007432; x=1797612232; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=QHXmJ6UjHtyX4XZXon2cyPMVg4go66/2DzAe4xwDAKzB+LWdoigfardsSwGCh/lxP4
         ny81BTwLdMf87hWgUu4qsaYi0KXx9zF4t4b7iwnynTqNz8JyQxl6sY04t1yMjaQekss4
         3bvjGBaeJpPV6aYmQjw5ky/fl86gxO5hd8UMvUCr1arF5hO9TmeFwX6q6giK64503pqB
         6hNbjAoh8nHnX74nte4IhX6NKbGZowWMgmQqqAL6lO9O7vhhGYkYCYzl81dXXFNVR4sZ
         urSz7b0OxB2xUsIXZk8ZFzSmYKOTtZ1zGDSDIS8cjvgqDFkwcmtxBJzTrxf773cxcwGm
         clMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007432; x=1797612232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=km57+1xIVeUIAXqdwePzaEgVSyFn2x2BLD9IsJCtffE=;
        b=D8tRc1IWOBDIfBJ1M1HK//LOx//tuHWVuMGNLLkwaGBmj4emPDgrXzwnYqd2tdTG2n
         UGiQmtitJcILmOTI7/Szd8/OYQz5L90YqQSeYOyeVnMJtYbiYySMhKMsg5aYO+DIT4hl
         4DPuBKerypInLTIMCyJDnWtirLZ1devB/mid3FqvjB58EWEeSOGDyOVz9ZJI66e92SkG
         SDVp5rDBhtmE1wKUACx1ZVrTaCNdWOFT3ezEiNS7hqLf1Ypy4KOuBJh2vyf1ETUl69a3
         IDG8tstxnVCjapi5bSaFzNgBxba1Ya4fbsKX9UktrtHeNgwDJOYITbSW6l3U4NRyzSzM
         Jyug==
X-Forwarded-Encrypted: i=1; AL+hErHDH2+njW073nBVQanx5psvN/VfFCtjFR3uPQlzOfM/ElHlvttqlOg0v5K4mkBssVZ14OkrElfz1Bzg@lists.infradead.org
X-Gm-Message-State: APuU4Z8eQeORwwrna+7IOLeITXg0duqezHsc0zrp3ugURaDBjjprNkk1
	iQaSKNtuJDQUTib9q0ofqInwk0xLHxgzmiVdzHrYzQDupQ2KZQ883Vfp
X-Gm-Gg: AZFdTZeVqRL9p1L9sb+PaQQ4/DGcR7pIXx26mO3bqUlb8pkzhuuF3ohFl98R/Jmw+oP
	1eFMemFCe6F39R7jo5BnbAHZl3gnPNo8Rf8fNdrglrpse3vsgwF5Iu5wtoQ9GjSGL3fweYe8T4M
	YDo0JbUAp9jWrfhvVQYvd9FB4EXQF1DYT38qf13Os6D8wb7upYc6L5midhsHEkGCschV3E/ZKcE
	6ZTHaNLiS+LWqBZSUwc+YoxD8yoNMPsA0ErNohDw4xTlQRl1KLFaILdAksuOFZ9i8bUcNdxHBcN
	Yb8pSfLgPYOEFyF3EBN7ZY/LhvdlYk4hZSpsC3qi1nFYBnn3nYPy7zLAfQqy7LS8mwmmqNM0Nva
	0nDq5fchny1XwxcrQTDkK0n36jBPJCJguwTD61HHfc+tFr0gkSDu81636qmJ23GjxRYPWpVDq13
	4Rv3GZX9RUBZJin9+f+pNqQoBwfQMZDiXfmIt5FmUEO7Oz6GqLw/8T9YJhUqH3tsgtEiWRiHlnG
	2ytfSKeeYSBCrMdgsL+GxS+qbXcGxi96HT9hoPCxSHwahIj8NSRLkkYGzxytm+bPXnMgrT8zFzU
	LjVnw7g1bm9aiUBgj68fT1yV8dMEeuGQAKI2hgb9qXGBIHX0NPuRvgNlR3VTyV1Tmw==
X-Received: by 2002:a05:600c:4f95:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc2c80de06mr43559735e9.3.1797007432264;
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e65sm6738456f8f.17.2026.12.11.08.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:43:52 -0800 (PST)
Date: Fri, 11 Dec 2026 16:43:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Chris Mason" <mason@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Keith Busch" <kbusch@kernel.org>,
 "Sagi Grimberg" <sagi@grimberg.me>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand (Arm)"
 <david@kernel.org>, "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke"
 <hare@kernel.org>, linux-kernel@vger.kernel.org, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Message-ID: <20261211164350.26b2008b@pumpkin>
In-Reply-To: <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
References: <20261210192717.31744-1-mason@kernel.org>
	<20261210192717.31744-2-mason@kernel.org>
	<20261211064715.GC26950@lst.de>
	<bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_084354_446107_94B7EC2E 
X-CRM114-Status: GOOD (  25.57  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 10:00:13 -0500
"Chris Mason" <mason@kernel.org> wrote:

> On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> > On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:  
> >> nvme-tcp corrupts data on disk when writing a page that has reached the
> >> folio refcount limit.
> >> 
> >> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
> >> not the data:
> >> 
> >>     nvme_tcp_try_send()
> >>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
> >>       nvme_tcp_try_send_data()
> >>         tcp_sendmsg()
> >>           skb_splice_from_iter()    /* -EFAULT */
> >>       nvme_tcp_fail_request()
> >>   
> >  
> >>  		bvec_set_page(&bvec, page, len, offset);
> >>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
> >>  		ret = sock_sendmsg(queue->sock, &msg);
> >> +		if (unlikely(ret == -EFAULT && !copy)) {
> >> +			/* TCP can't take a page reference, so copy the data */
> >> +			copy = true;
> >> +			continue;  
> >
> > Meh.  We really need to fix this shit in the networking core.
> >
> > The callers literatelly do not give a f**k if the underlying code does
> > zero copy or not.  We just need a notification through say
> > kiocb->ki_complete when it's done.  This whole mess of networking core
> > randomly refusing operations for no good reason just creates masses of
> > boilerplate code and bugs in the callers.
> >
> > I guess until we get this sorted we'll have to live with a fix like
> > yours, but this really sucks and probably shows up in tons of other
> > callers as well.  
> 
> I'll do a search for similar problems and see if I can mock up a networking
> side fix.

I remember some other c**p being replicated from TCP that strongly tied the
callback for an skb being freed with zerocopy.
The latter requires the former, but isn't the only plausible reason.

David

> 
> -chris
> 


