Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C964C606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 16:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xct4cfIS;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=KD/RZVVG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l1JkG7JR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=; b=xct4cfISCJls3J
	UiEIZG6PP4ixiShNJKnguwosNVj15ys2g5uuEMo1lcfW5xqMX/XyGLsYzIVTMkER4xiR6LNiGs3Mv
	BzBCJa3JeX0DNYw+yaR/JpOY3QxRG3wadfZdaWBVmfoMZWphReepPPDUHosfa4Hh0zqXsGa8q7u3w
	f6PLxRWfzphRnNCmOSU+Xmi1krM+Xkx5kkDD0GdaioeA2VLtbsRcm8kXpd1WdJyqbYQNYZMFBMdxc
	fXtIDI1hV5kyK7SbnW5lRtN9c8Uiu71WgJakgZa2O5rxetsMhzgv0sQM2+hSe4bGupFW5uleCx7K4
	+AJfbmimVVHZKuokICdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVtL-00000000tKY-0U3h;
	Fri, 04 Dec 2026 16:12:11 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVss-00000000tAN-23oJ
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 16:11:47 +0000
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 39B581D00175
	for <linux-nvme@lists.infradead.org>; Fri,  4 Dec 2026 11:11:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Fri, 04 Dec 2026 11:11:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796400680;
	 x=1796487080; bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=; b=
	KD/RZVVGdx4F/5yh9kgOQ/HFlGiGS4V8BPeSq0S1RvEwf1JNM7c8Mj6KT6rGDQ9D
	rd2F1pmd7fXOeHzHktlDYGS1qlrTYHAyVFXCx3UbC/V1dvAmhcAgdq7CQBTM1QWr
	tJOE1NPyTXNF4BuCcyPfvN91cJEpY1M95vWXIXP55ZKumw0kJuPEau2p1LNq5u/6
	MqjhOiuTsrAfP4Ald2wrxFNbg41/xc+gyA0e8mPG9VWN+8+i+VrsDTnd4vOX8eU8
	8opa8rMRKL8iqd2SwzBM7Dx9O2W92qFt26mUnvL0sxsAxBEwVNqbqgY0tgbCJwEu
	kfvVOCOwsOFaN+qXus+ebA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796400680; x=
	1796487080; bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=; b=l
	1JkG7JRiiOS24fOKbjxnUpF4ts+znUm8RJPZ9MCFFXu99fLMNU7Euwy6NkDbgG1W
	StWHunYH2mipAnDhP/JalcKmHA7iTR1H3Oi35aRt0xOSLE8M6GNzKCzQ7r+s7FZ5
	PafOfogCnEUCVXSUszuLhh7amVPWRAGZeJyOAlrrvATlbe/KhRdVfnFx/j8Y5Jfd
	yy2rzbe3ZX0s0bC6/Cihf6mzuN1QZtbAUV76muU8ThTesPzCD10KNPxCE4/BW8Gc
	EzrXKho3QEx7bwMxQRD/3tsHT/wiWZwn2Hx6mfzMtrnP5D45qOM/9IYmsjPvwsE0
	DNxwq2ImZBrkKFOWWABwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796400680; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:iQKhUZxrh2SzAXyyRpY6uQzW7oqelPO9L+0/uya4PMPNF5f
	cMxmGpdeOAM4PTixp/898G/dDgUhzURg2eGIBNxoX1VAiqT7dXfIf6ACvLtWwE8M
	FdUsfxcL/rgnCaqdi+yybhof9pwbOeSiTi/jeGZ8f9fswllrwiq8xGDJb59rzbM4
	3UBqINQcj5yzDZRMT1kJXQSNcyBSVvTTdeFauQu4Q688jGI5UjfH1kPJO58c5mLk
	v4r5hrRD/CwQJ+a8J2hX4hVxNEwhCTCBYybnwQbPwchugDgkTYpbWW634MIVeRc1
	QTcYDaokT7b7YTLgxj/W28rpWTN+tmmvF2De6TA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mIbi+gAKNoohwZmiOayOVGTrNEZ2vMEo/MExzYdg6TY=:lT3bSwT/9bkoQoPiUoI493wiIXXLDRU4HyhrL/OhFdk=;
X-ME-Sender: <xms:J-YSa1e0YmA0FiM2v7ZkmforIqptbVVul8HjUapBbX8lVX88kB0y1g>
    <xme:J-YSa5uSrs-890QPkC1I9wWj7-KhdrOEAz2QpkNNJ8cMxyW5ShFGbTv0pIK9uzavj
    orISm3x_BAlsFAebtvhR4mpgJ2KoTlW1l5-6RFQAUyplWZEiKO8>
