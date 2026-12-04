Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6A8606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 01:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpAbpc5h;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Wd5eJXxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Mime-Version:
	From:Cc:Date:Content-Transfer-Encoding:Content-Type:In-Reply-To:Subject:
	Message-Id:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TiZdgE5UFhCfueKChkuqJle+0qr6PChfg7w2st/G/B8=; b=HpAbpc5hs7GG6t
	Xpmm2ad4QqO7tKKzouf5Lt+N4J8lUv8iJQ9w1AstmL5emDhZTgomrumiL4bxCY0P17ND4nZHQcF3f
	HWNaESjodakpmrup0WQ8nsRzKdFLaZ2aYM2gmx5V53kpyUYiIDyjVCGqsLanDKv7X4LLg91JCxhbC
	oDsW6usN4ZPAMAEMVXGp1BXQLvlvsZZ+hWyxNmKQLfsmp8ywPcgTBsQ7g9X2lWThg6ptpz9qzfvub
	pA63Co312ovg/f5n8onvt1wfnVPxR6d3uXLiMjE69xRBf6P3Dgq5yRVkZJXxNjktMfXViuWO2gFaS
	gylYftIMQ5M4wRvYGz1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZI6B-0000000GL82-16Ch;
	Fri, 04 Dec 2026 01:28:31 +0000
Received: from va-1-111.ptr.blmpb.com ([209.127.230.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZI63-0000000GL5t-2QUU
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 01:28:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796347694; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TiZdgE5UFhCfueKChkuqJle+0qr6PChfg7w2st/G/B8=;
 b=Wd5eJXxETF6KVEdpKEfOqm+sG/8AdKoLCALw0D3H/epATEfkqpyso0/y1YWXZrr86JJXaY
 5a1GmakJ/fk9A3Dy4O0bkprNPDPCMjBzCSxtTnIXnoD3fNlJRSMvssnzbuF8I+DJ+LRa0Y
 sCDSbWHIL/gOZYTJuj5uk5bCVR5Nze892r/FJaonyc25n7wj6gWxBxjK6SA/BUzzO8r6Gf
 nERWiimeis0qYhLZTZkpNfzqFLEmgpq4W+bKZGijFomvf4rjo6JRkh4hucbCnXq/jKK4Is
 2r7W+ukPTanW3U0DO+ByusbhFDey53BDS5QQCGxSL0dMspjTNYN16hOCuilTzw==
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.2b7954a3.af28.4c2a.8f04.ec71b9fb00da@bytedance.com>
Subject: Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
In-Reply-To: <axGPT_fnLZ7VjT4Q@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:28:09 +0800
Cc: "Christoph Hellwig" <hch@lst.de>, "Keith Busch" <kbusch@meta.com>, 
	<linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, 
	<tglx@kernel.org>, <namjain@linux.microsoft.com>
From: "changfengnan" <changfengnan@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261013223543.395054-1-kbusch@meta.com> <16e8bc03-42c2-4bc8-bce9-dab49aad66b8@bytedance.com> <20261028150712.GA16374@lst.de> <auIRf1QATQjVDtkH@kbusch-mbp> <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.9ea1a2e5.340e.41d7.bbaa.69129ddcead9@bytedance.com> <8d42a690-79f7-4431-bffb-73decfc97dad@bytedance.com> <e5de8bb4-6605-47f0-98f0-d7246602e566@bytedance.com> <20261203080045.GB29002@lst.de> <c41a71ff-1011-4049-a674-25a083045266@bytedance.com>
	<axGPT_fnLZ7VjT4Q@kbusch-mbp>
X-Lms-Return-Path: <lba+16b12172c+ac6c37+lists.infradead.org+changfengnan@bytedance.com>
To: "Keith Busch" <kbusch@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_172823_964797_17E69734 
X-CRM114-Status: GOOD (  13.85  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> From: "Keith Busch"<kbusch@kernel.org>
> Date:=C2=A0 Thu, Dec 3, 2026, 23:48
> Subject:=C2=A0 Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
> To: "Fengnan"<changfengnan@bytedance.com>
> Cc: "Christoph Hellwig"<hch@lst.de>, "Keith Busch"<kbusch@meta.com>, <lin=
ux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, <tglx@kernel.org=
>, <namjain@linux.microsoft.com>
> On Thu, Dec 03, 2026 at 04:14:36PM +0800, Fengnan wrote:
> > For me, I hope Keith will choose a direction: DIM or non-DIM, and then
> > I=C2=B4ll move forward in that direction. DIM is fine with me, too.
>=C2=A0
> Sorry for the slow response on this.
>=C2=A0
> Let's forget DIM. The DIM one mostly worked around it rather than fully
> committed to using it. Maybe it could be made more flexible for this
> driver to use it, but let's not wait on that.
>=C2=A0
> I think we need to move the hybrid irq/poll handling into a generic
> library, so this isn't nvme-private. The idea is a timer-driven irq_poll
> helper. I have something on top of the disable_irq_noflush() series,
> with nvme-pci built on your non-DIM version. I'm just trying to reserve
> some test equipment to run it on right now, I'll post it once confirmed
> to be working.

Cool, then I'll wait for your new patch and do some test.

>=C2=A0

