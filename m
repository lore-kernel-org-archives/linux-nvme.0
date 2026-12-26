Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6103A606A329
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 18:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MJSgQT9+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SS/mezjo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=; b=MJSgQT9++zatPoBeThX0ogEiAE
	Vvc0+ZS/6Ar/mnTCBO+bPtiFWvU7lfje57baOV9OEhoO9yIf++MF+x3wJiMA/kurra///pDJiAZJy
	l+kjPRfb5VJTofsmwv7t2auxBsz9+8DnuXm11m8MO/rBpk/F1Px49V8SIFer7Uv2T1bxXT60+tbY0
	0mro30ng2+qA4NMg41RtNY/1x8uFWDq5pEqdvlGTL+kwyJsr849DFy0t3y5SSnR+mo58f9vqm/kqr
	rh3U2FWVCw8lQ9xIb/KLvwRlFwEplT4PDTd6dO0K9WNNnLGMhFVF1GtxfD/916f4C1l24i7EGDt3B
	QeGvouYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWyr-000000006RQ-3yTw;
	Sat, 26 Dec 2026 18:59:01 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWyo-000000006Qm-07AJ
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 18:59:00 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-55eba406428so49461321cf.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 10:58:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798311537; cv=none;
        d=google.com; s=arc-20260327;
        b=gcAStBuzQuHrKGMO7cX8YKP55407kPxrttXeoZTRfjfV/Yi+iHiIfDtyGjddkkUQzF
         6wHuHvAW9GbtC5DDgw3dOsbxCAhLsyZvKn83JNEDr9RDmhiH9C0rezNv/hlHWqpvdnOf
         pua0HW9RcI2QpiCGN7zrRYoegVAADdoWhjtGU4cmbtE4mLSvRtVXkM4eOpJWAyWAR1t9
         HUsctOEpo5URjUAtz+z69GRbLoNYajQJZydqHWlKUb/lgQZq5Tcawjs4ooMhvuqYehf+
         V/+qEr1Bf61IY1BHMLpBAd6V+dCzi0m0u4GD2+NxF54h8oTrq8oY1IQw3BED4tWPyyo5
         8Ujg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        fh=t8FKm4QnNJhs51aPqF5pdCs9rGzoO0hExqZp7ZDc9jM=;
        b=lF8HSgSpJTvdtf2BvrlXwTjxmmb/YsNm2UBC35Nk/tbQ9S8H4eWna/7UI9rdjJoD/q
         zlF3D7Eog9AEwFNrPEWCsHndIrKJcFURCydQmtljwDCBHZFc2HSgIaFo1gnJ+xFYimqg
         xJBOj1ZxASQMpk0blN+Q7yCTrV2s5M91pITPxM9SwO24mY0nWyAqsMjx0uhD0bfIDn6g
         v9W4MtcDUXhjArC9i8jvJYOaquYKrfq/G1vCfPy8XuBuDO61mWdplIisoEhdxSfpzFT7
         ralODYEmBuW0E4e57VnLn+5QE/SzGrS7pJVB/MO/BFY0h1kMIasVH1uBid0zaBJIrRaZ
         TQBA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311537; x=1798916337; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        b=SS/mezjo6vTh6YqiWZBJ/kcFlnKyNoO7aWZ/44PzGH+5az6efqDZFdQbzFCxsb6ev7
         RJc7VZqFUCvUHqZsmOv/hhGqiZiODH2bpGHhugNFjdbeO7sjBfHINqnMou/LdN6dZcn5
         frAhaJc0UErLxGrGufnHwh2q+p7RRPV5BHudJ4d3nYwvSLDZkNB0acw7tTVJafGhKb0b
         3ur2IlPArEriATCcANE/t+cX5qWR6Cul6vgXawpzOHx59vFUWfA5rNPm989CndDHlp+n
         Q57MVFT8GeW86+Mb/JuMQhvk7Zvf3tzDxqwJXYCVkWNtMi6XC7WiCuN9RsEnTLpwx5b9
         zPrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311537; x=1798916337;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5F9dmw7hKHgzWEaM1efZaEeZkFiWR3P0Kq3G79zMgy4=;
        b=q6nVvKOrRIAOGT0Tj96+Okxqd7ZfkMVEs+p9BvIUyEVWmkjtgk8afGigHrv5upmt9q
         Fym8FqlWNYFj5IttnK7n0dp0skECwb/qRtU1IWw+zGiKACIcJMBBbglbwk1UAtvAWKYI
         fpPi7vlbsNPXvLQ5qSXO1kBegtoukMJU136I81XAX4woNlBZ8tzLlq8XH37hat7GP7qd
         OrGJ7OkPDJE3mEk1CcD4OJZdHeJFR3+Ca6usQz/wqfO4PEXLCeBwljZeRWSJ+GnTvI/2
         rLygDaeDU6vKiBIuXPDA7I1JEOZI/Yb7U6kVmkk6tKewJM7ir/aaTN56O8LKksPDCnV8
         Xvow==
