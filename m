Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8BB606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xhavt3H/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXvFJruT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JK3vTnyQR0SBSxAvuqnYI6l2Cds4OTnp/zS0tP49S2c=; b=xhavt3H/SYao5B
	i2L49XpMx34AYH3wgK+7qlhHRaWNNh2rWs+N4842R8MF/R1ax+vD4hqrmNgda8yKl8yH6ThwU8iV0
	cl7W2fmhqUZsQQ81mv3Mm6d270PW+m/Yw5BRGb0Fo8DzZsDrrhuQ66QHPLgoCL7k54gFw1xNkP/iW
	s0Dd+WfQRBh7Wl6t/yCn3Ikre7sdL6OmSXefUym13J0hWC2SkJ7j0tJBFTBpWQYpAXZAmo0yv6wnt
	HCnixyd/hHtxYu2Y0NYUzMgR6+TyZMBLUq0d2hilOiLd7yYmeSKL10QdL4RJVhn7sawIIews0SHTL
	6VIIFkfowzA9fcW2AOwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzrJ-00000002cIZ-0JgW;
	Sat, 02 Jan 2027 14:13:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzrH-00000002cIT-2A1E
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:13:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF5566110E;
	Sat,  2 Jan 2027 14:13:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804AB1F000C4;
	Sat,  2 Jan 2027 14:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899202;
	bh=JK3vTnyQR0SBSxAvuqnYI6l2Cds4OTnp/zS0tP49S2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dXvFJruTBgBhlw04msoVQ8U4qyVJ3557I0IKWwJCfK1YO5Tzy9MakP/J/prdGmtx7
	 jbm8S05LtjZL9ooEq9jNJuhDmOmmk1q9kPH7/ZKU/cPK9YS0gRF8zs3n1Tr2VhYnAL
	 xd7RFTt0yo7FB/fTScb24ayfI07btkkqsnFH0Q1lCR7SBFZj5C7qBoZLy86kOCVaOo
	 fdwZGm/Hzo3o/crwmcCG+MvKW1YmcoL2zpMpQUjfv6+X6lMOdm3WeU7R5/1VFsLm0x
	 k0pCo8xpedogGv0hk7nGNohz/WTDbj4rEVHRYodPYToweejShNJgfhDXgjKDX9uXuC
	 vTyNw5btRxPkw==
Message-ID: <sashiko-outbox-295510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] nvmet: check the data length of passthru commands
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135921.307144-3-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
 <20270102135921.307144-3-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:13:22 +0000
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
- [Medium] nvmet: nvmet_passthru_check_io() rejects valid MO=3D0 I/O Mgmt
  Receive
- [Medium] nvmet: wrong metadata length check in
  nvmet_passthru_check_rw()
- [Medium] nvmet: race reading shared nvme_ns_head in
  nvmet_passthru_check_io()
--

commit 3a06f46fa892efdfcfe3f96f4500cc6e56f43814
Author: Hungyu Lin <dennylin0707@gmail.com>

nvmet: check the data length of passthru commands

This commit validates that the SGL transfer length of selected passthru I/O
and admin commands matches the data length derived from the NVMe command
before submitting the request to the backing controller.

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index 973b61d2129e4..74ff904a7725a 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -318,6 +318,85 @@ static int nvmet_passthru_map_sg(struct nvmet_req *r=
eq, struct request *rq)

[ ... ]

> +static u16 nvmet_passthru_check_rw(struct nvmet_req *req, struct nvme_ns=
 *ns)
> +{
> +	struct nvme_ns_head *head =3D ns->head;
> +	u64 nlb =3D (u64)le16_to_cpu(req->cmd->rw.length) + 1;
> +	u16 control =3D le16_to_cpu(req->cmd->rw.control);
> +	u64 len =3D nlb << head->lba_shift;
> +
> +	if ((control & NVME_RW_PRINFO_PRACT) && nvme_ns_has_pi(head))
> +		return nvmet_passthru_check_len(req, len);
> +
> +	if (head->features & NVME_NS_EXT_LBAS)
> +		return nvmet_passthru_check_len(req, len + nlb * head->ms);
> +
> +	return nvmet_passthru_check_len(req, len);
> +}

[Severity: Medium]
Can nvmet_passthru_check_rw() miscalculate the expected transfer length when
the backing controller does not advertise NVME_F_METADATA_SUPPORTED?

On controllers without NVME_F_METADATA_SUPPORTED (such as nvme-tcp, nvme-fc,
nvme-loop, and apple-nvme), nvme_configure_metadata() records head->ms but
returns early with NVME_NS_EXT_LBAS, pi_type, and pi_size cleared:

