Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74B0606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 17:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DcXETbNv;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OvNGqrOr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=; b=DcXETbNvfIOYQu
	RwHxMl3kq+lOjw2/3xdsw98BVjolVlIsmvtFkb4VKzGD+dcedF54+TSDWlPqBrg8dtZK1gkMJJibW
	LLZxFsy1MiNX7D0gViAP2YG2pFdCMd5aOCSVC/h6J+FIOTKDQE8N6jt8kpcu/HHl3we5gU2OdHBK0
	7ongUOls36MGoJK5iCVfVOjS7Y5lnxQ6GagWcHsub6V1opAwD7OxCBthXZO1yQzHLYhGey0/a/ld8
	KWl74No+vBDxy1qlayX5w6oZ7oO3E5yNFMmZJV0LL7fzy9kLSyJzxKIc2aKLm9eKBdhdez5WwBAJp
	7tPEpvK8zKKfj6qi8ojw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiErn-00000002gZ4-1WCe;
	Mon, 28 Dec 2026 17:50:39 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiErk-00000002gYU-3OXo
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 17:50:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798480235;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=;
	b=OvNGqrOrJQcvjB5OD8z0CubJuPt+YsEtdXR0huCjPez8DIATdjxazuXJvLF8YC3berNuYG
	ziX1uJ/WNlpZAcUEV0fShuPeABWxrKP6PG/OY+A+dnAZL9dow744gHEVCpDw+PfP5Qah/v
	cRepJEuERn3Ec8zWC48qKNukzuTp4F0=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-407-VPm14CHKMSmKSaRq15fYDQ-1; Mon, 28 Dec 2026 17:50:33 +0000
X-MC-Unique: VPm14CHKMSmKSaRq15fYDQ-1
X-Mimecast-MFC-AGG-ID: VPm14CHKMSmKSaRq15fYDQ_1798480233
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-954738da39bso664967585a.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 09:50:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480233; x=1799085033;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ab6OKgv2zQhHwbw44dxOazeY9BLZMxmDeoTY4LYfBcU=;
        b=s2RvTPrb5SF7FoZ5N0w5ltFWIu03uKWIKqVweut3muYw1lR/DHIWVhMkjtd6tCSotZ
         TVkdXkXyl0u5HDkXZJAdvbDq+lZTu+QrODyfK3zcZrvbL4pqYyJIHKxLXO/oqYDTRVm9
         rI+LKJpTvF2X0bWav4n5MIOfmaJ/iBrd96aW7UoVBkGDjqe2JOUaTLoD7j5NLKysXj+Y
         FnR3nIE8cq3bkPx2kBnjl9exEUOHvRkq8D4hEkT/bmxZ0UkhU7cAaNl4HRriA6KgCckU
         dLr6h6GnO3noNsp8uExOshniRVzY7SONqS6x0/ja13doeooiPxGMuju2zmDhW9QeJqeL
         EHhg==
X-Forwarded-Encrypted: i=1; AL+hErEphBZww57YmQOLhjJtmobT2ClZ98eIIiOR/98wNFcI4BCjKnqb0PlbhHPj4l2zUNG7cGPLsGSm657W@lists.infradead.org
X-Gm-Message-State: AB4q+uG6vr2EQFsr9eZHCij+Gc4YCqvtWeqGep/59uHu+fCNfrVSc6oo
	CIWW9cE380boxC3w4ihARwBnQnANCclYEiPpNy/U/KdCqkgEcYyhZdFgKyaO+o2bbQYsHFX8PRq
	PKFA1Ou2gC7MwmcrwWBbLIevzyy/04hJmEmgPmm7ktw/1jEhY+tKdPvjzVCQ2kJ8rUNiv
