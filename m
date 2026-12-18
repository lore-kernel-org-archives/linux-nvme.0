Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2566D606A32F
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 05:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQmF/kb8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqJKgbEr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=; b=GQmF/kb8fC8M6E
	ezaBgLSMFR14Ek+b4AQLov4LMn53fP9YUQtKq4b1y/FbONtlW2n8xxxxlx0vj1w7YhxHNaFFHXHjd
	Z1LBTcp9CDrLBv+qT2c3E0NzVFVrSknHgzUrA5060Ltw54ePeoPY6Qt0c7jvqQQ/6fO21sYGVsh3Z
	n9YsC6QZCfgaWQia0Swpg26VRi4rFaTpgrsn/FkjU84bRxXui1cpnJJ9q2JYEvff/cZyYfZ10nQ3Z
	XV6HOpqtBwE37noByulLTs44kSJsIv95sBBVIP3LTDtHWzEGNNDNAEpCe5ugkCU5w/Dn/s/JeAtPg
	WECBvTIpab6TpsFwCLYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemcV-000000044Nq-3TDY;
	Sat, 19 Dec 2026 05:04:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUFa-00000001oAZ-0Kyi
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:27:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A79EE43E64;
	Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BA61F000DA;
	Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586061;
	bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqJKgbEr4BMZULXeHQaK5n9f44Kqm/SSdMAcZZoKU2zhXc2+uE0mJ9O+m3/fbbGgh
	 5t6UOxfeS7HFu09+6BMlcc2SQRriXphMZL7F+l5nZJhjfHseO/Jtq6xb15soxOL9hM
	 otEDbwJwV5mTr5PpjCdLFq+WU1C70PBtNZ8p6KQY5wcIDQzi8j1aS8nnll8eiCJuDc
	 OtfwGnQYfDQOBY48Sem30hY4/akponEYE3w2bII4Iq3f0kGNUfwJbx8esG/5ru0D3i
	 TnSXBNpG5ZczyivaziFcprC/TLput7aqe5JskAmHfKqU/Oym/Q5j5kTCcPoRWhKdwX
	 4Ycz0va0nZx9g==
Message-ID: <sashiko-outbox-277173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, James.Bottomley@HansenPartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org, qat-linux@intel.com, dmaengine@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-7-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:39 +0000
X-Mailman-Approved-At: Fri, 18 Dec 2026 21:04:33 -0800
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: hisi_sas: uninitialized rc in hisi_sas_reset_done_v3_hw()
--

commit 5e9ab05644c0fb5d71e04e2ba886d78d304f6245
Author: Richard Cheng <icheng@nvidia.com>

scsi: hisi_sas: Handle PCI state restoration failure after reset

This commit updates hisi_sas_reset_done_v3_hw() to skip controller
reinitialization when PCI state restoration fails and take the existing
failure cleanup path instead.

> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_s=
as/hisi_sas_v3_hw.c
> index 15c8b75caa10f..d455b43b6197e 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> @@ -5161,11 +5161,12 @@ static void hisi_sas_reset_done_v3_hw(struct pci_=
dev *pdev, int restore_status)
>  	struct device *dev =3D hisi_hba->dev;
>  	int rc;
> =20
> -	hisi_sas_init_mem(hisi_hba);
> -
> -	rc =3D hw_init_v3_hw(hisi_hba);
> +	if (!restore_status) {
> +		hisi_sas_init_mem(hisi_hba);
> +		rc =3D hw_init_v3_hw(hisi_hba);
> +	}
>  	if (rc) {
> -		dev_err(dev, "FLR: hw init failed rc=3D%d\n", rc);
> +		dev_err(dev, "FLR: recovery failed rc=3D%d\n", rc);

[Severity: High]
Is rc left uninitialized when restore_status is non-zero?

When rc happens to be 0 (always under CONFIG_INIT_STACK_ALL_ZERO=3Dy), the
error path is skipped and hisi_sas_controller_reset_done() runs on an
uninitialized controller.  When it is non-zero, dev_err() logs stack
garbage instead of restore_status.

Initializing rc to restore_status would fix both cases and avoid a
-Wmaybe-uninitialized build warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D6

