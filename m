Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C998A606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 10:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ASIscWar;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbCaDKGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i2SmLeMxWqY/4uuh36/N62zfuqEdxsy4vhuY1RBA6IA=; b=ASIscWarNPxxi6
	IOtINuF/sKh9ZccAF3W2lYkaUdaNaihcZltTxHfUBod1cqz4b37I7342c3AApCL/G8Jg5Xo9jrpFB
	skTsEQ+1q9jwJMdXr9lt8LqBE8bF17LgSn09yoROJqlEPuBVQ7tAsJzVniKFzSWefA8W/bccWEZIH
	FjRtDBnnJrzhRTHWveYCV05naNXKzKR/En/nTdSMJI3uTcwSns/KCq9nm4SGO0iWL0WfYr0qv+av9
	ft1LZM3q8jOq+O1K/FARJTSHSQfduDmJiBlIdfyp/SqkLAtWMMlPrNG1q1UyeLcpjveMnAMSD57R5
	yapZvVYsWxh4+3FbKXiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF29-0000000BaqG-1Hee;
	Wed, 09 Dec 2026 10:36:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF24-0000000BapP-3aQl
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:36:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7E76743E46;
	Wed,  9 Dec 2026 10:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F07B1F0092B;
	Wed,  9 Dec 2026 10:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812580;
	bh=i2SmLeMxWqY/4uuh36/N62zfuqEdxsy4vhuY1RBA6IA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DbCaDKGMm46lvmvyma8/cpe4iuZCUT0/4giTre24O1LAtjYRniZWGKJBlGmGNJd8f
	 mtWNOK2M08Y0/HChAoXJQ9DLIqB1Fb1YkUiQLqzI0jWoiMMZxhgWVeKpc2d0fkZi+/
	 kQ0vcx3Dh2GUlL+x71p5zOTgjBbkd1Q0oDKR3aV8O+KRcPCgsZc9LQI8+NWrS65WX8
	 yxJb35Ts4UWHVSn/lqmdQWJG16fUCGL31qX9QxhC2yG4qmYCdkuu8RRVaMFZEc6VsK
	 7GTYzavsQJH4ivvj40nOkCPcrrCX+nPlwMEspj1nkA5AClx450MCzqXuPvRin9I1PO
	 NKzvAtY9+DnoA==
Message-ID: <sashiko-outbox-258525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvmet: reject a short PR log page read without
 consuming the entry
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn>
References: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
 <20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:36:19 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvmet: reuse nvmet_check_data_len_lte() in
  nvmet_execute_get_log_page_resv()
- [Low] nvmet: nvmet_zero_sgl() runs before rejecting short PR log page
  reads
--

commit 7f203ffe8b1135513fbc8292325fa46b11c194c4
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet: reject a short PR log page read without consuming the entry

This commit checks req->transfer_len against sizeof(log) in
nvmet_execute_get_log_page_resv() before popping an entry from
log_mgr->log_queue, so a short read fails without consuming a queued
reservation log entry.

> diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
> index 8c818f24815bd..4205224ee5682 100644
> --- a/drivers/nvme/target/pr.c
> +++ b/drivers/nvme/target/pr.c
> @@ -105,6 +105,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_re=
q *req)
>  		return;
>  	}
> =20
> +	if (req->transfer_len < sizeof(log)) {
> +		req->error_loc =3D offsetof(struct nvme_common_command, dptr);
> +		nvmet_req_complete(req, NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR);
> +		return;
> +	}

[Severity: Low]
Can this reuse nvmet_check_data_len_lte(req, sizeof(log)) instead of
open-coding the length check?

nvmet_check_data_len_lte() does the same check and sets req->error_loc,
returning NVME_SC_INVALID_FIELD instead of NVME_SC_SGL_INVALID_DATA when
NVME_CMD_SGL_ALL is not set.  PCI EPF admin commands use PRPs, so hardcoding
NVME_SC_SGL_INVALID_DATA returns the wrong status on that transport.

[Severity: Low]
Should this check run before nvmet_zero_sgl(req, 0, req->transfer_len)?

As written, a rejected short read still zeroes the SGL before failing.  On
nvme-loop, req->sg points directly to the host request pages, so this
overwrites host memory with zeroes despite returning an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209182622332_W=
n2AQ2xdI76otVWY4ieY@zte.com.cn?part=3D1

