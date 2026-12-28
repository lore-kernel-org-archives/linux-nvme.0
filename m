Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFF6606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 21:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t7Dd5aC4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cZBwkrLoJmskII2PFuQTPXXE2aDzaNcnW8ytx7/fs1c=; b=t7Dd5aC4/mnobk7kG3WM6L/YVz
	PZa/Xal9Y2hk1QBtvYv++j/hhdIZQxzlWHtqGkjIPt25oGCiCQ6sWdrHfTVUHd/pMLHBDx3D60oJr
	51cTh4fdk3cb1dz7sn92/eeoFjPnEOmrbnhl6xHZOFgCN1Id5wnqQiRQDN+aKC9au3o/ZCXURbq26
	kiGhp4aY0S/lUMrihPYh6egi6Q/NenZA6Nse9Oscrr7UfrHigILXP15wuUe//b8pvOHYBggCpg/9v
	0DJLHqPcEW6wqx5vLfAxjyrJ1hxRuf0LtLiQaTJrdSzaXNnP1AExsUlrznQgGbnZFolXsfjUkFYPm
	RCZJjTuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHvv-00000002stj-2vc3;
	Mon, 28 Dec 2026 21:07:07 +0000
Received: from mailout1.hostsharing.net ([2a01:37:1000::53df:5fcc:0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHvs-00000002stA-2dxL
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 21:07:06 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 349BB133;
	Mon, 28 Dec 2026 21:57:46 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1B33A6000334; Mon, 28 Dec 2026 21:57:46 +0100 (CET)
Date: Mon, 28 Dec 2026 21:57:46 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Len Brown <lenb@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	linux-acpi@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below
 VMD
Message-ID: <azLNSteL5rkusuI1@wunner.de>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_130704_812247_62613F60 
X-CRM114-Status: GOOD (  11.55  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:11:31PM +0000, Szymon Durawa wrote:
> Storage devices below Intel VMD have no ACPI companion of their own, so
> acpi_storage_d3() ignores the StorageD3Enable property that firmware
> puts on the VMD controller, and the drives stay in D0 in s2idle.
> 
> Patch 2 reads the property from the companion of pci_real_dma_dev().
> Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
> Patch 2 depends on patch 1, so it would be easiest to take both through
> the ACPI tree.
> 
> Szymon Durawa (2):
>   PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
>   ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
>     VMD

Reviewed-by: Lukas Wunner <lukas@wunner.de>

