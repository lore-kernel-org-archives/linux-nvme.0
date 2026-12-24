Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE3C606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=btT825ZG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4GnMRmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iMghd5VYnH63fANaBLU0t9LhRqYreX6t/i05tUEJvSE=; b=btT825ZGzwrrbW
	V0/rxW+xe30iVhgfNznyq9iwFBqXDEKevl6jaGcD0Y+pq3bU3EHCSV30jEn9yHumZd7wZgHvqsgZv
	zPiipe37tArWC/VQVqNCqVKeGe0oEkrTDSEIOvxkMNjGYCjVwDDeRiiGynWap4NDqoFxZ/CcVK/wa
	e9p9WEAss6oKtGQOOVK0Xp1509JweawpQkIz9DJ3fQhcRX4xJ/QbYRmBpKkeeIZY8Wxp5e3RpUPTc
	QHqZ1AUJoIbGpaNpjzHx0VlOLwZraW8f8MGypjY8RUuyGDAB77DmUt2oLcMS0VDvKWid7SflRv0bm
	FuAzuuGHo02EJ1F9uZPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaN6-0000000ERKZ-3qSj;
	Thu, 24 Dec 2026 04:24:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaN5-0000000ERKT-2M72
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:24:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 527C140FC7;
	Thu, 24 Dec 2026 04:24:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2291A1F000D9;
	Thu, 24 Dec 2026 04:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086247;
	bh=iMghd5VYnH63fANaBLU0t9LhRqYreX6t/i05tUEJvSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L4GnMRmIa1djrDLqcoOjQ0+DPhxEQaL/ma0mAf9LD9vzrHCCsGCEoa+tZd4LTVQ4X
	 7MazB4gdExUC/TwZlXGA2rpsGDVfiV0cmKvydzSsoWf9rGS3F1lTkax/AWLXKdzCQe
	 GXFFHuVwD/WeQUmkBvqemKtZ1bUUHTeWFEBIEsn/+59E6dKwh5XqpHI/Izu/phqOst
	 58YyAXETCl2Chey0LND1yThyQEfBeBWaykWgVF3zVTBtsme5iWYKSpCo/MSAHw4w7I
	 4sStTFXgC+QHUYwkXOOa9A4qwYRmRDsKHPTsAd5HJlMMs3z2U4OrqYTQr/fLXRrVGm
	 QMkdfHmNGcg2Q==
Message-ID: <sashiko-outbox-286856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/17] nvmet: Rapid Path Failure Recovery set
 controller identify fields
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-2-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-2-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:24:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
  nvmet_start_ctrl()
- [Low] nvmet: sparse bitwise type mismatch in chained assignment to
  id->cirn
--

commit 2833076d25a5fa2d767cd99e38ea1dcbc5ec642a
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet: Rapid Path Failure Recovery set controller identify fields

This commit adds the CIU, CIRN, and CCRL fields defined by TP8028 to
struct nvme_id_ctrl, initializes and updates ciu and cirn on
non-discovery controllers, and reports them in Identify Controller
responses while zeroing them for passthru controllers.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index f12d830986446..5710ae53eb83a 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
> @@ -702,6 +702,11 @@ static void nvmet_execute_identify_ctrl(struct nvmet=
_req *req)
>  	id->mdts =3D nvmet_ctrl_mdts(req);
>  	id->cntlid =3D cpu_to_le16(ctrl->cntlid);
>  	id->ver =3D cpu_to_le32(ctrl->subsys->ver);
> +	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> +		id->ciu =3D ctrl->ciu;
> +		id->cirn =3D cpu_to_le64(ctrl->cirn);
> +		id->ccrl =3D NVMF_CCR_LIMIT;
> +	}

[Severity: Medium]
Can these unlocked reads of ctrl->ciu and ctrl->cirn race with
nvmet_start_ctrl()?

nvmet_start_ctrl() updates both fields under ctrl->lock, while
nvmet_execute_identify_ctrl() reads them unlocked.  On transports that
run admin commands on parallel workers (such as nvme-loop on nvmet_wq),
an in-flight Identify Controller can overlap with a controller restart:

CPU0                              CPU1
nvmet_execute_identify_ctrl()
  id->ciu =3D ctrl->ciu;
                                  nvmet_update_cc()
                                    mutex_lock(&ctrl->lock)
                                    nvmet_clear_ctrl()
                                    ...
                                    nvmet_start_ctrl()
                                      ctrl->ciu =3D ...;
                                      ctrl->cirn =3D get_random_u64() ? : 1;
                                    mutex_unlock(&ctrl->lock)
  id->cirn =3D cpu_to_le64(ctrl->cirn);  <-- data race / mismatched pair

Besides being a data race (with possible 64-bit tearing of ctrl->cirn
on 32-bit architectures), this can return a mismatched (ciu, cirn) pair
and cause a later Cross-Controller Reset to fail controller matching.
Taking ctrl->lock around the reads avoids this.

[ ... ]

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index f1a95e2955830..9f5d0e7284122 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -106,6 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvm=
et_req *req)
>  		goto out_free;
> =20
>  	id->cntlid =3D cpu_to_le16(ctrl->cntlid);
> +	id->cirn =3D id->ciu =3D id->ccrl =3D 0;
>  	id->ver =3D cpu_to_le32(ctrl->subsys->ver);

[Severity: Low]
Does this chained assignment trigger a sparse bitwise type mismatch on
id->cirn?

id->ciu and id->ccrl are __u8 while id->cirn is __le64, so this
right-associative chain assigns a non-constant __u8 expression to __le64
instead of literal 0 and triggers a sparse warning under C=3D1 builds.
Assigning each field separately keeps it sparse-clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D1

