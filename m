Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824D8606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 17:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l49wkbQh;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dbDk3Mur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=; b=l49wkbQhYFang4
	tL/5C6WK+upbJKH0vImIHOyM0dy+zQb6aKrRoE/mJ7JyCF86iQAcMzG4Z7Vws39m3vLP/irtdOHwe
	g62jWfAb1rokYj3b38lf5xWSe78iDKnaMpz3n+zDDh2wJDv4F8RmLcgsV+J5p97/Zto+YixySRPUS
	sSESj1PQZyZBdA8bha4+Qr7d9Uq/UEnbIoNXAGDLOuL1mGXeNMsr6BO8oy/DvI8xZMq6ktCiq5nkM
	mf6r8QFGKt/cCrIX+fIIrXUcZqL88e9Sns8SGkv1u6SvYi/33aPnDoRDUT3SIbu6wOsPCFeURhEvn
	IqFm8lYcrasYg14ZCmEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEhS-00000002fq7-1y1R;
	Mon, 28 Dec 2026 17:39:58 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEhQ-00000002fpk-0ZHv
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 17:39:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798479594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=;
	b=dbDk3MurY5yax0fP99kd0zbaS4j7eQtQT1Q5z+t0Iom07N9xVKJo2hgpdS6TthLhYByJND
	Pnu2KvtkBKXvKd0bpA9so5YwvYSEBquntpenwnKldvixkQZP235Na+MEk9gHS7Bnm/13Tx
	b+4yOw/uGKCwVxq0PNSqrFsxFxxGM/k=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-VmaVv0xeNhyk0f0C6OOpFw-1; Mon, 28 Dec 2026 17:39:52 +0000
X-MC-Unique: VmaVv0xeNhyk0f0C6OOpFw-1
X-Mimecast-MFC-AGG-ID: VmaVv0xeNhyk0f0C6OOpFw_1798479592
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56022179fdcso73287581cf.2
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 09:39:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479592; x=1799084392;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=;
        b=pgCgjIT8wn6dZwUwNyRoFlb/peeFlD9WyC8ru8cmWO0QvP17IhNpaBXs90vIz2PK9e
         vrh8/xbku0tjlnN3ne/bt6ts5DUmh6Ss8H37pMXBZ6L7xgoopsSjoYnSAkcZLi+BoRWB
         mfbJeB/vJjmT7z2hXxm1wc6Myam7429z6sBwJBt1Qzi+4wspbXZOQgC4gvpxdmvvHgZa
         0zj9T1hbGMV4FXLrHnypTWTLjCQ7/YG+IChIOLbfMgYlV3NcvToRrYnlNfzGewCAh2rV
         ylQU/wAcU3gVRVDZW+n+DS8WLEXF1sVQg5JVBfG3H0jShFGFz8gGQGtUSanXVwwkHKaX
         Pu7Q==
X-Forwarded-Encrypted: i=1; AL+hErF8hm04NOR+/MXvmbxV55pxJMi1DC9Tp6TaB6XH5RJY/rd1+dVjfYvauAvjbea1BeVfhYNtKLlr/aUv@lists.infradead.org
X-Gm-Message-State: AB4q+uEUrECnW77FiialqXc7gttIDQ3hIDlOqQzSPhiGYOqtbr6FK473
	UW0AKlmiG8OaDMd2QHOVOEz0P5Io4lME6CVWEhdBYMaTMRdAVPWWSSf/ALup0FdAQiWS1g5UpV6
	BpcsT20rx+ZDVE7D3g8/rJLKzuoHWto+BrwK6HCcDETU9TXNB5/DdsJUNXbHHvp78DBo0
