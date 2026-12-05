Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B63A606A699
	for <linux-nvme@archiver.kernel.org>; Sat,  5 Dec 2026 10:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JMX6SKfv;
	dkim=pass (2048-bit key) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=fRM0d/hI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	Subject:Cc:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rpygcDln29eDlv9t37OxSyl9wR2u5f6tb6GaZJF/UKA=; b=JMX6SKfvb1mIva
	70RYWv7XwGxXaGjke5zTZ5HYH+/2XCauBQqLNSx/fOGNMMdBb7783wFpnKx1jcQ0FrlhI0Liuctzc
	RYMPX2mXLrERPgBuz4qpugwqtuR/PXPzJ+w3lti1njF+Vjep8mGkNdhXbSgwyUDZfx4pKyI0j6/Kf
	oxUlA5+23+WH8nhDsq/IjJ28kAZIewwtcpaRSyRSy0jjDkrEmbTi2vT1R0ggjA9tkavW1ie2D/I0K
	E/wCcx934gv2bRvwV3ZptMXkbwyJtmR2IXs8IVNcgHHJKzw1g0XiVoi0LSDLIHCPWZj/jzmEk07US
	x4z5x2rf+8ZzwdGGj4Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmiC-00000002GaW-0dtb;
	Sat, 05 Dec 2026 10:09:48 +0000
Received: from 128-116-240-228.dyn.eolo.it ([128.116.240.228] helo=arkamax.eu)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmi6-00000002Ga7-3b4o
	for linux-nvme@lists.infradead.org;
	Sat, 05 Dec 2026 10:09:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=A6qUTmfIt0/XLN
	eqOtO3ri+ejU82m6Xmmr53CWj6b18=; h=in-reply-to:references:from:subject:
	cc:to:date; d=arkamax.eu; b=fRM0d/hIJO4m8TH0aHcJ7kTAOixF0+Us+5Z4He//vm
	wvpOpBN8Fffd311/mrqq3tUkRLVEszoBG3pJmk0s4+yEhxJEfnWupEL1WdGF1BdylfQ6xa
	Xkrb5/SDTLDvFGuayvvdcZrr60KRhnEGVYBZIgfUVt9abT8B2nsprr68zP7K1wQdmZ4yMP
	m4iPZd5sNwlzzsUtasZFqQpdr+e2iBLl1P7qwRBk9LdEMddRIZJDe9k4ndjGnmrtDkRttU
	PQM8hVdarutbkJpeBptwT6VuP3geTQ+jglHPwdSsjvKOqApPHO5noy90YDzZsTXBS/Du9D
	axBL+F2Nq2X4JgrAMhQA==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 3f8df5a1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sat, 5 Dec 2026 11:09:37 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 11:09:37 +0100
Message-Id: <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>
Subject: Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte
 value
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
X-Mailer: aerc 0.22.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_020943_542261_A8C7262B 
X-CRM114-Status: GOOD (  13.46  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 11:32 AM CET, Kenta Akagi wrote:
> NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> the existing value. The constant and its users are unchanged.
>
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> ---
>  drivers/nvme/target/tcp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 8a2e0e056131..c70804efb853 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -24,7 +24,7 @@
>  #include "nvmet.h"
>
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> -#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
> +#define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
>
>  static int param_store_val(const char *str, int *val, int min, int max)

Thanks for the patch,

I would suggest to use SZ_4M:

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -18,12 +18,13 @@
 #include <net/handshake.h>
 #include <linux/inet.h>
 #include <linux/llist.h>
+#include <linux/sizes.h>
 #include <trace/events/sock.h>

 #include "nvmet.h"

 #define NVMET_TCP_DEF_INLINE_DATA_SIZE (4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA           0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA           SZ_4M
 #define NVMET_TCP_BACKLOG 128

 static int param_store_val(const char *str, int *val, int min, int max)
--
2.53.0

Maurizio

