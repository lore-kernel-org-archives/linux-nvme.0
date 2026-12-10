Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B513A606A330
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KQ1PKIxn;
	dkim=pass (2048-bit key) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=Numng0pf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To
	:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SFNHMfKmQRh9FEZc2wEHW0q+s1GoyXxqf+BwKAUlFdE=; b=KQ1PKIxngh+YqX
	JWJNUodYKmtBM5eclttxnINM5S/uA5pNe3rBaZmWyrsbb26kgzvdo/ExIe1oTPccCB24pTe7jWODV
	2zZJ1kIwXOmZLDEKeQyVEPV+85f5iS9R65KJdW8czyiLqLJPzZpNgf5ZekWXyKevQUd4qw48oDN4I
	zBKQv/QqdZPsbzZGdnz8N56gvmGPP52gOMRkOYAxH2CX0u/AhRnMeRFNrHbFXGqhLiseAQA1Vrtbg
	WHnwBMGaslSf0E+7CFJ7mCOuN+ulAh2mSMLY939DRGlhus1p/CGG600Q6ork6Wr5bc7JCvYsuSyy5
	pPjbdMEVXsN4/CTTRzrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfjD-0000000FgTB-3VoU;
	Thu, 10 Dec 2026 15:06:39 +0000
Received: from 128-116-240-228.dyn.eolo.it ([128.116.240.228] helo=arkamax.eu)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfj9-0000000FgQE-1RO2
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:06:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=/lCtYVD3hejYfR
	/SYUXn+CUx6VWAY20Ho+GjerDowxo=; h=in-reply-to:references:cc:to:from:
	subject:date; d=arkamax.eu; b=Numng0pf4LGFgRF3XiI38kST90MYQl2I2npUjr/s
	UjLCjqLH5rq90LKF4HhFwhVJyQQrnnfinbvIrXSV/vbvwX5pj9BptSYn1ETl/9rmQQM2oa
	NMANEH04qyZ2YB9rAkz1gTY8Rd+OetU3PPDXBzTxZA67Ijid+FitqoZZFqLEMVUbihMS+J
	y7o60HcnbEeAS39ehONjZwc4er3gjUFwT5DGTkd1c+io55uesgfbAcWeUeT0EpYyQN6taN
	nnPEjVZlJj8Xvvqpj5Q4deiNMALS7P+I12aM+aslLXdRgB9KZDdnUIaOkNXfz8VdcPY3KY
	hbZPmf+S1sEWqNS4iRqphA==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 0d9b2165 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:06:30 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:06:29 +0100
Message-Id: <DNH59U3QT8G0.30ZN5ED8XLME8@arkamax.eu>
Subject: Re: [PATCH v3 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>, <stable@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
 <20261208164713.9536-2-kenta.akagi@linecorp.com>
In-Reply-To: <20261208164713.9536-2-kenta.akagi@linecorp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_070636_020762_87990D0A 
X-CRM114-Status: GOOD (  23.48  )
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
> Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
> command buffers") added a command-wide SGL length check before buffer
> allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
> currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
> PDU; it does not advertise a maximum command transfer size.
>
> However, nvmet-tcp does not provide get_mdts, so Identify Controller
> reports MDTS=3D0 (no maximum transfer size) by default. An initiator can
> therefore submit commands transferring more than 4 MiB, which the target
> rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.
>
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
> The existing allocation protection and per-PDU limits are unchanged.
>
> MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
> also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
> Match the advertised MDTS to this existing limit so initiators avoid
> submitting commands that the target rejects.
>
> MDTS enforcement remains a follow-up. Passthrough is unchanged:
> nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
> has been reproduced.
>
> Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating =
command buffers")
> Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
> Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager=
.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> Changes from v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-=
2-kenta.akagi@linecorp.com/
> - Calculate NVMET_TCP_MAX_MDTS based on NVMET_TCP_MAXH2CDATA instead of h=
ardcoding it.
> - Add a comment explaining why MDTS is derived from NVMET_TCP_MAXH2CDATA.
>
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1L=
N=3D6fijovzT6E0H55w@mail.gmail.com/
> No changes from v1, except for the trailers.
> ---
>  drivers/nvme/target/tcp.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 3a6ac459c583..07e514180248 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -5,6 +5,7 @@
>   */
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  #include <linux/module.h>
> +#include <linux/log2.h>
>  #include <linux/sizes.h>
>  #include <linux/init.h>
>  #include <linux/jiffies.h>
> @@ -28,6 +29,15 @@
>  #define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
> =20
> +/*
> + * NVMe/TCP defines MAXH2CDATA as the maximum data length of an H2CData =
PDU.
> + * nvmet_tcp_map_data() also uses it to cap the whole command.
> + * For now, advertise this per-command limit in MDTS.
> + * This formula works as long as NVMET_TCP_MAXH2CDATA is a power of two
> + * above 4 KiB and CAP.MPSMIN stays 0.
> + */
> +#define NVMET_TCP_MAX_MDTS		(const_ilog2(NVMET_TCP_MAXH2CDATA) - 12)
> +
>  static int param_store_val(const char *str, int *val, int min, int max)
>  {
>  	int ret, new_val;
> @@ -2302,6 +2312,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvm=
et_ctrl *ctrl,
>  			(struct sockaddr *)&queue->sockaddr_peer);
>  }
> =20
> +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> +{
> +	return NVMET_TCP_MAX_MDTS;
> +}
> +
>  static const struct nvmet_fabrics_ops nvmet_tcp_ops =3D {
>  	.owner			=3D THIS_MODULE,
>  	.type			=3D NVMF_TRTYPE_TCP,
> @@ -2313,6 +2328,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops=
 =3D {
>  	.install_queue		=3D nvmet_tcp_install_queue,
>  	.disc_traddr		=3D nvmet_tcp_disc_port_addr,
>  	.host_traddr		=3D nvmet_tcp_host_port_addr,
> +	.get_mdts		=3D nvmet_tcp_get_mdts,
>  };
> =20
>  static int __init nvmet_tcp_init(void)

Reviewed-by: Maurizio Lombardi <mlombard@redhat.com>