X-ME-Received: <xmr:J-YSa8i42W5a4ouHcCVzPwzq_TJ6j_beDdK3iGNVfpMjqZVhk2FblXMwaRRkRg>
X-ME-Proxy-Cause: dmFkZTGZ56Bfp4LJi8+Kl1hBq9ozwrye0bO09P93qGHUiEI8LNQ7a2l/9Nhjdvy2pTekGc
    4VdK4z1390GkqTlyhJ1hbdHSJx4Wlo9YpD+5mQEI9n5JJVcxgmumKe5INzzlyAnMQ6T7Ho
    2rDxBhd+jqwLZX3aO89EHeUWLe4ZIFkrPS0KT8YkjOi15PoH/C1jqY0OwcEjW5LsHRuHfy
    yzlx7WhBp7wZeeEKZpJDl5KXjDnzu923kSnn/cCHn9WVHe2L6hJay0XE0POhEim+mBg8Sm
    ZAIWh3IFVrbnCq/LUvnAPX1xRkOv4NmwhqtLA/jW4PxEdvHa8lpr5Bgq0CSsTXhySciFWS
    cdxXzqtw+GTqpHEqQd1tjLYGDni1K4rUI+YSVGslzYJxsk/CR+tYqCcnpbk6uu5LusH0/j
    10x8LEUq8YhL7pVGyXD7EHTIty7AGdcs092aQdOdzPFObs8qfFzc9arkqv2pJS5eGt8RGu
    oRKNJCjvIn+tuijLY47S2Ek878CjeIRFxjfUNnMb2BK3TEPP09p7CE6au3DwjeAlMZ7YmS
    B3Ejz5UI4mMqB/aQpipKq6Tu4Ym8YCOsh/qHUxu3XsQlEHQBXZ/0lXm4btqfM6doKDC6PS
    A3s3zKPBxjKM1GEoc+ZIr4t/WElr0RVb8+CIxHL1kPXlV04VqwV0O+SPHivQ
X-ME-Proxy: <xmx:J-YSaxupwaR26b7xGisQYGasHG6mU6qspLMGtcpGa35JNGNcDtsXYQ>
    <xmx:J-YSa38lNe2Yh6vD8kwiI_Gsj-AFtF67Bzr9aYFy6PLPYWSypJibow>
    <xmx:J-YSa3YEKxA9N_6XwykEZUn8pVAzZnMBVjKOFfUv62VtryV9cF7LHA>
    <xmx:J-YSa9o3ksBCm2aJG2OEo_ws02016aWdWzggh8YlmuGrYvRl-RBm5Q>
    <xmx:KOYSa9WvVVnINB2o0sJM0JifyXDuZZl1nPU6uYymUc1VgnJyGHdycpIU>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 11:11:17 -0500 (EST)
Date: Fri, 4 Dec 2026 09:11:15 -0700
From: Alex Williamson <alex@shazbot.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Sagi
 Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261204091115.6a24dd76@shazbot.org>
In-Reply-To: <20261204082456.GA17602@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com>
	<20261204082456.GA17602@lst.de>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081143_472132_2CE40529 
X-CRM114-Status: GOOD (  16.60  )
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

On Fri, 4 Dec 2026 09:24:56 +0100
Christoph Hellwig <hch@lst.de> wrote:

> On Fri, Dec 04, 2026 at 01:52:03AM +0000, Josh Hilke wrote:
> > Add a VFIO selftest driver for NVMe controllers. It binds to any PCI
> > function with the NVMe PCI class code 01:08:02, so vfio_pci_driver_test
> > can run on the NVMe SSDs that are common in servers, and on the nvme
> > device that QEMU emulates.  
> 
> Err, what?  I really don't think the kernel tree is the place for
> userland nvme drivers.  Use one of the existing well-tested ones like
> SPDK to write your tests, please.

This is a device specific selftest driver, not a general purpose
userspace NVMe driver.  We're implementing low-level tests around
DMA memory copies and interrupt generation.  NVMe is an interesting
device for this as it has the potential to support p2p DMA and
migration.  It's also ubiquitous.

Full function drivers like SPDK do not provide this low level
granularity of testing.  We're trying to test the vfio interface, not
validate a full stack userspace driver.  Thanks,

Alex

