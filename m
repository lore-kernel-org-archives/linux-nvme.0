Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44A4606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 18:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TynbIB5y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZ8Z4sTt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qMgvYKiFMKBO0ybFJ/xf+R40tFLnnGr+D8IDPiVEggo=; b=TynbIB5yT0u0zy07iu3SdHv4G4
	ERiwmwNIObA2Pe76NwmmrK0fwPGxFE4ki5ZEJDaCOdNYt1KVAjq6xchTS1d9641OnCuTqZPt+U7Ej
	GZ8V6e/MqxpnYYP8OfHJPuxlhOy/j8SyDqw5oLeQ4b/lM4tovheE9o0nr9N0tLRMMWo5I02RWktBE
	8jYjEUcYPF9gaeVeLrSfRmQcadZgbB+FQ0iP7pxkhyWDYtKmv+b9dU5ApD7zG8atBPEB8iIyGobDK
	DA0TKboAttWg9kldeTrU1spYLZllI7/uTEC8JJNzXN2PYHxCoMSgxOTODTEjU9XsWl6eOlj2TBHxL
	xyEhfkcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRi5-00000003PTB-3Duw;
	Sat, 12 Dec 2026 18:20:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRi4-00000003PT5-1f2q
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 18:20:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E35161B40;
	Sat, 12 Dec 2026 18:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063141F00936;
	Sat, 12 Dec 2026 18:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099639;
	bh=qMgvYKiFMKBO0ybFJ/xf+R40tFLnnGr+D8IDPiVEggo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cZ8Z4sTtmpR1dVhsNN5RlkVpmih0dWaxNn8WyThgWXcW9dMgyzCIvJvxM5bGa4Vcz
	 ij2G5ODJJLACfu3N6KVaojnxtduVmKWYisPQ9kmAJP22opJ5QRQM+jv/bHyP1nnpCC
	 +1kwTekiZ8wis0LTHJtzZxloBKlgd8ABERGqvc6GsbT+dSJ9/J69fjR3hv9+Qpu21h
	 ElQrHIIsR51LLkMHNk7zNJ6r6fv2UrrgX95Z+rqJiNj3d/hNvCwwXhN/+jV05mzpS/
	 0uK1ySfExcrf46cgMvdgjYiWtYbYWE5p6uwj4Io2dk9JviUCLSQQ7Y1wiF3XZgFlje
	 cFxQbdd49tDdw==
Date: Sat, 12 Dec 2026 11:20:37 -0700
From: Keith Busch <kbusch@kernel.org>
To: Stanislav Kobolev <anonaboba@gmail.com>
Cc: linux-nvme@lists.infradead.org
Subject: Re: [BUG] WD SN5000S (34230100): NVMe timeouts, resets and I/O errors
Message-ID: <ax2QdcR6rDTQ5lrJ@kbusch-mbp>
References: <CAB96pQX2z7z9_LR8E0-hq1vX4juU_ZXe=O1Mj8wJHBgG1nF8yA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAB96pQX2z7z9_LR8E0-hq1vX4juU_ZXe=O1Mj8wJHBgG1nF8yA@mail.gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 06:58:14PM +0200, Stanislav Kobolev wrote:
> My WD PC SN5000S repeatedly times out and resets during normal use. I've
> also had a couple of desktop freezes, but I don't have timestamps to
> match the freezes to specific resets.

I think there's something wrong with your device. The driver is just the
messenger.

