Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4859E606A680
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=seE+cIB3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha5ylNbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yQz1lcOWUJb4UDnOEqsHgepdiqpyukE0H5rRSkoXqQ4=; b=seE+cIB3zFjgY3
	uM5SQRBdG2wE8mRxMsADjEGPf4OqIkMSKm9IX8HKupysAcvfFy0HAuQrFOrfk8pDwUFhpW9YbynSE
	DAEZJ2kNU3U41FrRGo8xkGPqaafPTD1aueF8gsP9tRVx8+02AcfdjOZ7HXhPKehmxobqIYwfrX91A
	3ul8kPLl+4MmzysJVQY7LW5guLJziQxMdasry3bG/1fv6JEU6IiNwzEh7x3ovPRro1o4PaiV53ZhD
	X1Ts+2o8C6T9KoJFa6op0jP6Lewf8pgBcpxEyElIpZcqHXFjO/ZUnSg7/SoMSef6Yj6x2vp67Jnif
	BTfdOV+Qq+B2s39ga88g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIoA-0000000CIrH-3ebw;
	Wed, 09 Dec 2026 14:38:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIo9-0000000CIqo-0Imt
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 14:38:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 453D5624A4;
	Wed,  9 Dec 2026 14:38:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2EB1F00A06;
	Wed,  9 Dec 2026 14:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827092;
	bh=yQz1lcOWUJb4UDnOEqsHgepdiqpyukE0H5rRSkoXqQ4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ha5ylNbKMvP87Ncm7kSG4vHPwt54btBhiOlecJCYfoajj7VjcZkLI+jUGGKzMB0gm
	 YVMjZtjqi0RMRdupl0jGJ2ydRxPYriJe6tCJc/8UYDXBYY0aFRIZ4kr/M75lnFGCZT
	 0pU4OWEnQa5evbiRJwlAPhtwQCqgP7SX+tBFqyDEiekr7mFJcJ0Tth+uqIH6OOK7vW
	 3QX4IkKcaJeBmMq9qPP0UhSnPUZKz8bbyaKEwOj8LnwXfTTN+7ae6F+gxO7OrTHHtY
	 NbllPfMmO0V5w36iMmg/UtQymSjqLr5tac68Wal29b8eKKq/w2FEfay66cwPemSIZB
	 obKxJnaEFm9hw==
Message-ID: <sashiko-outbox-258945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: reject an overflowing SLBA in the bdev I/O
 commands
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn>
References: <20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:38:11 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvmet: nvmet_bdev_execute_discard() sets error_slba without
  error_loc
- [Low] nvmet: wrong status for unaligned last-zone SLBA in ZNS handlers
--

commit d575957d5cf9bb83904f86ffb52af9ec730d567a
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet: reject an overflowing SLBA in the bdev I/O commands

This commit moves the overflow-safe LBA range check from the file backend
into nvmet.h and applies it to the block device read, write, discard, write
zeroes, zone append, and zone management paths before converting SLBAs to
sectors.

> diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-c=
md-bdev.c
> index 72618dced1914..7d2af85515774 100644
> --- a/drivers/nvme/target/io-cmd-bdev.c
> +++ b/drivers/nvme/target/io-cmd-bdev.c

[ ... ]

> @@ -392,6 +400,13 @@ static void nvmet_bdev_execute_discard(struct nvmet_=
req *req)
> =20
>  		nr_sects =3D (sector_t)le32_to_cpu(range.nlb) <<
>  			   (ns->blksize_shift - 9);
> +		if (!nvmet_check_lba_range(req, le64_to_cpu(range.slba),
> +					   (u64)nr_sects << SECTOR_SHIFT,
> +					   NULL)) {
> +			req->error_slba =3D le64_to_cpu(range.slba);
> +			status =3D NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
> +			break;
> +		}
>  		__blkdev_issue_discard(ns->bdev,
>  				nvmet_lba_to_sect(ns, range.slba), nr_sects,
>  				GFP_KERNEL, &bio);

[Severity: Low]
Should req->error_loc also be set here alongside req->error_slba?

nvmet_req_init() initializes req->error_loc to NVMET_NO_ERROR_LOC, and
nvmet_set_error() returns early when req->error_loc is NVMET_NO_ERROR_LOC.
When bio is NULL, nvmet_req_complete() therefore skips logging an error
information entry and ignores req->error_slba.

When an earlier range already queued a bio, bio_io_error() routes through
nvmet_bio_done() -> blk_to_nvme_status(), which resets req->error_slba to 0
for nvme_cmd_dsm.  As a result, the assignment to req->error_slba has no
effect on either path.

[ ... ]

> diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
> index 3575047dd0c20..d350d809e6fd6 100644
> --- a/drivers/nvme/target/zns.c
> +++ b/drivers/nvme/target/zns.c

[ ... ]

> @@ -516,6 +522,13 @@ static void nvmet_bdev_zmgmt_send_work(struct work_s=
truct *w)
>  		goto out;
>  	}
> =20
> +	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->zms.slba),
> +				   (u64)zone_sectors << SECTOR_SHIFT, NULL)) {
> +		req->error_loc =3D offsetof(struct nvme_zone_mgmt_send_cmd, slba);
> +		status =3D NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
> +		goto out;
> +	}
> +
>  	if (sect >=3D get_capacity(bdev->bd_disk)) {
>  		req->error_loc =3D offsetof(struct nvme_zone_mgmt_send_cmd, slba);
>  		status =3D NVME_SC_LBA_RANGE | NVME_STATUS_DNR;

[ ... ]

> @@ -588,6 +601,13 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req=
 *req)
>  		return;
>  	}
> =20
> +	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->rw.slba),
> +				   nvmet_rw_data_len(req), NULL)) {
> +		req->error_loc =3D offsetof(struct nvme_rw_command, slba);
> +		status =3D NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
> +		goto out;
> +	}
> +
>  	if (sect >=3D get_capacity(req->ns->bdev->bd_disk)) {
>  		req->error_loc =3D offsetof(struct nvme_rw_command, slba);
>  		status =3D NVME_SC_LBA_RANGE | NVME_STATUS_DNR;

[Severity: Low]
Does passing a non-zero length to nvmet_check_lba_range() before the zone
alignment check change the status for unaligned SLBAs in the last zone?

In nvmet_bdev_zmgmt_send_work(), an in-range unaligned SLBA in the last zone
now fails nvmet_check_lba_range() with NVME_SC_LBA_RANGE because adding the
zone size exceeds req->ns->size, whereas unaligned SLBAs in earlier zones
still return NVME_SC_INVALID_FIELD.

The same regression affects nvmet_bdev_execute_zone_append() when an
unaligned SLBA in the last zone plus data_len exceeds req->ns->size.
Passing 0 as the length (like nvmet_bdev_validate_zone_mgmt_recv()) or
checking alignment first keeps NVME_SC_INVALID_FIELD consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209221813508Xo=
ToKpfkxOEERQV7rRXNq@zte.com.cn?part=3D1

