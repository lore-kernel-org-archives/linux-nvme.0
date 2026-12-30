Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A63A606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 21:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T+/2fg9h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd42PG3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lLyJVcFcpjzyr7cVOkycnHVp33s7+PPrQTC2K5adYoc=; b=T+/2fg9hJHulWho0g786bCDLOm
	PacqhTFZ8iKvx4ErZcPoSUKUYAkjQtSjufewp8A3HDtY7oa0a5IE/aDiQvsUzsb4VrzDIhH/JoeOl
	NG+n3hYjQGE0MPZWpw8JrFJyyH8u+xpYkfyQhP5MEGgq5eITMZNjEjS9UCyluBiNipkU/jeNuXlpJ
	1L2583IqLx2S8vD40nVIPPDxUreO7BkJg6xSeYbyU5/prd19hv+vtjdxGbvxuzFgddUgMbqtwhYrh
	QgHVWN7E/1XbC1SuZFx1fAuT32cVz49zPSLHtkToD0Qu0aVBxL8IPw7izj1mb7fAHI/kewrwCQ0GX
	oLSaj70Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1bm-00000006RFO-1z7O;
	Wed, 30 Dec 2026 21:53:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1bl-00000006RFC-16rQ
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 21:53:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4FDD5600EA;
	Wed, 30 Dec 2026 21:53:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7501F000DA;
	Wed, 30 Dec 2026 21:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667600;
	bh=lLyJVcFcpjzyr7cVOkycnHVp33s7+PPrQTC2K5adYoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jd42PG3PqrwvM2j58lV5lTYE4aKNQSF3Fjx82ULGIQ3qP/XrbqAq71QSLkj1g/+OA
	 2lJyyY07OjTMWaBhEqOPEUfpebam66WEEAwpYif/BrFbc67CxOTAQwb/LYpWiiEjdT
	 bAJipXmCJGkz5e0EcCVJXIwbzBW+ceEjL28wtdL/4y+kjJ+4ZaOM0VkIWSLaWKl8jp
	 xZedi3JTnjmpJ49t220NwnK61L41Xy/FK9nz6ETiRXbBuf2uNahXiIOcVMWhv6FJuD
	 A7bvGspiItA08MpA7DeTC4kkPY8EpsrfgXg31WtAEodaeqaDfZtnGi9PiljMXWLJoo
	 oMGgAqaSroFtQ==
Date: Wed, 30 Dec 2026 14:53:18 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azV9TsMyzxx-WbTp@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
 <azU994KxLUY8pdgr@kbusch-mbp>
 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
 <azV3xCW3bXCo47jd@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azV3xCW3bXCo47jd@kbusch-mbp>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 02:29:40PM -0700, Keith Busch wrote:
> On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> > On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> > Not using the last block sounds like a good approach to me, and better
> > than adding an ID for each drive.
> 
> Yeah, I underestimated the affected devices, so your previous suggestion
> really was the better option. I've got a couple of idea testing right
> now, I'll post something soon.

This is the simplest patch that should do it. This would be followed up
with removing the quirk.

The trade off is we had the small pool optimization for 2 to 32 PRP
entries, but this caps that optimization at 31; seeing 32 will now
allocate from the large pool that always starts on a page boundary, same
as seeing 33 entries.

---
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e51..2be8288ec7a85 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -894,7 +894,7 @@ static blk_status_t nvme_rq_setup_dmabuf_map(struct request *req,
 		goto done;
 	}
 
-	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=
+	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
 	    NVME_SMALL_POOL_SIZE / sizeof(__le64))
 		iod->flags |= IOD_SMALL_DESCRIPTOR;
 
@@ -1149,7 +1149,7 @@ static blk_status_t nvme_pci_setup_data_prp(struct request *req,
 		goto done;
 	}
 
-	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=
+	if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
 	    NVME_SMALL_POOL_SIZE / sizeof(__le64))
 		iod->flags |= IOD_SMALL_DESCRIPTOR;
 
--