drivers/nvme/host/core.c:nvme_configure_metadata() {
	head->features &=3D ~(NVME_NS_METADATA_SUPPORTED | NVME_NS_EXT_LBAS);
	head->pi_type =3D 0;
	head->pi_size =3D 0;
	head->ms =3D le16_to_cpu(id->lbaf[nvme_lbaf_index(id->flbas)].ms);
	if (!head->ms || !(ctrl->ops->flags & NVME_F_METADATA_SUPPORTED))
		return;
    ...
}

For a namespace formatted with extended LBAs (head->ms > 0) on such a
controller, nvmet_passthru_check_rw() checks req->transfer_len against
nlb << head->lba_shift instead of len + nlb * head->ms.  This rejects valid
extended-LBA transfers and accepts undersized buffers short by
nlb * head->ms bytes, which on a PRP controller such as apple-nvme can cause
out-of-bounds DMA or PRP-list misuse.

Separately, on nvme-pci and nvme-rdma, nvme_configure_metadata() clears
head->pi_type when disable_pi_offsets is set (without NVME_NS_DPS_PI_FIRST),
and nvme_configure_pi_elbas() leaves head->pi_size at 0 for storage-tag or
32-bit CRC guard formats.  In both cases nvme_ns_has_pi(head) returns false
even though the hardware honors PRACT=3D1 with ms =3D=3D pi_size, causing v=
alid
PRACT=3D1 I/O with transfer_len =3D=3D nlb << head->lba_shift to be rejecte=
d.

[ ... ]

> +static u16 nvmet_passthru_check_io(struct nvmet_req *req, struct nvme_ns=
 *ns)
> +{
> +	struct nvme_command *cmd =3D req->cmd;
> +	u64 len;
> +
> +	switch (cmd->common.opcode) {

[ ... ]

> +	case nvme_cmd_io_mgmt_recv:
> +		len =3D ((u64)le32_to_cpu(cmd->imr.numd) + 1) << 2;
> +		return nvmet_passthru_check_len(req, len);

[Severity: Medium]
Does this reject valid I/O Management Receive commands with cmd->imr.mo =3D=
=3D 0?

In the NVMe NVM Command Set specification, Management Operation 0 (No Actio=
n)
transfers 0 bytes and ignores numd, whereas ((u64)le32_to_cpu(cmd->imr.numd)
+ 1) << 2 is always at least 4 bytes.  A spec-compliant mo =3D=3D 0 command=
 with
req->transfer_len =3D=3D 0 will be rejected with NVME_SC_SGL_INVALID_DATA or
NVME_SC_INVALID_FIELD.

[ ... ]

> @@ -352,6 +431,14 @@ static void nvmet_passthru_execute_cmd(struct nvmet_=
req *req)
>  		status =3D NVME_SC_INTERNAL;
>  		goto out_put_ns;
>  	}
> +
> +	if (ns)
> +		status =3D nvmet_passthru_check_io(req, ns);
> +	else
> +		status =3D nvmet_passthru_check_admin(req);
> +	if (unlikely(status))
> +		goto out_put_req;
> +
>  	nvme_init_request(rq, req->cmd);

[Severity: Medium]
Does holding rq on ns->queue actually prevent nvmet_passthru_check_io() and
nvmet_passthru_check_rw() from racing with updates to ns->head?

On a multi-controller NVMe subsystem sharing struct nvme_ns_head, a rescan
on a sibling controller freezes only its own ns->disk->queue in
nvme_update_ns_info_block(), then updates ns->head->lba_shift and clears
NVME_NS_EXT_LBAS, pi_type, and pi_size in nvme_configure_metadata() before
repopulating them even when the format did not change:

CPU0 (exported ctrl)               CPU1 (sibling ctrl)
nvmet_passthru_execute_cmd()       nvme_scan_work()
  blk_mq_alloc_request(nsA->queue)   nvme_update_ns_info_block(nsB)
                                       blk_mq_freeze_queue(nsB->disk->queue)
                                       nvme_configure_metadata()
                                         head->features &=3D ~NVME_NS_EXT_L=
BAS
  nvmet_passthru_check_rw()
    head->features & NVME_NS_EXT_LBAS  <-- reads 0, skips nlb * head->ms

Concurrent passthru I/O on the exported controller can observe transiently
zeroed flags or torn geometry across its unlocked reads of ns->head, either
rejecting valid extended-LBA/PRACT I/O or accepting an undersized buffer and
allowing out-of-bounds DMA or PRP-list misuse.

There is also a single-controller race after a namespace format change:
nvme_passthru_end() calls nvme_unfreeze(ctrl) before nvme_queue_scan(ctrl)
and flush_work(&ctrl->scan_work).  In that window, passthru I/O can allocate
rq on the unfrozen queue, validate against the stale ns->head->lba_shift,
and execute against hardware whose block size has already changed, causing
out-of-bounds DMA if the block size increased.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135921.3071=
44-1-dennylin0707@gmail.com?part=3D2

