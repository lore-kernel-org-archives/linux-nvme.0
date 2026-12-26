Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC97606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 19:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h4HjTBJz;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SVqvi1a9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=; b=h4HjTBJz5IBNqB0E/VS/3VDbPd
	LNhbmzEYMdzJ4Gd/P+DkuJnpWcUl7dcDsOML0I90lGaSZjri2cMmenJVD4CwbOX5MMsS9whAoWyyD
	t767JjrESM+WaroDyRqGYyBqVHthpQBFJeE139BAQnPrKpfarx0YxUXHjv4HnV6umgeFtqCS/Ka7/
	hYgVl+8uqOocOBVJBXqdTXkFWYy4jYvTC2/JJFA6uAPVfkFeaZNU7+59EbnFlLnnlzK1f5R+rPkKB
	DRFehlSrCYcmLNq2siWSv0JvAZ6iL0rU9BM88GIZKRqUvCOxAJEQeHvHV57nlKGuYMQcPzXrfluz0
	SjbY8wEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXsQ-0000000094N-2Oni;
	Sat, 26 Dec 2026 19:56:26 +0000
Received: from mail-43166.protonmail.ch ([185.70.43.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXsM-0000000093l-3eM2
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 19:56:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798314977; x=1798574177;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SVqvi1a9CHQQupDZSlrQffimVI2zEtQv1LqKeFKYVyxlndwN8LlbxjxczYNuNC814
	 qFqiI/Ac27LRPmyRNe8l6zPD84Q+zKQrJakeKq4qQAmantoG0UJd0bxGbZoTKsZ0k6
	 DJN4OaSswoPQh42HW9K6OeapxWfcGhS/BkECsiuu4dw5MGL+sWNcR+9Ll3+ia7gYcp
	 H/7P7jJMzxyg341M7bppjBbUX07gLpdy2mXcxeZc+j1hq9XLB9e7YWJWrBmf+ldRNB
	 +ci/4LTYtrK1eJkKI7gYlFdPr5kkUqoiBexe7Q6z2+XzoCmDivdQPWNiyq27+FLol9
	 zf0/FjzZGaHiw==
Date: Sat, 26 Dec 2026 19:56:13 +0000
To: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>
From: BadgyHedgehog <BadgyHedgehog@proton.me>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Kingston NV2 (2646:5017): IOMMU page faults on 7.4, fixed by dmapool_align_512 quirk
Message-ID: <z9X39ZW_RD7Ta0u5QaexrUpJr56-wESoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmSWo=@proton.me>
Feedback-ID: 229614647:user:proton
X-Pm-Message-ID: 2e878d0d0567b2c86749e282de6f9e22eb746f05
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_115623_579270_7877E6E5 
X-CRM114-Status: UNSURE (   5.08  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

since 7.4 my Kingston NV2 (SNV2S2000G, SM2267XT, DRAM-less,
PCI 2646:5017, firmware SBM02103) causes AMD-Vi IO_PAGE_FAULTs
under heavy I/O:

  nvme 0000:02:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=3D0x000f ad=
dress=3D0x81d60000 flags=3D0x0050]

I got 164 of these in about 5 hours on 7.4.0. On 7.3.x there were
none (max_hw_sectors_kb is 128 there, 256 on 7.4), so my guess is
it started with 2e8e30b3cf9f (the revert of the max_hw_sectors
clamp). I haven't bissected it.

Booting 7.4.0 with:

  nvme.quirks=3D2646:5017:dmapool_align_512

the quirk shows up in /sys/class/nvme/nvme1/quirks, and I got 0
faults over about 3 hours with 1.7 TB read and 180 GB written.
A btrfs scrub afterwards found no errors.

This looks like the same thing as the Micron 2200, KIOXIA XG10d and
UMIS AM6B0 that got this quirk in the 7.4 cycle. Could 2646:5017 be
added too?

The Kingston NV3 (2646:5028) seems to need it as well: CachyOS
added it to their kernel after a user reported the same faults:
https://discuss.cachyos.org/t/40636

System: AMD Ryzen 7 9800X3D, Gigabyte B850 AORUS ELITE WIFI7 ICE.
The kernel is the PikaOS build of 7.4.0, not vanilla.

thanks and greetings,
Ben

