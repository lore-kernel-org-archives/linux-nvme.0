Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B6A606A335
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uWJD8Nqn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF2QaM6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y8Z1dtgUNKIPoRS3gWf+HKsBs8wQFmnjFYU7Ou24E9k=; b=uWJD8NqnH/cfwf
	khCFatkKbuGY95VNQ/CuGb0pLVhv1CuD8M4joU+rRSdyX592ddackfSKvZMItmlk6c9w77D9XF+DV
	N7fBUZAyK8rWLVP5rXtchuG+HrKDbJR+NlBhkwXEBWmYr13wsFdSfmF2s8IFfFJT7wsG79cQxqziW
	Zp2KAycDdja36pcwAgp4YLvGQzZLivi3Gr0AZDcHf/CxeOIYSQ9QuQlbcgQTXnEWIdAdEGVD2VxtG
	bWSoYtX6B2b1CEcbVzguxtFvfkkAbkJlVnO/se3xVHEW+zh+fO5Sc1pw7xAl7HqIGLgCUUiN07Mh6
	+t1Q+vFRxqcTIZNM+c/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6o-0000000Bc45-1lG3;
	Wed, 09 Dec 2026 10:41:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6l-0000000Bc1h-2szo
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A43344935;
	Wed,  9 Dec 2026 10:41:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1701F00A12;
	Wed,  9 Dec 2026 10:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812871;
	bh=y8Z1dtgUNKIPoRS3gWf+HKsBs8wQFmnjFYU7Ou24E9k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XF2QaM6KsskmWjRJc4IBJAPRHSGtXmPS62FmYD50MdV8rCbIGBrgqnIbmw0gGOFWK
	 mSEfsjCnSmijaqHpshFsGZks8uiYBnBM4gQsVUJyYfeg5Is6uqaqJI2EV/B8O5oYC7
	 AdnEI4Nx+2Mig4xBvr+zAU4BfnKlykILENrDlY7YglC5xhpZXWmmeG5AmBl8keHjtF
	 kU3QMRt3E7FE9r/pfx8kE32hUYYJ/cs1s8Ppyhc8DSgMQ0QpBjSvFeuAiZx7AwSdRO
	 y68Cg5OuNJYOqJ/P5k3oHXLDOqtE/UktY3RjT+4KvyYvc/DjrIcDDCsAg1EZIuq6xB
	 YPXcouzRzAhLQ==
Message-ID: <sashiko-outbox-258535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvmet: bound the reservation report to the host
 transfer length
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn>
References: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
 <20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:41:10 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet: open-coded length check in nvmet_execute_pr_report()
  breaks SGL status
--

commit 14ad50c9946fe2dc5d13d97b6aeb0101f64a6e54
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet: bound the reservation report to the host transfer length

This commit adds a check in nvmet_execute_pr_report() to reject Reservation
Report commands whose computed byte length exceeds req->transfer_len before
allocating the report buffer.

> diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
> index 4205224ee5682..1f16a5e46c789 100644
> --- a/drivers/nvme/target/pr.c
> +++ b/drivers/nvme/target/pr.c
> @@ -867,6 +867,12 @@ static void nvmet_execute_pr_report(struct nvmet_req=
 *req)
>  		goto out;
>  	}
> =20
> +	if (num_bytes > req->transfer_len) {
> +		req->error_loc =3D offsetof(struct nvme_common_command, cdw10);
> +		status =3D NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> +		goto out;
> +	}

[Severity: Medium]
Should this call nvmet_check_transfer_len(req, num_bytes) instead of
open-coding the length check?

For SGL commands with an undersized buffer, this returns
NVME_SC_INVALID_FIELD | NVME_STATUS_DNR with error_loc at cdw10 instead of
NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR with error_loc at dptr, which
nvmet_check_transfer_len() and nvmet_copy_to_sgl() return.

Calling nvmet_check_transfer_len() also enforces exact length equality and
rejects oversized SGLs, matching other nvmet command handlers.

Separately, the commit message states that nvmet_copy_to_sgl() failing with
NVME_SC_SGL_INVALID_DATA reports a retryable target problem, whereas
nvmet_copy_to_sgl() already returns NVME_SC_SGL_INVALID_DATA |
NVME_STATUS_DNR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209182622332_W=
n2AQ2xdI76otVWY4ieY@zte.com.cn?part=3D2

