Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222D8606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 09:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W8P//kGY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCwCjQYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z+J6H369yNhUrwTgPJ1mjqrHxjqI0XnAYfdreVuE2gk=; b=W8P//kGYF8pdDJ
	AEtJErv7/IA0RrbxwZo760RsjKS5RCsUu2rPArrA2R4HHQsJZcMz8LPU2ALNeHFrLKzlI67SqWUcB
	FE/G9IKfhsTGasJ8n0+vUdmNQLwyweVGKoGEG8aazohuF2UucyNZ0/A/qCJBwO45+dAaPP0J7rkQB
	xbme+/OUkiDbYcAaon9BLTob/QbYS9iwab0rPBanMTk/0sQ974Vdft4/9gOrsddNpW/aJDgp9aXkt
	hcgKH17i2yvBpYQhE09mj+SHtBMxnlm+sqtgWvl1QFy/Hz1S9MSZz40Ril4e+3WqLwhSEy3lsuJ2e
	xSw4jno6IF81qmUPslsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfVP-0000000Eq10-0jpO;
	Thu, 24 Dec 2026 09:53:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfVO-0000000Eq0n-09Jj
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 09:53:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 359C360D54;
	Thu, 24 Dec 2026 09:53:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF7B1F000D9;
	Thu, 24 Dec 2026 09:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105980;
	bh=z+J6H369yNhUrwTgPJ1mjqrHxjqI0XnAYfdreVuE2gk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCwCjQYfmyisqdV15XBZIHqIGvlkL7IwxC/+U7a0fh7GxjVr5XyEr30AUKUua43JW
	 nHYsIMRwxf/gIGdJNOs+sApmGZXpIm5MI/VPyy+cy98bNq6orYqCdcp2VZVjtqgFqH
	 3rx4ITtHQYHZzKdWwO83yi+rMNOCH/Z0gW6Ck8g5buPe01yn+HQm1fHbR1u7IGKs9n
	 c4z6ytxqDiV5UWcvu81C1zfyvQae/ZVlKvSoZHWQoPUO2R2phYTtiWtxAjDRZO4znn
	 i/j5ZuK7BZa6h17BBNMWBCwlWNe+eodoFsqpWgEYapIJ4t/hq3hMm/CPcFBKzGlais
	 0jhSM8NGwXjHg==
Message-ID: <sashiko-outbox-287163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvme: define the sanitize asynchronous event and
 log page
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224094732.2312887-2-kanie@linux.alibaba.com>
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
 <20261224094732.2312887-2-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:53:00 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme: duplicate NVME_AER_CSS 0x00 reservation event constant in
  nvme.h
--

commit 4c5f1845b07e336d1388f23f59002a3a2ac291bc
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: define the sanitize asynchronous event and log page

This commit adds the Sanitize Status log page structure and identifier along
with the sanitize-related I/O Command Specific Status asynchronous event
subtypes to include/linux/nvme.h.

> diff --git a/include/linux/nvme.h b/include/linux/nvme.h
> index 5ce0ff0479ae8..0434ab3c5e807 100644
> --- a/include/linux/nvme.h
> +++ b/include/linux/nvme.h

[ ... ]

> @@ -861,6 +894,13 @@ enum {
>  	NVME_AER_SMART_SPARE_THRESH	=3D 0x02,
>  };
> =20
> +enum {
> +	NVME_AER_CSS_NVM_RESERVATION			=3D 0x00,
> +	NVME_AER_CSS_NVM_SANITIZE_COMPLETED		=3D 0x01,
> +	NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC	=3D 0x02,
> +	NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION	=3D 0x03,
> +};

[Severity: Low]
Does NVME_AER_CSS_NVM_RESERVATION duplicate the existing
NVME_AEN_RESV_LOG_PAGE_AVAILABLE constant in include/linux/nvme.h?

Both define the same NVME_AER_CSS 0x00 subtype.  nvmet_pr_resv_released()
and nvmet_pr_send_event_to_host() in drivers/nvme/target/pr.c already use
NVME_AEN_RESV_LOG_PAGE_AVAILABLE, leaving NVME_AER_CSS_NVM_RESERVATION
unused.

Converting those two callers and removing NVME_AEN_RESV_LOG_PAGE_AVAILABLE
would avoid having two names for the same protocol constant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224094732.2312=
887-1-kanie@linux.alibaba.com?part=3D1

