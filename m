Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5B6606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 13:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tV7lXKxI;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XVT0M/CA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=; b=tV7lXKxI7yqEHL
	/7k7M3PkdtT4H7xPxOFcQZIo1t5v/6WXJj7LsNgv1HvJW2+cUBgnCd9H/4Qix4AJvAQP0Y4UD+dC1
	nrhHtKg1uPIoxyfiGgLMVptt7c63LGTvnFgeoV6dfMnqCEXoVvdBeSMb+XUak00Tvwd2zdNRgSYa4
	HcPc/0h+IvG/L8ORFKVqz4J+Ip54RgKp4IWSBOXbTqjmo9vBLTv1VHlD+rPp14JTJJUFN34WI2e1U
	lNPxt/WVOtL0/o1Wp4OEs5G0hVZwfsM3/V8Idiig86kca7ni+IdkR4BYZK145Wa7LLh/CI4OrmWi2
	96IwC6B7KNuC4y+qZISQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXUI-000000041iP-3NHd;
	Tue, 29 Dec 2026 13:43:38 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXUF-000000041hc-32Lm
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 13:43:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798551813;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=;
	b=XVT0M/CAZyH0igemD4iVi7nQidhQEjY2L1konCoFxcNteO++Lr1q6vj7uNYOToVIMSbn/Q
	Gtg2PULZeySQvJwad2RRSoOPVCG39dzFE3+KI991yPMXKvn3v9bBPuJXajuVSntlBr7PTx
	HV6m76iFRZA2u4veWuANgDfx9J6hr98=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-DE_-0LnVP6iwtgNTtbIBQQ-1; Tue, 29 Dec 2026 13:43:29 +0000
X-MC-Unique: DE_-0LnVP6iwtgNTtbIBQQ-1
X-Mimecast-MFC-AGG-ID: DE_-0LnVP6iwtgNTtbIBQQ_1798551809
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243262d34fso103343986d6.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 05:43:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551809; x=1799156609;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=;
        b=AAxjGP4qBmMkUIFQWG8845F565fjk/6gMcEJxirz/81gKy7cZG9v7gUJ3pdn307Dol
         UgTE77ahrNncewI/QfiUJqCLOI6ViS0Lung1qFNf4EiJIu9iDAKBsK9/o2BrF3qljvEW
         4wC3iieSGplCY90ITExOPy4ciFCpR8MAFwNrERwbMu9FkTaz6IZofdGpg/rzMciUtEUd
         KslvNuVGkPRZkMcxnoGb8XwtAmHU5wcZeuw0nRYe/DTIBFnm6Ige20/uTlbk8v+N/omW
         +qreo2/ffUY0g9V+tgUPoIt8OH5qoZYbFqmUTeNr1baN/izRojV6tYpYmkNvaR5qsHsx
         lYbg==
X-Forwarded-Encrypted: i=1; AL+hErFUcJEBv/VIG8UUgwwCgxJ2mSgvpLCYm9cnlxrDmtt4ajSbK64W8q5s99niM5C0uxG9uKJE/lUAWGz7@lists.infradead.org
X-Gm-Message-State: AB4q+uF2jmzUGTaImef9a9fZLh/nufUqBkWzKmsRd7hMs3zmYrmn5ZYO
	HzeCKAA6CT7lGR/aHBvCEs+n4aPoCC+SMiC0hEoMZGldGo5kNqcDxXSREifpBPDTb6fYFcl8qju
	upgP4bD+ibrYu5J8x6YlDZd6yQgzEZb+dToOIRN+0Bu/O7tgKmg4HBnCEXdULRgapreLp
X-Gm-Gg: AZFdTZff89VBRsEQM/xKSPSYmyb2gif0q57pNHrdTtknZILJtp6T03Y548k/kd1RsQY
	7sWPBO5vkaK+F+dqXbnUGy5SnaKI0nkVhpb+kgREOC9cmbI2LwQaIvOvgajZXobbGkA3wxuXQYx
	+FjYp8N53zt47kO3l2QpxwqSAec06hi3kvAM54G9Ju063pSWGGAQoY7k5OOEsJm2tVfIglmezJS
	mpWiDO4W0rUfPb/pvGc1rm2srgVWSa24Sn1SxnYUBwuRWvyuUIe3VwFSYC7lnPtKfhX9KAwSZ00
	Yer6RQAMGLB/SvDXY3CvAS1xktWzKeLYP53NEJh06fatdiYpo5+AwKhYqzeHddyD5laWerJfdgb
	ZuJ6gzio8JdXgTOSLK6zbeAg+4l+aF8liPhdzMTFfkxenYf9uWrXuEODcaViK0HDdBP7B0SeNd7
	pMbWObcklcaBGAzq9PcWBkDpgqpWSFmCZcNJ/QSfmBNxsVNM37t7+alV8oCq5gDVitO5HLWGBbZ
	ww0tYXnU5BYKJNYUoqCeBVWOy+ZpLZE
X-Received: by 2002:a05:6214:2028:b0:924:8d09:fdfb with SMTP id 6a1803df08f44-9249fd9af8fmr409866626d6.5.1798551808749;
        Tue, 29 Dec 2026 05:43:28 -0800 (PST)
X-Received: by 2002:a05:6214:2028:b0:924:8d09:fdfb with SMTP id 6a1803df08f44-9249fd9af8fmr409866256d6.5.1798551808319;
        Tue, 29 Dec 2026 05:43:28 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm248341346d6.39.2026.12.29.05.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:43:27 -0800 (PST)
Message-ID: <3900ae54cba9e3637d6bbdeea2d48f253fa3d18c.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Tue, 29 Dec 2026 08:43:26 -0500
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NsV4FzxkoNcD7DMmae8CFq6uETrsFOlAUkH4OxlbSoc_1798551809
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_054335_862198_121E1BCE 
X-CRM114-Status: GOOD (  17.42  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 10:29 +0100, Peter Jung wrote:
> Hi Keith,
>=20
> Thanks for picking up the first series. I now have results for the
> SN8100 I mentioned in that thread. With the alignment quirk enabled
> on the same kernel, my drive went from 13 IOMMU faults in five hours
> to none in 16.5 hours. The request limit stayed at 1024 KiB.
>=20
> Two other reports describe the same symptom on the ADATA LEGEND 960
> and YMTC PC41Q. Both drives ran without further faults after enabling
> the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> only one fault before testing the quirk.
>=20
> Each patch adds one PCI ID. The series is based on nvme-7.5. The
> PCI driver object was built for x86-64 with W=3D1 after each patch
> and the compiled PCI ID table was checked against the original.
>=20
> Thanks,
> Peter
>=20
> Link:
> https://lore.kernel.org/linux-nvme/20261228161632.188571-1-ptr1337@cachyo=
s.org/
>=20
> Peter Jung (3):
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q
>=20
> =C2=A0drivers/nvme/host/pci.c | 6 ++++++
> =C2=A01 file changed, 6 insertions(+)
>=20
> base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
Hi Peter,

These look good to me, and thanks for being clear about the limits of
the LEGEND 960 evidence.

One optional nit on patch 1: pci.ids lists 15b7:5050 as both the WD PC
SN8050S and the WD_BLACK SN8100, so you could mention both in the
comment. No need to resend for that.

For the series:

Reviewed-by: Laurence Oberman <loberman@redhat.com>


Regards,
Laurence

