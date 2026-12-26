Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917C1606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FVA30UxU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiT9eJJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vq1EhKcLRPBVFFBUCQwZDMUwcYfSVEY5pxmXYG/3oPg=; b=FVA30UxUzaTYZ6
	5PNTAeHJypJ6D6NVR9NrgTPG/GFijayxONCVu9aidVI8T153pP3lfVP5cf81p6rH5apEFp7KGPBRU
	kG1rXGyDrDUHQQ+BZrGxWLKAC/6n5KIyeqHDRyKNYEs6HdG92Wed9X6WKKFxBfSKJyzPCNyY2V2V7
	6xiSTHwBUJ/dOL1GE1u6wPXMSXOou4vTB3S73lWbnwTI4wWmdcEYMKBJmzpObkYim4SfdRPtdQtd1
	RRR7PsRRngnE7AnKlK6BBLSqCSummcguzH1HYshyFDvyw9ygzV9AFFocgywlGqJ9EcyQsQt1K7VlP
	oegusxCscc7QyKC+IOqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6v-0000000HBZa-04Fq;
	Sat, 26 Dec 2026 08:26:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6s-0000000HBYh-3hi1
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:26:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A191443EC7;
	Sat, 26 Dec 2026 08:26:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A481F000D9;
	Sat, 26 Dec 2026 08:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273598;
	bh=vq1EhKcLRPBVFFBUCQwZDMUwcYfSVEY5pxmXYG/3oPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iiT9eJJPpr5Ct+CGSls92SKCcXMqN0iuGGPHf/AStcrJ3cMHfoclvjTf9H1hLWcyH
	 9rrwx7lVpuZoXRHyfi7LJtnSFdtEs86gmZe3AyvxvGEWbMSL4Vqa2Qz4+MmE95e6UZ
	 t9rBZ/UTTOQwGY+EDIbaOWuGBvkxYwZDrGXH9A9Hdk2hGeuFVQ3ueMCEbXqEoEoFom
	 q+7tNs7Z/eKwOg1GFk0Ex/XNRTMnYTMNVP/RDTNTsVRSBIBgm4f+vyVxFGlWWl8uVy
	 ygcClqBsrqQXAsS4RDl6mjIrtJkuKpWn9kGCo4WbUhyEcP3DsuUAlE1AS/CxEGv6bD
	 Y+2I9ohR3/lhA==
Message-ID: <sashiko-outbox-288742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvmet: pci-epf: fix buffer overflow in
 subsysnqn_store()
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261226081903.125079-1-congnt264@gmail.com>
References: <20261226081903.125079-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 08:26:38 +0000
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
- [Low] nvmet: commit message misstates NVMF_NQN_SIZE as 256 instead of
  223 bytes
- [Low] nvmet: nvmet_pci_epf_subsysnqn_store() allows leading NUL to
  bypass empty check
--

commit 31aca72997a3be78a147c701adac2bd799521f14
Author: Cong Nguyen <congnt264@gmail.com>

nvmet: pci-epf: fix buffer overflow in subsysnqn_store()

This commit strips an optional trailing newline in
nvmet_pci_epf_subsysnqn_store(), validates the length against
sizeof(nvme_epf->subsysnqn), and bounds the strscpy() call accordingly.

> nvmet_pci_epf_subsysnqn_store() passes the user-controlled configfs
> write length len to strscpy() as the destination size instead of
> sizeof(nvme_epf->subsysnqn) (NVMF_NQN_SIZE, 256 bytes).

[Severity: Low]
NVMF_NQN_SIZE is 223 bytes in include/linux/nvme.h (NVMF_NQN_FIELD_LEN
is 256), so sizeof(nvme_epf->subsysnqn) is 223 bytes rather than 256.

> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 1b763effc1332..a48b2406926f1 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -2529,15 +2529,19 @@ static ssize_t nvmet_pci_epf_subsysnqn_store(stru=
ct config_item *item,
>  {
>  	struct config_group *group =3D to_config_group(item);
>  	struct nvmet_pci_epf *nvme_epf =3D to_nvme_epf(group);
> +	size_t n =3D len;
> =20
>  	/* Do not allow setting this when the function is already started. */
>  	if (nvme_epf->ctrl.tctrl)
>  		return -EBUSY;
> =20
> -	if (!len)
> +	if (n && page[n - 1] =3D=3D '\n')
> +		n--;
> +
> +	if (!n || n >=3D sizeof(nvme_epf->subsysnqn))
>  		return -EINVAL;
> =20
> -	strscpy(nvme_epf->subsysnqn, page, len);
> +	strscpy(nvme_epf->subsysnqn, page, n + 1);

[Severity: Low]
Can a leading NUL byte bypass the empty-string check and store an empty
nvme_epf->subsysnqn?

Configfs fill_write_buffer() copies raw userspace bytes and passes the
raw byte count as len.  A write starting with a NUL byte leaves n
non-zero and passes the !n check, so strscpy() stores an empty string
and returns len instead of -EINVAL.

Embedded NUL bytes are also silently truncated by strscpy().  Checking
memchr(page, '\0', n) or using strcspn(page, "\n") as in
nvmet_root_discovery_nqn_store() would keep validation consistent with
strscpy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226081903.1250=
79-1-congnt264@gmail.com?part=3D1

