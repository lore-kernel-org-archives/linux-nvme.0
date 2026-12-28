Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29250606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 15:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbtWxD8Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhMPSjNM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TEOa1xZb3fbwOQ+5H3t85oE3s3A+l3veuf4Kx2pnWUQ=; b=QbtWxD8YFopr+7SyWZlq0VC36I
	/wIYcFe18fbyQ3jmkilZMi41XRGo2mbfvynkCA0xN2ye82SppIX8PKfIVJAaS46D6YlyPA+EdA7Uc
	DGEmfP2vQfS+vAqx1BZSuBGhdIopQEcKO/Mi5qRF05Cmzoax7WrVH55JBnrCiobNsvDEFBOnNb1Np
	Qsdc09YK9zcipQIhlRFnL728x3zLAE3wnv5XdxwnaRs1vuu7/Mqho1AhM6bcTSCsnYKYMzgLmLuuK
	mfQdSjFBWb7/kyAp5kFq7Hraz6VJyM/tUZ+MSVSvxGA0xHU9aqztEcXJGUq0YHIISLkV5dPE6k8vb
	KEtQQTUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD81-00000002XSW-0hWt;
	Mon, 28 Dec 2026 15:59:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiD7z-00000002XSQ-1OBt
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 15:59:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B04F74162B;
	Mon, 28 Dec 2026 15:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6CB1F000D9;
	Mon, 28 Dec 2026 15:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473554;
	bh=TEOa1xZb3fbwOQ+5H3t85oE3s3A+l3veuf4Kx2pnWUQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NhMPSjNM1R3XMpCIr7pFnLY4i2iCYlY8vDxTfOP/FQIRgGFbnZc0X0xgbR6AFKMNS
	 sBlg6843U5Qmo6inhuvqb08xXJJUCaWY/YPnVsMgd0ctRLTpl0gtDwyqi6/j28vDSp
	 vWRckH5PCnYFRxKFzTk6BsUfffkAGqzoy9+LUq9n3KMR6593acze8KQJuZY68U/2cW
	 2779rIjZTYhb2sVM2s9NMYvpYwUX7w4rAd8qjRLrwQxLuaXC5b+sWlz9LkwazrtUSV
	 lxUUbtChdlCWtOSgYzVbvzPAupuAciSbrWpJpWiqYDH8ydQTYVQSRmQFT/SV7eQugB
	 YC6jnxaKXs9hg==
Date: Mon, 28 Dec 2026 08:59:12 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>,
	"M. G." <matthias.g104@googlemail.com>,
	linux-nvme@lists.infradead.org, Christoph Hellwig <hch@lst.de>,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade
 G5 (2646:502a) since 7.4
Message-ID: <azKHUPuxkPwG0A8J@kbusch-mbp>
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
 <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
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

On Sun, Dec 27, 2026 at 04:00:50PM -0500, Laurence Oberman wrote:
> This looks like the same problem to me, and I agree with Peter that we
> should consider 512 byte alignment for everyone.

I think the vendor should fix their protocol non-compliance issues
instead. It's just not right for makers to keep getting this wrong, and
the 2M limit will just hit the same problem with the larger pool as you
pointed out.

In the meantime, we can add quirk entries as needed. I don't think we
should penalize devices that did this correctly by doubling the memory
pool allocations.