X-Gm-Gg: AZFdTZfukzlTFUcKnI/LidhWUnp3tDvU3Is0fEhAWZq/fR5apjyoaNwAAMuHUQyfmKA
	EXSiZFx0ws9fIsbKWtYIFj6eG00CEe7zuPHo19CYDbDLsjee8oeNdb+XGkq6abIQd2Zj+CLOD1g
	ISHqlFBO571Z3BnLZeRwHaWdhwuuyKrFITRy8iZykin1FUF5H5sM7X3wYJaoT5sCMCd16JOy5nm
	G1SDzyT/QrR8muu2xkIC+gxl2nhTvyG9sMxE7fzfs4asTRL8dGBSPc3EyNSscKdEB9JXfO5ZgD5
	2zPJqU60x1OMXIQ/97vkthoitFvghhEXSvhB+dV2wpgEWdLjBdULQn2OrS7cBCXArcg1BHtrZCY
	mfVGH4+W2x5pZRQIro3n/mEGI2mOpb717Bsh87XXPXmQX0ux1sVmRjwEUsPPS+E9d+/jkZOSJ2P
	acD8iiRCD84J70vgLoi68d9Ho7veWMyuamjtEMfBfylUKlRlH6w5LYud7ficG9Vb/k2GFd/kFfy
	Qs3efOfLIN9/bnI/JumpYPJ6dLhZTUQ
X-Received: by 2002:a05:622a:a98d:10b0:560:1f7b:71cd with SMTP id d75a77b69052e-5608f49ad05mr264826821cf.72.1798479591606;
        Mon, 28 Dec 2026 09:39:51 -0800 (PST)
X-Received: by 2002:a05:622a:a98d:10b0:560:1f7b:71cd with SMTP id d75a77b69052e-5608f49ad05mr264826521cf.72.1798479591218;
        Mon, 28 Dec 2026 09:39:51 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm233618281cf.2.2026.12.28.09.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:39:50 -0800 (PST)
Message-ID: <d4432d58aef8a33119c31417dd07427b52bc8224.camel@redhat.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade
 G5 (2646:502a) since 7.4
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Peter Jung <ptr1337@cachyos.org>, "M. G."
 <matthias.g104@googlemail.com>, 	linux-nvme@lists.infradead.org, Christoph
 Hellwig <hch@lst.de>, 	regressions@lists.linux.dev
Date: Mon, 28 Dec 2026 12:39:49 -0500
In-Reply-To: <azKHUPuxkPwG0A8J@kbusch-mbp>
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
	 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
	 <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
	 <azKHUPuxkPwG0A8J@kbusch-mbp>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: roOCyIwLtd6af7nTdsRXACMxXZbzaUtAKnIhgcgA70o_1798479592
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_093956_245382_B42BC54C 
X-CRM114-Status: GOOD (  16.66  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-28 at 08:59 -0700, Keith Busch wrote:
> On Sun, Dec 27, 2026 at 04:00:50PM -0500, Laurence Oberman wrote:
> > This looks like the same problem to me, and I agree with Peter that
> > we
> > should consider 512 byte alignment for everyone.
>=20
> I think the vendor should fix their protocol non-compliance issues
> instead. It's just not right for makers to keep getting this wrong,
> and
> the 2M limit will just hit the same problem with the larger pool as
> you
> pointed out.
>=20
> In the meantime, we can add quirk entries as needed. I don't think we
> should penalize devices that did this correctly by doubling the
> memory
> pool allocations.

Hi Keith,

On Mon, Dec 28, 2026, Keith Busch wrote:
> In the meantime, we can add quirk entries as needed. I don't think we
> should penalize devices that did this correctly by doubling the
memory
> pool allocations.

That makes sense, I agree. Quirk entries it is, and the vendors should
fix their firmware.

One data point: I tested four Intel 660p (8086:f1a8, firmware 004C) on
7.4.0-rc1 with a read-only compare test, using 128k reads at a 512 byte
buffer offset so that the PRP list is full. About 2.4 million reads per
drive, no bad data and no faults logged, so I see no reason to add an
entry for those.

I will look at Peter's series.

Regards,
Laurence

