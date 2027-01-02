Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A377606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNEUC6aL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JE1+ZGQw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=arMocrmvhKVV2UIjlJmbKE2TIeZjLOgyZQDfPrnNa0I=; b=HNEUC6aLlqKW2E
	VXzwmH3Sv+Ubf2866rzm78YrSIEnNc13M0umSGuiwnnIkouOpRbzzc+1JIKxn88yotI5bHLv5hkTW
	uAm4z+kKe/scFOWyvCWaxMzAANUBVcySmscgR9WnAWf7scHENIKFFI8mQ7js+UEve+kJW3i1aa82F
	0XoXVSBf+Zf9vGidZnV/Fhq1V3CVqHIgKaupNeKYr9yv4eG3SZ+52LJbBrAgMlM9Nnf72w5/vRGQl
	7fX3lx2PZpGqHcL5mABxGByWjpM4yu3/bnBKbQQ95gEHH18e9605odKD6aQDa8rm8VXI71Akhc01L
	xt1iHP5buouFodg5Jsew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzsp-00000002cNW-1jXa;
	Sat, 02 Jan 2027 14:14:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzso-00000002cNQ-0x4O
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:14:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE71342E83;
	Sat,  2 Jan 2027 14:14:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF50A1F000C4;
	Sat,  2 Jan 2027 14:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899297;
	bh=arMocrmvhKVV2UIjlJmbKE2TIeZjLOgyZQDfPrnNa0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JE1+ZGQwJPPu+iLKaMHmHfPCYXhvsVEWvIfVj1PrruN2lmeFXc9b+tznZIi2zh5EK
	 e1JYK/4Xt2TAWZMhsoF3N1HLvH8ZM4mYXC7KDX2AkrQN1jk93OpSvYOyNQlu/7/7WP
	 qjf12ld0niBnLi99/3/hgWcbyk0fwf7RuniRxR0aGGpsmFoTxtdFZI5ntV4fjF5mp2
	 msd+NHhhKIbhkzSDPlF0htnm+ufMjKsRUXGIE668nxKhrMdMBlTUvBpEYtzLck37g0
	 KoMA7wM5Ir2btB3J2ToRlY8s0ydbQKTfTepA0R+E6xP9v4VT90bc48i+R5jnWiSf08
	 x7nHBGDq+MuLg==
Message-ID: <sashiko-outbox-295517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] nvmet: reject passthru I/O that needs a separate
 metadata buffer
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135921.307144-4-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
 <20270102135921.307144-4-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:14:57 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet: passthru rw check uses NVME_NS_METADATA_SUPPORTED
  instead of head->ms
- [Medium] nvmet: race on shared ns->head->features in
  nvmet_passthru_check_rw()
--

commit e641639391bdf6e2ce8c8463bc27b9aa828d4f42
Author: Hungyu Lin <dennylin0707@gmail.com>

nvmet: reject passthru I/O that needs a separate metadata buffer

This commit rejects passthru Read, Write, Compare, and Zone Append
commands when the namespace uses a separate metadata buffer and the
controller does not handle protection information itself.

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index 74ff904a7725a..37dd14ee0986d 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c
> @@ -346,6 +346,11 @@ static u16 nvmet_passthru_check_rw(struct nvmet_req =
*req, struct nvme_ns *ns)
>  	if (head->features & NVME_NS_EXT_LBAS)
>  		return nvmet_passthru_check_len(req, len + nlb * head->ms);
> =20
> +	if (head->features & NVME_NS_METADATA_SUPPORTED) {
> +		req->error_loc =3D offsetof(struct nvme_rw_command, control);
> +		return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> +	}
> +
>  	return nvmet_passthru_check_len(req, len);
>  }

[Severity: Medium]
Should this check head->ms instead of NVME_NS_METADATA_SUPPORTED?

On controllers without NVME_F_METADATA_SUPPORTED (such as nvme-tcp or
apple-nvme), nvme_configure_metadata() sets head->ms and returns early
with NVME_NS_EXT_LBAS and NVME_NS_METADATA_SUPPORTED cleared.  The
namespace stays in ctrl->namespaces and is still found for passthru I/O.

nvmet_passthru_check_rw() then falls through to
nvmet_passthru_check_len() instead of rejecting the command, forwarding
a separate-metadata command with cmd->common.metadata set to 0.
Checking head->ms directly catches all remaining metadata namespaces.

[Severity: Medium]
Can reading head->features here race with a sibling controller updating
the shared nvme_ns_head?

On a multi-controller shared namespace, ns1 and ns2 share nvme_ns_head.
When a sibling controller rescans, nvme_update_ns_info_block() freezes
only ns2->disk->queue before nvme_configure_metadata() briefly clears
NVME_NS_METADATA_SUPPORTED and NVME_NS_EXT_LBAS from head->features:

CPU0                             CPU1
nvmet_passthru_execute_cmd(ns1)  nvme_validate_ns(ns2)
  ...                              nvme_update_ns_info_block(ns2)
                                     blk_mq_freeze_queue(ns2->disk->queue)
                                     nvme_configure_metadata()
                                       head->features &=3D
                                         ~(NVME_NS_METADATA_SUPPORTED |
                                           NVME_NS_EXT_LBAS)
  nvmet_passthru_check_rw(ns1)
    head->features  <-- sees 0
                                       head->features |=3D
                                         NVME_NS_METADATA_SUPPORTED
  cmd->common.metadata =3D 0
  submit request  <-- DMA to 0

Because ns1->disk->queue is not frozen, nvmet_passthru_check_rw() can
observe both bits cleared and bypass the rejection check.  The command
is then submitted with cmd->common.metadata set to 0, causing DMA to
bus address 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135921.3071=
44-1-dennylin0707@gmail.com?part=3D3