X-Gm-Message-State: AB4q+uHCXcgHxGbU+HGubwrex0a/yLolyhQl/QKsf3+UZ+s76t7+1nC9
	ExhOL6/liafZe3LaKG1cCw4E2SMEtTDa6p+gPHiQ7lvKKcGKATeMoL9fWcylZp9bFa1HUk5gm3x
	dN8VFDN3yt4GtoZqSGEqX46fWgbx1UPxxDPpCnoM=
X-Gm-Gg: AZFdTZfi6K/XxTMW17uqvFelsDPWx++EPD5NG9WTJtwhuFUYQho3qjHZo7rnlTIUlYW
	PUHwjxncB9Ed8m3W6DrKCJbK8dGBqeiCSUZTUOcAWA85UUl9bleSj29MkSVURXZY81quQt1g88G
	dJtsaqXcxLxg6Nb5fxC8oZKqYwzy16NqN2tShe1CKvXGjWnj9Aq34wCmgZ6SCz1Jtlpbrb5U++6
	U/BHIr4uhYYOMj21wxD9w+gxDlNEWFSX6DvHW2yXZjsvdLucHTK9uOiwoqG7/xISj43awNuSa5z
	qff73IA1HodUj27s7IgUwxxc3/exl5oWhShCSfXlbDtK5NdV74LBx3ZNccrEfEONDLPxhetFlTr
	qQGq5vluFv+HbzbQvpZUt+lWXFrmFjoUzlCnKH95CfiTMGFU5Zo5tIToydmUDy8D8xbkWZf18lM
	ADpV0dD8a1PzxbMmBRtXR71tg6FbGc/aTLu5+jntrOzfHidEJD+zZjINZ66YFZpf85mcNNJzfBa
	wZqTfjV+eIOWgLIjDvI3QI=
X-Received: by 2002:a05:6214:3210:b0:926:5d9f:5597 with SMTP id
 6a1803df08f44-9265d9f56dfmr136032346d6.53.1798311536593; Sat, 26 Dec 2026
 10:58:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226183644.36697-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289190@kernel.org>
In-Reply-To: <sashiko-outbox-289190@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sun, 27 Dec 2026 00:28:34 +0530
X-Gm-Features: Aa3M54qFO9KNXNlpv1n1tkUgiOXfTKyWBsgzm76ClEKmoJHEFutF-wo0h6TNIMg
Message-ID: <CAF+NdqFyh3SrHA7RSJeMBjb-ecHGEjwwGUL_JEh3VcyauOFbVw@mail.gmail.com>
Subject: Re: [PATCH] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, mkhalfella@purestorage.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_105858_327075_FBA6876F 
X-CRM114-Status: UNSURE (   7.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does this still leave a use-after-free of ctrl at check_error when an op
> completes with a transport error during controller deletion?

Yes, it does. This patch only covers ops that were aborted by the
teardown, which is the case in the report. My note missed ops that
complete with a transport error.

I will send a v2 that makes the decision while the op still holds its
controller reference, and that queues ioerr_work only for a LIVE or
CONNECTING controller. Please do not apply this version.

Thanks,
Soumyadip

