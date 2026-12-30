Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEC5606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 20:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o31Vr4X4;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LhsR03/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=; b=o31Vr4X4Hy2soX
	bjSni3H4kpyn+hcCbMXncw2nTEpmee8jIc3hvThzv/nAS6hGE4rXc/Pqq/glwn5EQdgRd5VXCGAWf
	yubhacnxd7fyGmBS1Az5D9n0bECyFQ/lci0GEanIYDnMUGIJ4wDrZIc9ScQIgyZkgVo7GO6RqSzwR
	zLWpKiY8MpxzdfbqdzCSi2vC5cxNlgEkLDiDCKcu2ZnzJyok72mqZxhAtiSCtueKXxnm8JZkZBYdr
	m7FW6RbYJsvhxxUDY91urQzj1ePb8xJXNJorWZdoeSdiDy1jmNv2pIm6xfIaTCMQo5gPYTyYkCZSt
	cuFddxGagZhVnWPLd5Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0lP-00000006P1A-3Nvo;
	Wed, 30 Dec 2026 20:59:15 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0lM-00000006P0j-2QxI
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 20:59:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798664349;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=;
	b=LhsR03/kg1zrI0E3Fg7+GPdCjDjBii5BSapWvbhSqUk0MybxvG4MJmszNQtLWR7+6h69rx
	2jf6jhfyaTSolTr6t8ZhMMTfrwib+jsIderL5aEFD+w7MWe4ePQs/nUesLwkjvFsP8TgPO
	HPBlWxtkE+QWWvg4E7miiu4UTq5ayIE=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-sulrS4gWMt-D8Iodo0KgNg-1; Wed, 30 Dec 2026 20:59:06 +0000
X-MC-Unique: sulrS4gWMt-D8Iodo0KgNg-1
X-Mimecast-MFC-AGG-ID: sulrS4gWMt-D8Iodo0KgNg_1798664346
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so1198032985a.3
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 12:59:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664346; x=1799269146;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=;
        b=VZj1WpLp+wnzbWea3a21dJgnspEedW7I5nDHQE1rgktF7qnA/daEx+s92K0V+wU4OX
         nNUckuTGuxOH9b9UA20JleM4AqZlus7Zd3tubw+it9bdUldeSc1uxyZDi9NAqziCnTxB
         z4kUibPuvToVQQhD9l6pHv2+hZbQ1lSBAQAy6j1eOt0a33q0vqmGPCcH+G7ra33aus1V
         0f6BwImmoO2jVMZeuxFFE6O4BblBnCYQqXciIKU084np17TBrJpYTV3OndODyzFA1Q+S
         da8hmcSepUPMdNPdlmRDmBqb2gx8ardpAtEQfVRnlsO/ueSGOg3vjI7BXjDfpcNq1PdS
         NMFA==
X-Gm-Message-State: AB4q+uEB/GtJs+iirocjRn/R0owaPLC0keCkx6IqH7HTPq2l7/NRRhCP
	lKye3hlnZ3O0Dlb2z/bx7VWKBz9E9igpTIWRALWi9KwJZ1aeZX9iZBj+PHiPIm6tIO+rjUAc7XA
	cDIHDDC2koLIjoBY2EdnFq2FhI4+uFX6yCrR80AmKVvJGhfDT7UnFBzpVZgoEDASxcIti
X-Gm-Gg: AZFdTZe5V+xY6cN1xn2VX9qR+elcjkE519vFtVOBN/4tEU69LYkTrdfziHqveUV4jzb
	u03bne2r3Pzpb7Cg45SN8gM+ZEn4jKCgZXCo842g8XnahfNHB0nYHytyJkoKixEFCW9uEIoWdpY
	kvSW3QiyJPWE3DtW1j++hdpbnbGlePyb8DhYj98gwovpzItm59+08ij/G+vkww4hpyZ7g/nArL7
	iKKv5lNdbg9h5jtbgS8ZGl1ZERk/o1RbLTvdaM/duHgKGTQyfyBzUjaiM1nK3LkkDIHXTZTiFKX
	6lrjA8a8KkyETYFy4MlVDXH6jacf7CKXnN1+KuNWw3AQ2TCUGoWAsRMvKZh6LZAR6yRCrRKpNri
	CgWOsvkGxsf7Zo0i4J5JLvxczwmt7OXRtDaVqNJMx38WxQmW+Z/D5mWJFzhSZTzDjTdIdM0rGcW
	zuy/wEd8YaMlux7BHr5gAdxzWaPt+fEe8FAYMEYKlGkAm8d/kmIal3KDeFmRVwFX3d+0a/nyAX4
	kDvXLIBJ6W6RMVoHTBtX6D76X8+QyI/wGiwTZ1sAS9NpCLJcH2/quQ6UUQ=
