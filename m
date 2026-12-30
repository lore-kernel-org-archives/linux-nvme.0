Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104A3606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 17:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4LiQeC8w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNkZTj3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xnGdBtwlv0ZENcKA5NjJe9shjvKY1owSTm3jjXU4t18=; b=4LiQeC8wc9sKRG4nMAwACOtiWl
	F6vcs87aosqeX/VuR6fb4sqoH5rz8n2ewTlITj35sSZSCrs9XYck/bn4fK9WURj9dk5yi8ac4KgfG
	MWm42ybVzaDfggSqnhxtVVQizyBYFb62RQq+K4+nwIZz1bwwgU+NXdJc2YHW8aN1Yl/ec8gT0I+LZ
	asFdPrsnWlUHQPQI8EbhFrA4xW3I7JZOj5G0aA3kmQM2p0+UFsUdaaETHSB/+rm+RN4resevO6CSP
	tP2IzL3rNHy03MI27NNkk5WT62G7EIJvMtrCqPKTU1D2ODHk4nvTVa6q7SteEe9Vd07U58NLvZzbJ
	3PlGmlDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixOF-000000067Kc-15Ek;
	Wed, 30 Dec 2026 17:23:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixOD-000000067KR-44Jv
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 17:23:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A28C2437EF;
	Wed, 30 Dec 2026 17:23:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 450A71F00934;
	Wed, 30 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651385;
	bh=xnGdBtwlv0ZENcKA5NjJe9shjvKY1owSTm3jjXU4t18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNkZTj3jNdRYWnFE3Kg6pKNoRCwR47taUj9CcBBMZu8MMuT8CdXKN6rTxgNBxdKPx
	 zT76buUljIokB3OZuse2wU1bHSInFxoCk42vRIiP5SeLT/DEAuUqd1SMUrOy/MQiOR
	 SjHynxG6p9qAH1++ftGGWdKyPcAPNZpZqkrVZYqwa1O7lngnjHhJeIgE6Cmz7b9d/C
	 8SfUTtzpuf6YYiyf7JMDUPrsZkuvqU+lQ1pQAH6K2R6+SBRFkSw2zptfflKNQhzE8+
	 9DyFBU1Rj0zPL9feBbWrZ+wKyHAQsU1icdQXatk+7MvBUruclS2MjCboTIqzJazG6Y
	 ZoCA2JJRqbnJQ==
Date: Wed, 30 Dec 2026 10:23:03 -0700
From: Keith Busch <kbusch@kernel.org>
To: Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azU994KxLUY8pdgr@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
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

On Tue, Dec 29, 2026 at 10:29:11AM +0100, Peter Jung wrote:
> Hi Keith,
> 
> Thanks for picking up the first series. I now have results for the
> SN8100 I mentioned in that thread. With the alignment quirk enabled
> on the same kernel, my drive went from 13 IOMMU faults in five hours
> to none in 16.5 hours. The request limit stayed at 1024 KiB.
> 
> Two other reports describe the same symptom on the ADATA LEGEND 960
> and YMTC PC41Q. Both drives ran without further faults after enabling
> the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> only one fault before testing the quirk.
> 
> Each patch adds one PCI ID. The series is based on nvme-7.5. The
> PCI driver object was built for x86-64 with W=1 after each patch
> and the compiled PCI ID table was checked against the original.

I did a little more digging into dmapool, and there historically was an
off-by-one error there that prevented vending out the last block in each
pool page when blocks are smaller than a page. That's fixed now, so the
driver can get the last block.

Considering the wide spread breakage here (shame on those vendors...),
perhaps we should reintroduce that accidental behavior. This would waste
1 out of 16 elements for everyone (as before) rather than 1 out of 2 for
the broken devices using the current quirk.

Before I propose a driver change, could you check whether this
reproduces on your drive? It needs a kernel without the
dmapool_align_512 quirk for your device; remove any nvme.quirks=
override too.

This is read-only and safe on a system disk. It needs an IOMMU to show
anything, which you all have:

  echo 0 > /sys/module/nvme/parameters/sgl_threshold
  fio --name=prp --filename=/dev/nvmeXn1 --readonly --rw=randread --direct=1 \
      --ioengine=libaio --bs=128k --iomem_align=512 --iodepth=64 --numjobs=8 \
      --norandommap --time_based --runtime=60
  dmesg | grep -E 'IO_PAGE_FAULT|DMAR'

I still don't like the idea of a driver change to work around this
because we still have the same problem with 2M transfers on the large
pool that doesn't have a work-around option that allows going larger,
but maybe large transfers are already not supported by these broken
devices anyway.