X-Gm-Gg: AZFdTZeGtYeMJRnZGyBbCkVOK14pPyLZ7F+XnJ4ESTdrQ4JL97CwopjUJX2URWm3I2j
	QCs9WWJ0iBfu0uhvk5c6zs94qxKpVxEokgh+5bdVXILd3wAmHQ3xt4pBkbEZ7wkKdi7is58enFu
	Xu2hjNkOO25cFcXZKVcTul/3Icw9hfnD0loL5oe1t7o0KZHELZwiBnGNCiXHacTConuxvJyTkb9
	0LrbXTcDa2kKzoV7xWLkttZeY2zOIrvfUq/I09qtEnTEQ0DLP01EDOgJ9nVwUxASWMwTbfk2uk6
	jc5KN/MU+NTG+pqTXttQpgoa5WeAs2bYpdXhadFWhMUQVYNmKQv9S58IseK7xbs0PdeKTX8W5p0
	I6SKY5B2EwYe4XafjhM/9Qszup462TzF9r4f9nxCTH08Z7e8ozAOsXAhmQlj2oh8yA39RgrnGyQ
	zWCg58ZXLgwY1eyjDlrS5+w5Qq8SPgGKVCNDGjPdoh0VyiYQM48Bjt4nLxuADuJnHl4mO0iGM/X
	z4DBllzDeN6nsNvg+CwLTySvzYnPoVS
X-Received: by 2002:a05:620a:1711:b0:94e:55f:763b with SMTP id af79cd13be357-9562c9bd7d6mr4250597685a.52.1798480232681;
        Mon, 28 Dec 2026 09:50:32 -0800 (PST)
X-Received: by 2002:a05:620a:1711:b0:94e:55f:763b with SMTP id af79cd13be357-9562c9bd7d6mr4250594685a.52.1798480232223;
        Mon, 28 Dec 2026 09:50:32 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm166355585a.42.2026.12.28.09.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:50:31 -0800 (PST)
Message-ID: <e902e281f1f01c9f4f795981acf04d9cb45aa7b6.camel@redhat.com>
Subject: Re: [PATCH 0/4] nvme-pci: align small PRP lists on four more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Mon, 28 Dec 2026 12:50:30 -0500
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gx8EApVQcB4HDhxp7TuBRR-P_twnOl1FEyE2doAJwRk_1798480233
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_095036_919426_54CE20C5 
X-CRM114-Status: GOOD (  20.39  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-28 at 17:16 +0100, Peter Jung wrote:
> Hi Keith,
>=20
> Following up on the 7.4 regression reports, here are four PCI
> IDs for which users saw the IOMMU faults stop with dmapool_align_512.
> Each patch adds one entry and leaves the default alignment alone.
>=20
> The clearest trace is from the Intel 670p. All 60 logged faults
> came from reads with a full PRP list at offset 0xf00. With the
> quirk enabled, that offset disappeared and the faults stopped.
> The ADATA test also reproduced the problem with a 128 KiB read
> when the buffer started 512 bytes into a page.
>=20
> Dmitry Bakhmatov already posted the UMIS 1cc4:6c14 fix. The
> SN8100 and FURY Renegade G5 still need a comparison that shows
> the quirk helps, so I've left them out.
>=20
> The hardware results come from the linked reports. The NVMe PCI
> driver was built for x86-64 with W=3D1 after each patch, and the
> compiled PCI ID table was checked against the original.
>=20
> Thanks,
> Peter
>=20
> Link: https://lore.kernel.org/linux-nvme/azKHUPuxkPwG0A8J@kbusch-mbp/
> Link:
> https://lore.kernel.org/linux-nvme/CAB6ZMDzz8V1Jw0v9z8eVYz=3DcScD+GyXrX07=
ggjerMOtDGuv65g@mail.gmail.com/
>=20
> Peter Jung (4):
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
>=20
> =C2=A0drivers/nvme/host/pci.c | 8 ++++++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2

Hi Peter,

The series looks good to me. A few comments:

- Patch 4: "which was 128 KiB before enabling the quirk" reads as if
the   quirk changes the request limit. Maybe just say that the queue
limit was 128 KiB.

- There is also a report of an NV2 with ID 2646:501d in omarchy issue
  24197. That can be a separate patch once someone has tested it with
  the quirk.

For the series:
Reviewed-by: Laurence Oberman <loberman@redhat.com>

Regards,
Laurence

