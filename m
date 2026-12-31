Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AB6606A683
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 14:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=as4T/Adl;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jA4UKtE0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CgIe6J0Nb07FnecXx7W8z+wwkd9mmIU3Alw3gHM3Svs=; b=as4T/AdlwRd+bv
	G4HEPyri8206ggOnbp9Z7uc4BIOKkXXyn4GPk/QYTK5psG2FsYjuR9jdbzL1/34RggCf5Gk6HZwu8
	dflvOzbtXGdmYHxN4mq/HNHRJ11yQ8w6LvuaR2AM3gGtDBHfbl+SQeM13rAFOJ3kR54u9QOvl1LOd
	usZuZhV15pOhM2V/yACtp0L4scRqm5kn/voofv8a4LPkWqVTmkU6u/zHglC5t2MBaFLeGgB2LgDwl
	wo52MiohNwOYFxxkV58BfR+yBr3qp6jUtVzoIXChqA/VhQSW+ff5za3nsPosqWCobZrvc0ri1BAwE
	PKo5LGNllCe57b2AfbwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHJ6-00000000CES-0g6Q;
	Thu, 31 Dec 2026 14:39:08 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHIz-00000000CE5-1ZGA
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 14:39:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798727939;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CgIe6J0Nb07FnecXx7W8z+wwkd9mmIU3Alw3gHM3Svs=;
	b=jA4UKtE03I4wEwZ+WPi0mvsUvGl3wZYVzKtA3OL3UCM3wataxMZn82djB6NID/lks0+oy3
	v9SKdlWawxFvv84df38v4eMdaSsGgfSs49qr7q+WMJtaK3v9AXYYsxnNO8SMz8DI2MActt
	BmDEb47sR8hOJ05bExUDY/4yxLBgKKI=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-92-Ep3yem7TMc-Ybm7FfGLWUA-1; Thu, 31 Dec 2026 14:38:57 +0000
X-MC-Unique: Ep3yem7TMc-Ybm7FfGLWUA-1
X-Mimecast-MFC-AGG-ID: Ep3yem7TMc-Ybm7FfGLWUA_1798727937
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso1798153785a.1
        for <linux-nvme@lists.infradead.org>; Thu, 31 Dec 2026 06:38:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727937; x=1799332737;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ByiPZHQyHKV5uLYJwyVb33xeapmN0tHqj6cEaWoprbE=;
        b=hljdzNG9mV/D87bF4SMV+KLQjRJvqHQnvGJ4jaTh2h4Xj3IR+rEZqFDLsFn3yirxP3
         deTOEUUEKop767MiZrTNOts2HhC9H/CRLdS1ckbLmreDdmXsvzTHj1dR6wb9RcyS0yHD
         kVtBwU+6BD8huZD71Co84qdI/z10vULNEx7Rz5l2+0KznEtBgEYCKhJQSNIBAkm9ZoKx
         9LrwahMF8bqgXBGo3uhs0ob/B5GQ0ls5yPt9b/SmOoxoAHLOtI/Ul55RRc0ckdXVA8KM
         lzpvXrXCIA6BYeUgBy0/aJPa2IOE0VLUtgkC5w+IeYzyAE80oYIus6YZ+nccYV/YEhHc
         j4/Q==
X-Forwarded-Encrypted: i=1; AL+hErH4v07JSwW7bSM0MvsmHw+s2KUDSRmloPK5acHz4bHPcYmlczIeG69n5rdpm7JzBhbqQlhMjnjDfRTG@lists.infradead.org
X-Gm-Message-State: AB4q+uF9sL1iENUunkZKXQ8Kbw+tcqxREn11eYsqCaswgUqd+MfnkAzn
	P/bXOHuULnTGmWz4f5UD83cSXBI4k95SrB73Xq70ijKLOf0j+cUJTFwUN5Hol5on/7H8OEea2Jr
	Uz18cRHw5vjb7OC7tVT6zNCB6+rjD/+KJcybPo7keM0BONcWLKy1NrVf0RIileIqH/mq3J81kgB
	Iw
