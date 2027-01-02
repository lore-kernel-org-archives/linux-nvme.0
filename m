Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D20606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnETYVsG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao6nP3IS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AT+VwT82cuD0xwu2lpx9hK8ScdfUH7vGJ25BZX9PXfE=; b=cnETYVsGDjgvha
	CltCKxsR24b6lNpeJsUCIEC7ZUxO6WqNOwE9WKs4o5YlURDr5lctwXzW8v7BOQ2cEOhkX88TxqAtO
	e/V0jAE35S94mvc4V5i3jAKrRPzO2BGMhK42Fr+1GoFly8/DlUdqt1zvd6lQl0ZNQ0bkrt+go3Bun
	6UlhC+llEeS7NMfNwCvhaKlwfCb9/meKi7zC0UyMYJTWCTlAPnlmWuxqILb5jNXWwUZOmDxID7Mj4
	dOrG444fckXuW7ryBDqLE98W2hmUYxdlOloA+7GPJ1WbKWTUTdaKMxiWKOk1W2fm61mRkZFxBXySY
	Qao9OmZbOgKF5l97m9PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzml-00000002bja-3318;
	Sat, 02 Jan 2027 14:08:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzmj-00000002bjU-2tzW
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:08:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F29B403E9;
	Sat,  2 Jan 2027 14:08:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B701F000C4;
	Sat,  2 Jan 2027 14:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898921;
	bh=AT+VwT82cuD0xwu2lpx9hK8ScdfUH7vGJ25BZX9PXfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ao6nP3ISD1unbyEn/hZImKfk3pZELh+awuKCr+CjAEDozJK1nDPXqDoDo/JrEXpTj
	 WNECfp5rJRnnhWquY+6EXoV5Tldt6dPmjhgi5mKqV/QJtlrIA+kanAaQ5YkfGA5/2z
	 upqrgEkMp4ck+O7ZKxytqWFhKgQ+FNuVWfctj8hUZV7ZrsHZbthTb+RHkZKY9+2CrI
	 WQB+0+sQ5Ux4WbudBsqP2Rb6Bv4rZMGRW4qCWxepKE6gb+TBYY46Mr275bHBPb0Isa
	 8YxljUobooDIFa9decOc84G9Itx3f5XqxlOKT2R8Ifw4drhR8IyWtI0F8SUAlTqxXW
	 3OjHnFpnIHxCA==
Message-ID: <sashiko-outbox-295496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-rdma: reject in-capsule data shorter than the SGL
 declares
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135658.2183597-1-yhlee@isslab.korea.ac.kr>
References: <20270102135658.2183597-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:08:40 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet-rdma: unratelimited pr_err() on inline SGL length check
  failure
--

commit 3853467aa24228b4905898a1118590752db78541
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvmet-rdma: reject in-capsule data shorter than the SGL declares

This commit records wc->byte_len on struct nvmet_rdma_rsp in
nvmet_rdma_recv_done() and rejects inline SGL descriptors in
nvmet_rdma_map_sgl_inline() whose declared range exceeds the received
capsule length.

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index b172c6b574c07..7b0aa1fca4397 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c

[ ... ]

> @@ -884,6 +885,13 @@ static u16 nvmet_rdma_map_sgl_inline(struct nvmet_rd=
ma_rsp *rsp)
>  	if (!rsp->queue->host_qid)
>  		return NVME_SC_SGL_INVALID_OFFSET | NVME_STATUS_DNR;
> =20
> +	if (sizeof(struct nvme_command) + off + len > rsp->recv_len) {
> +		pr_err("invalid inline data length!\n");
> +		rsp->req.error_loc =3D
> +			offsetof(struct nvme_common_command, dptr);
> +		return NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
> +	}

[Severity: Medium]
Should this use pr_err_ratelimited() instead of pr_err()?

This path returns a non-fatal NVMe error without disconnecting the queue, so
a remote initiator can trigger it repeatedly.  nvmet_rdma_recv_done() runs
in a pooled CQ worker from ib_cq_pool_get(), so unratelimited logging can
flood the kernel log and stall completions for other queues on that CQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135658.2183=
597-1-yhlee@isslab.korea.ac.kr?part=3D1

