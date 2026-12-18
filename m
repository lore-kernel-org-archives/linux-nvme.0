Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596DD606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 07:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v7SETvT6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JrtIHpPXbTRLPXiQ3RvZe/rwx9fWiQGXaHNIF+6IKMs=; b=v7SETvT6TzhVUvn6GCXRzHyz1j
	PKanerKXMoIGjvRsFRci5BRTfuw9a9+A8QeoEn6A9zI65XMwcI1L+loS1/wJHiehbMAnAed+1FCER
	2/9pnUmyQPrpdCmcD+oKivo7FQWQAkgZcf51iHlUNWSUy/Gc4PGFb/Eu7B3pEGJxRjqsGRvACnTUE
	AiMTGRGTH9hRFxx5EX0RIiT3THoY84YhmZDu+jvTPVxlUyq1/9Rt7iyxFi/n8sHoGP1Eo8Ua4M1J2
	Ml6HZGrbLdeBBWqqN7EFVgD9SN6CbOoEAZsUmfe1sSHjfMhegvESbw0Y1MYu9PsJ3PvadrkYJv3Ar
	d1p2FJUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSnp-00000001VdV-46Qb;
	Fri, 18 Dec 2026 07:54:57 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSno-00000001Vd3-1DAF;
	Fri, 18 Dec 2026 07:54:56 +0000
Date: Thu, 17 Dec 2026 23:54:56 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v4 3/3] nvmet-rdma: handle commands of established queue
 outside the CM handler
Message-ID: <ayTm0IFBDYF0m1Up@infradead.org>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
 <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
 <sashiko-outbox-271896@kernel.org>
 <ayISQB_nkmoNkgNa@shinmob>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayISQB_nkmoNkgNa@shinmob>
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:55:55PM +0900, Shin'ichiro Kawasaki wrote:
> I think the change below will make the suggested improvement [*]. I confirmed
> that this change does not re-introduce the deadlock or the lockdep WARN that
> this patch addresses.
> 
> Said that, I'm not sure if the change should be folded-in. It adds another
> branch, and its performance gain does not look big enough: it is only for queue
> connections. Unless experts recommend it, I would like to keep this patch in the
> current form.

I'd prefer to take this change.  Queue establishment isn't exactly a a
fast path, so we might as well get this 110% correct.


