Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909AE606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 21:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USuZxhVP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxqdRNL7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ckABMPOuj/0f59D5dqcvoac7fp87fOSv0NYweB+v6S4=; b=USuZxhVPQtGWLWhSa0szoFp3nS
	e0CceCJNf7AlNdip2+TuRvImTeE4QXK6sqUa1wFAPkwhzxl8riaWJbis7zDghaaf/QBW8jJNmMd0L
	dPwDBxw/B7btK9U1XM1Ta6z7czGP6brs7OXqa585WW7iMF0W8Xh3RpI7AbYoVJYQIIioRUxUPaXt1
	fVgA5U054BHSxSE+SLp5BZSl61DpbQ0J3jjpK2CGGvBYEaB23VMxTUn+nhYqgJQ8Jl3rYNrWl6keb
	ZiCTnflOhTMg90Hi+HUr7wxf58xCKyobWvZHN+JEhfS9DT3n9SjLDGuPcnkffeLDz3MnDM6mOxUoO
	epIEb62Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblTL-0000000GfJi-3xOc;
	Thu, 10 Dec 2026 21:14:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblTK-0000000GfJa-3fAf
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 21:14:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38FE44164F;
	Thu, 10 Dec 2026 21:14:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A181F00936;
	Thu, 10 Dec 2026 21:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937278;
	bh=ckABMPOuj/0f59D5dqcvoac7fp87fOSv0NYweB+v6S4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BxqdRNL7jz3l/2A4+LILrj79D1VLVDwmCb8mTxoILzTtrWm8IhGBs454zF7gG69YR
	 6jeOIXXS8MlwWhhIdqZ53J8agRcCDQ8pofCYyOoOvKo2WMK0fOn1I4jhZ0ljgo/h2s
	 j9z52ds+G36GgrMIVHuZP8MScSUYH3unTII0m8nByDLawtb+/UExanYQzn1DiqfV1x
	 0lDqWLH8lMAg7jOskj2WRPDlofYvt3FIitkh8y3LkI6n1+PuxYpRfgmtwYUgs4BQOX
	 tYCqv9Zaecbs/ALAFcpcT1Jonc2wnFZ/03HmKUnUmtivHg9ddq2mJEdP2jm8fN57PT
	 b9UMAb9YMOKBA==
Date: Thu, 10 Dec 2026 14:14:36 -0700
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: hch@lst.de, linux-nvme@lists.infradead.org
Subject: Re: [GIT PULL] nvme updates for Linux 7.5
Message-ID: <axsWPPSCPqBnaeWV@kbusch-mbp>
References: <axrRqCAHpkBeLV6g@kbusch-mbp>
 <03f88e83-2d59-49e8-a6db-5da8c6118e5d@kernel.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <03f88e83-2d59-49e8-a6db-5da8c6118e5d@kernel.dk>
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

On Thu, Dec 10, 2026 at 02:01:02PM -0700, Jens Axboe wrote:
> This conflicts with master, would've been good to know, as well as
> having your merge resolution. I resolved it, please check my
> for-next branch. But please do that upfront next time too, thanks.

Doh! Yes, I knew about this, and even had a note to remind me to send
the resolution...

Your resolution matches what I had, so looks good. Thanks and sorry for
the surprise.