X-Received: by 2002:a05:622a:60f:b0:560:83fa:fbb4 with SMTP id d75a77b69052e-5608f491640mr482306511cf.58.1798664346208;
        Wed, 30 Dec 2026 12:59:06 -0800 (PST)
X-Received: by 2002:a05:622a:60f:b0:560:83fa:fbb4 with SMTP id d75a77b69052e-5608f491640mr482306231cf.58.1798664345784;
        Wed, 30 Dec 2026 12:59:05 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm291736966d6.25.2026.12.30.12.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:59:05 -0800 (PST)
Message-ID: <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>, Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Wed, 30 Dec 2026 15:59:04 -0500
In-Reply-To: <azU994KxLUY8pdgr@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
	 <azU994KxLUY8pdgr@kbusch-mbp>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vFNAMZkS7kIvsk9zC0xB8D41UV_B3fQ5HbZqnNdisP4_1798664346
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_125912_722354_AE1B59A2 
X-CRM114-Status: GOOD (  32.94  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> On Tue, Dec 29, 2026 at 10:29:11AM +0100, Peter Jung wrote:
> > Hi Keith,
> >=20
> > Thanks for picking up the first series. I now have results for the
> > SN8100 I mentioned in that thread. With the alignment quirk enabled
> > on the same kernel, my drive went from 13 IOMMU faults in five
> > hours
> > to none in 16.5 hours. The request limit stayed at 1024 KiB.
> >=20
> > Two other reports describe the same symptom on the ADATA LEGEND 960
> > and YMTC PC41Q. Both drives ran without further faults after
> > enabling
> > the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> > only one fault before testing the quirk.
> >=20
> > Each patch adds one PCI ID. The series is based on nvme-7.5. The
> > PCI driver object was built for x86-64 with W=3D1 after each patch
> > and the compiled PCI ID table was checked against the original.
>=20
> I did a little more digging into dmapool, and there historically was
> an
> off-by-one error there that prevented vending out the last block in
> each
> pool page when blocks are smaller than a page. That's fixed now, so
> the
> driver can get the last block.
>=20
> Considering the wide spread breakage here (shame on those
> vendors...),
> perhaps we should reintroduce that accidental behavior. This would
> waste
> 1 out of 16 elements for everyone (as before) rather than 1 out of 2
> for
> the broken devices using the current quirk.
>=20
> Before I propose a driver change, could you check whether this
> reproduces on your drive? It needs a kernel without the
> dmapool_align_512 quirk for your device; remove any nvme.quirks=3D
> override too.
>=20
> This is read-only and safe on a system disk. It needs an IOMMU to
> show
> anything, which you all have:
>=20
> =C2=A0 echo 0 > /sys/module/nvme/parameters/sgl_threshold
> =C2=A0 fio --name=3Dprp --filename=3D/dev/nvmeXn1 --readonly --rw=3Drandr=
ead --
> direct=3D1 \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --ioengine=3Dlibaio --bs=3D128k --iomem_al=
ign=3D512 --iodepth=3D64 --
> numjobs=3D8 \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --norandommap --time_based --runtime=3D60
> =C2=A0 dmesg | grep -E 'IO_PAGE_FAULT|DMAR'
>=20
> I still don't like the idea of a driver change to work around this
> because we still have the same problem with 2M transfers on the large
> pool that doesn't have a work-around option that allows going larger,
> but maybe large transfers are already not supported by these broken
> devices anyway.


Hi Keith,

Not using the last block sounds like a good approach to me, and better
than adding an ID for each drive.

On the 2M question: the request limits reported in these threads are
256k
for the Intel 670p, Kingston NV2, ADATA LEGEND 960, YMTC PC41Q and FURY
Renegade G5, and 1024k for the SN8100. So at least those should not get
to a full list in the large pool.

I'm happy to test a patch here for regressions.

Regards,
Laurence

