Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F365F606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmNOCcoq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoMzaSZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wPjUk/CaXmCje19j4/5VFgBhwhc5KAYo/STqtn0m8g8=; b=EmNOCcoqqtPXQy
	AhcvILDX+D1tknRtXDU8l+sAoPVnQozDk+nfhTQtZMG72MtFY6Ow2P3zD1I0OVSwEaFkjVal5ZtSZ
	I0kqeo0ME3c0Gez3eBDq5evXKdiISsfcFIX8QdAUFQwmvhGqRwvWgAIK/sb9Alu4q9GyMi+Jr8/MK
	gSnwehgKC2FvsQDMAN4CP9m4ZTYQuRAhzZA2NtCVL84aeitM6wPHRDofm/dTUHhvjvDf9NUr9vxFN
	92jACoZkh06iljihylggvR11vxIC8JUdYoQHnRL+960StpuzN6sMsIOjiAjx3OUJ5fjMO813wWs7F
	M7NrawEjwDIc1h0I872g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzu0-00000002cTa-2iIf;
	Sat, 02 Jan 2027 14:16:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjztz-00000002cTP-0qvL
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:16:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE72740BEE;
	Sat,  2 Jan 2027 14:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2EC1F000C4;
	Sat,  2 Jan 2027 14:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899370;
	bh=wPjUk/CaXmCje19j4/5VFgBhwhc5KAYo/STqtn0m8g8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NoMzaSZg+YmaZdPLYOGWG8BfLrslvf+Btkaz5dD7NXA0HnyoLBXVXb3n32lzVW6pT
	 LVnEyxWujBr4szwF8rIfxUfA88Y3+FGJSGpIWlrqQGgeXkMqtLlE8C6eSazMhsH4k4
	 IqYBeBysOk1UpasPIHr2B5IZSjKeMhzz6foMdbqIM2VQM5aRpxHX/zfEaF8ZOHdib5
	 yJ/x6WDPo9xNQobKnHwqQ4EuW6+2xUw8vLDCowuzKqoq85xxmh9Pn/Iehzs8ixUtlk
	 2Gypy0PbV3Pml690c7VLX53YFFCmfK+lCtTpsiqepNrbNjSKBNhdpb4O80T939XV8g
	 7V1zrtCMhMCsQ==
Message-ID: <sashiko-outbox-295522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] nvmet: zero the data buffer of passthru commands
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135921.307144-6-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
 <20270102135921.307144-6-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:16:10 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvmet: race on ns->head->features in
  nvmet_passthru_need_zero()
- [Medium] nvmet: nvmet_passthru_need_zero() zeroes all extended-LBA
  reads on hot path
- [Medium] nvmet: DMA_FROM_DEVICE invalidation discards nvmet_zero_sgl()
  zeroes
--

commit f28060cce0817a3546fe18f5b3f70ff701e0f555
Author: Hungyu Lin <dennylin0707@gmail.com>

nvmet: zero the data buffer of passthru commands

This commit zeroes the SGL data buffer in nvmet_passthru_execute_cmd()
before submitting data-returning passthru commands, skipping reads on
non-extended-LBA namespaces whose length has already been checked.

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index 0c13415aa97c7..d918e927ef7e2 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -405,6 +405,18 @@ static u16 nvmet_passthru_check_admin(struct nvmet_r=
eq *req)
>  	}
>  }
> =20
> +static bool nvmet_passthru_need_zero(struct nvmet_req *req, struct nvme_=
ns *ns)
> +{
> +	if (!req->sg_cnt || nvme_is_write(req->cmd))
> +		return false;
> +
> +	if (ns && req->cmd->common.opcode =3D=3D nvme_cmd_read &&
> +	    ns->head->lba_shift)
> +		return ns->head->features & NVME_NS_EXT_LBAS;
> +
> +	return true;
> +}

[Severity: Medium]
Can this second unlocked read of ns->head->features race with a sibling
controller rescanning the shared nvme_ns_head?

In a multi-controller NVMe subsystem, nvme_update_ns_info_block() only
freezes the scanning path's queue, while nvme_configure_metadata() clears
NVME_NS_EXT_LBAS in shared head->features in place before restoring it:

CPU0 (ctrl_A / ns_A)              CPU1 (ctrl_B / ns_B)
nvmet_passthru_execute_cmd()
  nvmet_passthru_check_rw()
    reads head->features (EXT_LBAS set)
                                  nvme_update_ns_info_block()
                                    blk_mq_freeze_queue(ns_B->disk->queue)
                                    nvme_configure_metadata()
                                      head->features &=3D ~NVME_NS_EXT_LBAS
  nvmet_passthru_need_zero()
    reads head->features (0)  <-- skips nvmet_zero_sgl()
                                      head->features |=3D NVME_NS_EXT_LBAS

When CPU0 observes 0, it skips nvmet_zero_sgl() on an extended-LBA read
that nvmet_passthru_check_rw() already accepted, allowing stale kernel
memory to be returned to the remote host if the controller strips PI.

Returning the zeroing decision from nvmet_passthru_check_rw() (and
updating head->features without clearing live bits in place in
nvme_configure_metadata()) would avoid the race.

[Severity: Medium]
Does nvmet_passthru_need_zero() need to zero every read on an extended-LBA
namespace?

Under the NVMe spec, the controller only strips protection information on
a read when NVME_RW_PRINFO_PRACT is set in req->cmd->rw.control.  When
PRACT is 0, the controller writes the full extended-LBA length checked by
nvmet_passthru_check_rw(), and when PRACT is 1 with nvme_ns_has_pi(ns->head)
true, nvmet_passthru_check_rw() already checks against the stripped length.

Zeroing whenever NVME_NS_EXT_LBAS is set runs nvmet_zero_sgl() over the
full req->transfer_len on every extended-LBA read in the hot submission
path, breaking zero-copy DMA on RDMA/FC/PCI-EPF and adding synchronous CPU
memset overhead.

Checking (le16_to_cpu(req->cmd->rw.control) & NVME_RW_PRINFO_PRACT) &&
!nvme_ns_has_pi(ns->head) would limit zeroing to the case where the
controller can strip PI without the host driver knowing.

[ ... ]

> @@ -447,6 +459,12 @@ static void nvmet_passthru_execute_cmd(struct nvmet_=
req *req)
>  	if (unlikely(status))
>  		goto out_put_req;
> =20
> +	if (nvmet_passthru_need_zero(req, ns)) {
> +		status =3D nvmet_zero_sgl(req, 0, req->transfer_len);
> +		if (unlikely(status))
> +			goto out_put_req;
> +	}

[Severity: Medium]
Will DMA_FROM_DEVICE cache invalidation discard the zeroes written by
nvmet_zero_sgl() on non-coherent DMA platforms?

Commands zeroed here have !nvme_is_write(req->cmd), so blk_mq_alloc_request=
()
allocates a REQ_OP_DRV_IN request that nvme-pci maps with DMA_FROM_DEVICE.
nvmet_zero_sgl() writes zeroes into CPU cache lines (flush_dcache_folio()
does not clean dirty D-cache lines to DRAM on ARMv7 or PowerPC).

When dma_direct_map_phys() calls arch_sync_dma_for_device() with
DMA_FROM_DEVICE on non-coherent ARM32, MIPS, or PowerPC, the cache lines
are invalidated without writeback, dropping the zeroes before DMA starts.
If the controller then performs a partial DMA write, the unwritten tail in
DRAM still holds stale kernel memory and is returned to the remote host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135921.3071=
44-1-dennylin0707@gmail.com?part=3D5