X-Gm-Gg: AZFdTZdliGknEmCD/7ouGP32l+1s4NpEKGziHyjaR+vpJEb5N+4QzrmM4jFIAjOUi7a
	/JaiGOa5GJQnxuqVkTpVajpjj018lVOh4AeFxxImBAGuuUg3wXNDE8atYaPxYOy2Z22YnMEY6OJ
	Fal4B2J+8cfvzRieb6dPgARiirWK7MVR7p7iA2BoevgMwpca7wohLi3JULQKmGDs6w4GtOzndks
	Z6xgOsqoOpbhL5yH7ZEI65wQiB41072nharz8UXfgSx3Ju06jv7ZvkcrbBDo4ctrwIBeWwtjxAI
	OkgHNUiB5Z8sICOwUyAr0YE5G2QjtDYFXlj9Fmri+V1w+LjGu42QRWXjJNa9xA7ewdrFzvbWds9
	LOvmsQmCuqf9L19YRbgqBqflMlT7ZwQkrDi4a70Gx9sZXHZIaBC9L2hLLYlvkDgySMI7WajLsG9
	ajUE37J0JYHXPuL7mwlomdWMu/deptJi3OLsyshgI7FZ2ycpPtJy93k5M6aQEl7wz0mScYlCIoA
	xNcJG9WC7ECkghxXOJdiHhJgINInCcxBJ5usEyK2P+DHma0j5HrR0Dw7eg=
X-Received: by 2002:a05:620a:4514:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9562c2ecc02mr5255828485a.26.1798727936696;
        Thu, 31 Dec 2026 06:38:56 -0800 (PST)
X-Received: by 2002:a05:620a:4514:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9562c2ecc02mr5255823185a.26.1798727936162;
        Thu, 31 Dec 2026 06:38:56 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm2841914285a.8.2026.12.31.06.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:38:55 -0800 (PST)
Message-ID: <cdfc68f63d4aed56b1c382f1c45118c5e9c6b233.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org, Jens
 Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>, 	regressions@lists.linux.dev
Date: Thu, 31 Dec 2026 09:38:54 -0500
In-Reply-To: <azV9TsMyzxx-WbTp@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
	 <azU994KxLUY8pdgr@kbusch-mbp>
	 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
	 <azV3xCW3bXCo47jd@kbusch-mbp> <azV9TsMyzxx-WbTp@kbusch-mbp>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HhX_3kLRXYhlHZOADUZ2KoVUkoNYTl_lAc43jgj_3WU_1798727937
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_063901_489404_367A2629 
X-CRM114-Status: GOOD (  23.91  )
X-Spam-Score: -4.4 (----)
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

On Wed, 2026-12-30 at 14:53 -0700, Keith Busch wrote:
> On Wed, Dec 30, 2026 at 02:29:40PM -0700, Keith Busch wrote:
> > On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> > > On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> > > Not using the last block sounds like a good approach to me, and
> > > better
> > > than adding an ID for each drive.
> >=20
> > Yeah, I underestimated the affected devices, so your previous
> > suggestion
> > really was the better option. I've got a couple of idea testing
> > right
> > now, I'll post something soon.
>=20
> This is the simplest patch that should do it. This would be followed
> up
> with removing the quirk.
>=20
> The trade off is we had the small pool optimization for 2 to 32 PRP
> entries, but this caps that optimization at 31; seeing 32 will now
> allocate from the large pool that always starts on a page boundary,
> same
> as seeing 33 entries.
>=20
> ---
> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index d594160b14e51..2be8288ec7a85 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -894,7 +894,7 @@ static blk_status_t
> nvme_rq_setup_dmabuf_map(struct request *req,
> =C2=A0=09=09goto done;
> =C2=A0=09}
> =C2=A0
> -=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=3D
> +=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
> =C2=A0=09=C2=A0=C2=A0=C2=A0 NVME_SMALL_POOL_SIZE / sizeof(__le64))
> =C2=A0=09=09iod->flags |=3D IOD_SMALL_DESCRIPTOR;
> =C2=A0
> @@ -1149,7 +1149,7 @@ static blk_status_t
> nvme_pci_setup_data_prp(struct request *req,
> =C2=A0=09=09goto done;
> =C2=A0=09}
> =C2=A0
> -=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=3D
> +=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
> =C2=A0=09=C2=A0=C2=A0=C2=A0 NVME_SMALL_POOL_SIZE / sizeof(__le64))
> =C2=A0=09=09iod->flags |=3D IOD_SMALL_DESCRIPTOR;
> =C2=A0
> --
Hi Keith,

I tested this on v7.4 with four Intel 660p and a Samsung 960 EVO,
intel_iommu=3Don. These drives don't show the problem, so this is a
regression test only.

- 128k reads at a 512 byte buffer offset (32 entries) now use the large
  pool, 31 entries still use the small pool.
- About 9.6 million of those reads with a data compare on the 660p, no
  bad data, no faults, and the same throughput as before.
- 4G of the same size writes with fio verify on the 960 EVO, no errors.

Tested-by: Laurence Oberman <loberman@redhat.com>

One question on removing the quirk: the Micron 4100AT commit says that
drive fetches PRP lists in 512 byte strides. Could it still read past
the page with a shorter list in the last block? If so, that entry may
need to stay.

I had AI assistance (Claude) with the testing.

Regards,
Laurence

