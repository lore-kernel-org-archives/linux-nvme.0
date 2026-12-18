Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6530606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pMl12PKp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jE94HGque3mrEbFuGNE55bTJ85F264o3KcUsrJpbi8g=; b=pMl12PKpzNmNXNcxtbCThOOtMH
	dYn0indHywFF9Sr7FLL07v74xNj3SBGk3hT+kK7ZP+8YbTfThy16v8kkWBHVTS7orVcZxJ977Atv6
	bFJza03zKY4UOiF5g0+2pYl+SBe7pYT1u+Uf+dN8ZdOvn2SAd0osUYZHl672/fRunoC8nGazsMkxe
	ESP6eQb2rS5Qe+wI4avt9FMQCiUskRJrLNpMf0igdOC6padGGu42AxjBZ0oXwG96wcwV3nol8lc5/
	nEOii//fRInn/zBu2vYoJRl7+oJBqXj03dKRYWWOCb1+EtiRIHq9rb/Yms6NQM4oy8aLWDX+puRxw
	QmVeItbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVhx-000000026RK-3o1P;
	Fri, 18 Dec 2026 11:01:05 +0000
Received: from mail-lj1-f177.google.com ([209.85.208.177])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVhS-000000026L6-0BU7
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:00:49 +0000
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso16937841fa.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:00:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591625; x=1798196425;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jE94HGque3mrEbFuGNE55bTJ85F264o3KcUsrJpbi8g=;
        b=iMCtihyBO4ARuLiF2rCImB6X42M2l23xKo/FhRjln8KujXixJo6OACqsyO9VIxJ8fX
         KEIUMav2jbi7P5oEawXYz19IGr0xoevLDSY5e313ahrr1D0lGmA0YPF+oFE5tLweiv/e
         Gom3c1sSYL5Y9cqs57fLNd2ve7TbM7VQmsPyiKdOadP2c1Ki8hDdHnGMpEQeBeqkcUp/
         urbyn0Y0vWgPsxGnESSyy/Nrgv6dw2hole9lEL2Vy/5TTo5uXrd0bGjhnScppBjiO5UF
         KtSTVF4+/sMA3avLEHOD8jtyDleX6XW9+ftxtgQ/vbeHMiQL40AhDtLc/iG/dU8gnyKL
         5LEQ==
X-Gm-Message-State: AB4q+uFdcuGLE+78V7W73+2IIE3m7UoZKAjBeL0+ihZ9WkwJRSA1YC0L
	4b6nhkU8Umh0OIaHOMGRXUCvB0t5YTI/fkRvjfbv/s2ecMD+NaKnLHgJNhbpKv6sFBQ=
X-Gm-Gg: AZFdTZd+Jar3LTcTx5v9/V8zwdp0QyoWSEJDoTxXEUO2tJotuGZA/EguZ0gXdBPBsz/
	DlsgMlYVfk/nUJnA+0/1htTB4edu18Q1eRxoV4gjFSAZ1+MJEn1SFNBxZdWYJfaGDcZovITgg1V
	jpj3kA5/8cU7h6XX8iAwCdeYoXQiZrGCUxTG+mYjy219HpiXCneO3fa306fOuGTdy3fQlsRBLZF
	vJYY2MJBvJ0F4bPwvz6YFb4EhGYHgNJXH7Ur7INhjRocdHUi9DkIi1Zz1Ky6khN92egzM97WwbX
	mQqRSrLTnxMCF6tL8wcxIZfDQyD708CtG9zAMC0I9y/VV9VM7wyOD6Kq5umGGqNWZqZf/cFk1/D
	NkHSdx2dMz/Lu8ONzFVieADCp+sYJ6/J5DMclzm3+lliD77LcpW8H2922MWbNBgw7zVL4I+CTkf
	DNRuFe2jFrPiuQf1ZxNZgB9zZvN8TmNIt6AY3IJ40C7cNnOhRcS2WF8m67pImK8Ar5c0MgKhBTK
	PQ7ocYRDUIjnw7n91jX+xNaxyZXexv7NyD0vl+KEIgPRXSP22xV1pmpz5YEcc1bhpMH5mmU9ojS
	tUZ5rsbO0qOZnUO32nVHn+ihQuq2lqqmB3MbWiUUKh08n6vLjLMtUZ9o+v7yEAcpNnrzNF1e/Be
	lezNP834jX0O3N6+3zcfot863FfG0LU8=
X-Received: by 2002:a05:6512:308c:b0:5c5:765e:ee3c with SMTP id 2adb3069b0e04-5c5765ef0f4mr201141e87.31.1797591624532;
        Fri, 18 Dec 2026 03:00:24 -0800 (PST)
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com. [209.85.167.43])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993271sm19357521fa.25.2026.12.18.03.00.24
        for <linux-nvme@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:00:24 -0800 (PST)
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1459487e87.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:00:24 -0800 (PST)
X-Received: by 2002:a05:6512:1393:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c55af1a6c2mr1434738e87.56.1797591623972; Fri, 18 Dec 2026
 03:00:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev> <sashiko-outbox-277358@kernel.org>
In-Reply-To: <sashiko-outbox-277358@kernel.org>
From: Sihyeon Park <me@7xz.dev>
Date: Fri, 18 Dec 2026 20:00:10 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeYS9FfhPYG+NJy1i8zh1-vp2MjtNQmtPUAukypDJkUNQ@mail.gmail.com>
X-Gm-Features: Aa3M54p197pRLwtUmvYS8NcGsdq-VYMI24O1C3EtEnhgu65qOoYBUOClB0Jd5DA
Message-ID: <CAD6jxUeYS9FfhPYG+NJy1i8zh1-vp2MjtNQmtPUAukypDJkUNQ@mail.gmail.com>
Subject: Re: [PATCH] nvmet: tie I/O queues to the admin queue's authentication
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_030036_128896_FAD1F38D 
X-CRM114-Status: UNSURE (   7.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026, sashiko-bot@kernel.org wrote:
> Setting ctrl->admin_tls_keyid before list_add_tail(&ctrl->subsys_entry,
> &subsys->ctrls) under subsys->lock avoids both the bypass window and the
> data race.

Right, thanks. admin_tls_keyid is set after the controller is added to
subsys->ctrls, so an I/O queue Connect in that window sees it as 0.
v2 sets it before the controller is published.

