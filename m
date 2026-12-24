Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE2B606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RK/TlU+V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBmS8UL6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iRPXRxVgmdJTMjXoz0tCzbPszOaRbSMxwar/PGS0Hds=; b=RK/TlU+Vaqx9VI
	YhjzmgY/RjBOw1Asj47hEn4G7IThGB6uD+hgPjX0zpp9U/p2dmvMK3qPMPuZZ1xVrmBQYzNzV+HqX
	gS2n/mTQHmyf77BYqj6BMzJzc9BNcuG+eews/bpbW1m48GYfiKLeldkg/86zS7LoykUmfsiDbDoQ3
	/D1kzOSzevsJxtdPnBKi0y9rksfZIKXUSlVZyiAQc2gjiSb4NuSg81TGJlefJv9dUbkdSIFHAN7Vf
	VcYWBBowok9WnPDCnSZ09mzSPpID84lfW50Qu++mhNl+kLmQeHTMSmzT6l6Jvm3CsyDwh1yacDuVt
	Uj8zuHPK8J6upvGio/Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaJv-0000000ER00-1gKb;
	Thu, 24 Dec 2026 04:20:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaJt-0000000EQzo-1ZAc
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:20:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 24B6B609F4;
	Thu, 24 Dec 2026 04:20:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA8A1F000D9;
	Thu, 24 Dec 2026 04:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086047;
	bh=iRPXRxVgmdJTMjXoz0tCzbPszOaRbSMxwar/PGS0Hds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBmS8UL6ILTTsUFpZJSgDVi/leGHSk5SEfan+2D7Riyg+VVjXNdERK4MwukxdBEbl
	 fs+qYv2fqY87crCjWv8TDx4LMN/SOw8DFeNl5ZEA6cyvhgqAka+rqqyI+mfAiCRZod
	 GGTi5jEbYFWWNqgqcAXimnr7yy3o3SHM9MSE8hus0qLiFQl6xr4wwzUwSvonEhoZdB
	 9bgooFYt2Lnge5hBcdjoU3/SmOzQVTUXKv1UrDTz/p0WkZa7q5k7egIhINAsRHppvu
	 GNzwOYbyXxUBbTBLnKhKucb0WZXctN0MFYmb07BY4AKh2udChjCIe4yaxtfygw4URT
	 twsOvuUmDoQRw==
Message-ID: <sashiko-outbox-286853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/17] nvme: Rapid Path Failure Recovery read
 controller identify fields
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-7-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-7-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:20:47 +0000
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
- [Low] nvme: unlocked ctrl->cirn and ctrl->ciu updates race with sysfs
  reads
--

commit 000ea4cd947050bb2bc2a8b1d48d0cc91f56a58e
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme: Rapid Path Failure Recovery read controller identify fields

This commit reads the CIU, CIRN, and CCRL fields from the Identify
Controller response into struct nvme_ctrl and exposes CIU and CIRN via
sysfs.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 5296f9a118ce6..01f11d2ff1426 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -3738,6 +3738,10 @@ static int nvme_init_identify(struct nvme_ctrl *ct=
rl)
>  	ctrl->crdt[1] =3D le16_to_cpu(id->crdt2);
>  	ctrl->crdt[2] =3D le16_to_cpu(id->crdt3);
> =20
> +	ctrl->ciu =3D id->ciu;
> +	ctrl->cirn =3D le64_to_cpu(id->cirn);
> +	ctrl->ccrl =3D id->ccrl;
> +
>  	ctrl->oacs =3D le16_to_cpu(id->oacs);
>  	ctrl->oncs =3D le16_to_cpu(id->oncs);
>  	ctrl->mtfa =3D le16_to_cpu(id->mtfa);

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 65850d38337a3..bf2ed0b82baf2 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -491,6 +491,26 @@ nvme_show_int_function(queue_count);
>  nvme_show_int_function(sqsize);
>  nvme_show_int_function(kato);
> =20
> +static ssize_t nvme_sysfs_ciu_show(struct device *dev,
> +				   struct device_attribute *attr,
> +				   char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +
> +	return sysfs_emit(buf, "%02x\n", ctrl->ciu);
> +}
> +static DEVICE_ATTR(ciu, S_IRUSR, nvme_sysfs_ciu_show, NULL);
> +
> +static ssize_t nvme_sysfs_cirn_show(struct device *dev,
> +				    struct device_attribute *attr,
> +				    char *buf)
> +{
> +	struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +
> +	return sysfs_emit(buf, "%016llx\n", ctrl->cirn);
> +}
> +static DEVICE_ATTR(cirn, S_IRUSR, nvme_sysfs_cirn_show, NULL);
> +
>  static ssize_t nvme_sysfs_delete(struct device *dev,
>  				struct device_attribute *attr, const char *buf,
>  				size_t count)

[Severity: Low]
Can nvme_sysfs_cirn_show() and nvme_sysfs_ciu_show() race with
nvme_init_identify() updating ctrl->cirn and ctrl->ciu?

nvme_init_identify() runs via nvme_init_ctrl_finish() after sysfs
attributes are exposed on probe and again on every controller reset or
reconnect (for example from nvme_reset_work()), where the controller
receives new values.

Neither the writes nor the sysfs reads hold ctrl->lock or use atomic
accessors.  On 32-bit kernels nvme_sysfs_cirn_show() can observe a torn
64-bit value combining halves from the old and new controller instances,
and both fields have a KCSAN data race.

Protecting ctrl->cirn with ctrl->lock or atomic64_t (since READ_ONCE()
and WRITE_ONCE() do not prevent 64-bit tearing on 32-bit architectures)
and ctrl->ciu with ctrl->lock or READ_ONCE()/WRITE_ONCE() would avoid
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D6

