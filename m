Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB252606A335
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w5qaoJZY;
	dkim=pass (2048-bit key) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=R3DmXkrN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7NCXpa+6UNKoHD4HHplBJUQn2aFFgslFFXX5t2BOZlc=; b=w5qaoJZYGcB8oM
	mUtCB8/qxEZihmmv3uhGXHPZB3oUZQabhcmRq8scK2lsrInCTyzff2lfT18u+dxGqtDNmcULbKAR+
	IwI2wm76sUVVfL06ncIcSanIC5CV0T6IbRDN0QmS8zRGpROTW6vZGjIvf8zGE+/83guXZV0Yvb4BZ
	E8umcG6vqMrBRBcqHUj5oI8+vdmsYwZyGcp6bvq66mm3U9SuXazf5O6mM5nWJOPBMF/oCRUQfXC4W
	zzAJTy/J+uXZSdOKm+Iox80YOhsbHvQkVro+TC1pLS/nMmTS+aax6Q5BQLr4iOjlxNVzpmn9dhoGO
	l9/2APyh8WrZrX24ZZbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIEi-0000000CCrT-0ene;
	Wed, 09 Dec 2026 14:01:36 +0000
Received: from 128-116-240-228.dyn.eolo.it ([128.116.240.228] helo=arkamax.eu)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIEf-0000000CCqV-2Az5
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 14:01:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=ZURopJJELMJANK
	e0xR5OHYOi7nW7CAKlzqY2xV1pIEk=; h=in-reply-to:references:to:from:
	subject:cc:date; d=arkamax.eu; b=R3DmXkrNARzL8qNP7HiRrcAjRNcApeCVUrn9y
	X3VWBY0F+6yOunm9GuxDIErsKS70Sods/wP5VQFnb98HUUz0THK2+Yo7R8NvDYmSYOMutc
	fv6ik2epS+korPkxGnJOazE2MAoXDBtKwEwmU739Dks+zYPdT7LgYUnl8iWYstlLWaejaq
	L1VUebB2Thrp8482xJ7mFLMMJq1b6ghzLaAh3cTuKC+w0t+EC3lmlEmSysJsWmNqoxAuY8
	b9HOfe/X2L/O7lX5PL0996gzi+X1cml0Nq1b0NG4pCs1PbbaRv6v0tj1xceb4zyqp8oGFl
	SycKCyzTOBPAwXPGkLu5XHDwQ==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 5d963a93 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 15:01:27 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 15:01:27 +0100
Message-Id: <DNG99HXT72DO.6E5NUVMZ9LG3@arkamax.eu>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>, <stable@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_060134_197689_8A3C2FC5 
X-CRM114-Status: GOOD (  16.97  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 5:47 PM CET, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.
>
> The limit is unchanged at 4 MiB.
>
> Cc: stable@vger.kernel.org
> Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkm=
anager.com
> Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-1-kenta.akagi=
@linecorp.com/
> Changes from v2:
> - keep the "arbitrary limit" part
>
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_Mf=
mxEFSXGvByjdMyrvQ@mail.gmail.com/
> Changes from v1:
> - Use SZ_4M based on review comments.
>   - This is mostly a resend of Alfonso's work, except the include placeme=
nt has
>     been adjusted so it can be backported cleanly to v6.12 and earlier.
> - Cc'ing stable for context on the subsequent commit.
> ---
>  drivers/nvme/target/tcp.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 8a2e0e056131..3a6ac459c583 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -5,6 +5,7 @@
>   */
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  #include <linux/module.h>
> +#include <linux/sizes.h>
>  #include <linux/init.h>
>  #include <linux/jiffies.h>
>  #include <linux/slab.h>
> @@ -24,7 +25,7 @@
>  #include "nvmet.h"
> =20
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> -#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
> +#define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
> =20
>  static int param_store_val(const char *str, int *val, int min, int max)

Reviewed-by: Maurizio Lombardi <mlombard@redhat.com>

