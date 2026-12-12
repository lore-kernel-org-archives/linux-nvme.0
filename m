Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C844606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 18:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmlJarX3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9CUGSgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l98HMGe11bKShLDWSAabD8uZx72+5Y51Op4R5+71gWc=; b=EmlJarX3hFCeyLuT396EWBEim4
	j0PPbhf/L4586z+PJdtcZJNNIiu6B2qDU6kh1e7G8bYfbtiVaWXxGueKcXxg7FPqh+7hOsk7IVGjm
	Lc7BwQFNRU7WK5v8gU3fdw267Afewa7IW62nfvOjJFarx9n6kNVdzpd0ITWifTgYfKaWGaoCG1u2e
	6Tw8gw+HDcCAqEiE1F/tcRPZ+LbiDn1CHxWSZ5QS94h5Mqs6JOknEKsQB4kxqC5VZ+Ru0V8OPCIFb
	l6ZzZ+OUSs26EY58aSoyDfaD27ELCkfOBpdbREZ+UpZ6Ry4uG6Vrwjvrxsl3QLulQtUObHlcEJ40F
	oRBajZNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSHF-00000003Tv3-2kkx;
	Sat, 12 Dec 2026 18:57:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSHD-00000003Tuw-3out
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 18:56:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0687561C69;
	Sat, 12 Dec 2026 18:56:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAC41F01564;
	Sat, 12 Dec 2026 18:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101818;
	bh=l98HMGe11bKShLDWSAabD8uZx72+5Y51Op4R5+71gWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H9CUGSggAzsm02GFIBNOWU6eQvniJNfQJyioSrMev877HEwFKnf7edrgRNH5Fl7Cs
	 maWIMBGd3IpgWNgFQjaxkMEhx+qauWD6ZFyL4Ov1pAmISDTFqCsDsVH1YGI3V4zcGl
	 kWtS9a/XXnDasslKgmGXLKi0XUsxZOvC1i43H54ky92YDVwn3RK0IA+vD4oo0+o8k/
	 U0wdQfDv4N9swFY+3GsT5bDQrlEZlBuKFnJ22rL2lN4mV7ll2troFlDFU8fzuRTHGa
	 i/V+pflSQwdBHtRxmj7aQo7Jp5Ac84kJd0mcDeTQZ0wd9USfa/KN0zn3CHC+f5aUVN
	 31nYcqlY4hBKg==
Date: Sat, 12 Dec 2026 11:56:57 -0700
From: Keith Busch <kbusch@kernel.org>
To: Julien <nospam.kernel@gribouille.eu>
Cc: linux-nvme@lists.infradead.org, linux-block@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Subject: Re: [BUG] nvme-pci: invalid CQEs (genctr mismatch) and ext4
 corruption, then panic in blk_mq_complete_request_remote (WD SN7100,
 7.4-rc4)
Message-ID: <ax2Y-elpCPhlgq94@kbusch-mbp>
References: <179700979056.283835.5358367543506082107@gribouille.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179700979056.283835.5358367543506082107@gribouille.eu>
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

On Fri, Dec 11, 2026 at 06:30:44PM +0100, Julien wrote:
> A laptop running a v7.4-rc4 based Debian kernel logged a burst of invalid
> NVMe completions on two I/O queues, then ext4 metadata errors on the same
> drive, and panicked about 4 seconds later in the NVMe completion
> interrupt. This has happened once and I cannot reproduce it on demand.
> It has not been tested on a vanilla kernel or on v7.4-rc5/rc6.
> 
> Kernel:   Debian 7.4~rc4-1~exp1 (v7.4-rc4 based), PREEMPT(lazy)
>           Taint W only, from an unrelated amdgpu DC warning
>           (dc_dmub_srv.c:1755) about 28 hours earlier.
>           Command line includes amd_iommu=off. I/O scheduler: none.

Either:

 a. The device is buggy and wrote junk into the completion queue
 b. Some buggy software with system wide memory access scribbled on that
    completion queue (seems unlikely as that's a hell of a coincidence)
 c. Some other buggy device in your system DMA'd garbage into the
    completion queue

I think "a" is most likely. We generally can't do much about that unless
we know about some vendor quirk that can let the OS fence off some
behavior that triggers some errata. Firmware fixes are usually your best
option there, so check if there are updates available for your hardware.

Does your laptop actually have an iommu? You have the iommu option
turned off, so if you do have one, turn it on by removing your "off"
option and not passthrough (iommu.passthrough=0), and see if it goes
away. That would help rule out "c". But if you can't readily reproduce,
it may be hard to tell.

> My reading is that the drive (or something on the completion path)
> posted completions for command IDs that were not outstanding, the 4-bit
> genctr check rejected most of them, and the two that happened to match
> an idle request caused the WARN and the oops. The patch "nvme: reject
> completions for requests that are not in flight" (Chao Shi, linux-nvme,
> 22 May 2026), found with an emulated device, appears to cover the
> panic part; I could not find a later revision or a merge.

As for the "not in flight" patch: it was rejected. The driver can't tell
a bogus completion from a real one, and your log shows why that matters:
the ext4 corruption came before the crash, so junk completions were
already being accepted as successes. Crashing is better than data
corruption.

