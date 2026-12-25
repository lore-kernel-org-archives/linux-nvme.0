Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F4C606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYsZUKXw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlLDY88e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q1zgJ3/GjUcVVyVyrsffyVjRUfKW5nT8ih5iRbMfQo8=; b=gYsZUKXw0622sU
	I31Frg8el2pnEqt8WZdgWBB+Bi95XM6cxfys76J/f/b/ROwxXDdXOIcOhJvKWwETVFTkI+Z9Y5obG
	0jexvlPLfaEW/UW46IBDmiKSjFwDaNMGmO2FhP6GiCX7pP/BSmF67oKN5Co0VJ8YNOkKdLcfdLOGG
	Ipq86FKleSxMw6aokOBeuhFYuuCrMnnRTJFxU743MW1qNIqaEUiLfeCpJse7ZCS9uziaIi7hPB97K
	jOba/57VdHhlVbSjWE0XXQn6Tir/obkbiqyT7CMHWrK/xdFGOhvfSQAH3fOfLrZr8ZH54tSpYkziI
	W77sA7vLWf+Fi+R4+Cbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF4p-0000000GowL-3SMC;
	Fri, 25 Dec 2026 23:51:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhF4o-0000000Gow5-3UGv
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:51:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44D7D41902;
	Fri, 25 Dec 2026 23:51:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A2D1F000D9;
	Fri, 25 Dec 2026 23:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242718;
	bh=q1zgJ3/GjUcVVyVyrsffyVjRUfKW5nT8ih5iRbMfQo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlLDY88ecySQaNYe24JRixJDn4yB2SM3UqUC3cxflLdrEGlWE1meTE3QTRyDHQ4b6
	 uM+Kthdd9xW+cxIlw28LYPH2oDNT/JPCRpORFY0LbaKEXWcHFtQzyKhSbHo0LFrD3N
	 DQnRemeCd4UqG5iAMib1QmANMJA9YwACmH4pTiXXYWCCC6yibOsOzGVunaOg/81Ca4
	 fKwXGZAWKNySEVtz6oHGn3XrzFEtOoAEo0WvkpP3iydGlOxoiidYxOKdBv+kdxYTFF
	 y95LC1RxcQL+JuWaF76Q8Hadx/sj8G2xBItLul0m+pOVRG2oOW7kBu8dHXS2nUZl/q
	 VbOsEG4FMrypQ==
Message-ID: <sashiko-outbox-288540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] nvmet: support offsets in the Changed NS log
 page
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261225234150.77636-4-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
 <20261225234150.77636-4-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:51:57 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet: nvmet_check_log_page_offset() off-by-one accepts lpo
  =3D=3D len
- [Medium] nvmet: nvmet_execute_get_log_changed_ns() zeroes SGL under
  ctrl->lock
--

commit 785ab04d3096e0443152311c59ce653ca4cdf725
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet: support offsets in the Changed NS log page

This commit updates nvmet_execute_get_log_changed_ns() to validate log
page offsets, support short and offset reads, and retain the changed
namespace list when RAE is set.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index 515ad98f39a70..b5a3d5d8f533e 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
> @@ -501,21 +501,24 @@ static void nvmet_execute_get_log_changed_ns(struct=
 nvmet_req *req)
>  	u16 status =3D NVME_SC_INTERNAL;
>  	size_t len;
> =20
> -	if (req->transfer_len !=3D NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32))
> -		goto out;
> -
>  	mutex_lock(&ctrl->lock);
>  	if (ctrl->nr_changed_ns =3D=3D U32_MAX)
>  		len =3D sizeof(__le32);
>  	else
>  		len =3D ctrl->nr_changed_ns * sizeof(__le32);
> -	status =3D nvmet_copy_to_sgl(req, 0, ctrl->changed_ns_list, len);
> +	status =3D nvmet_check_log_page_offset(req,
> +					     NVME_MAX_CHANGED_NAMESPACES * sizeof(__le32));
> +	if (!status)
> +		status =3D nvmet_zero_sgl(req, 0, req->transfer_len);

[Severity: Medium]
Should nvmet_check_log_page_offset() and nvmet_zero_sgl() happen before
taking ctrl->lock?

With the 4 KiB cap removed, a host can submit a multi-megabyte transfer
(up to NVMET_TCP_MAXH2CDATA over TCP) and zero the SGL under ctrl->lock.
This stalls concurrent controller operations and transitively blocks
subsys->lock when nvmet_ns_changed() locks each controller.

Neither call touches ctrl->lock-protected state, and sibling handlers such
as nvmet_execute_get_log_page_error() do both before locking.  The
NVME_SC_INTERNAL initializer on status is also now unused.

>  	if (!status)
> -		status =3D nvmet_zero_sgl(req, len, req->transfer_len - len);
> -	ctrl->nr_changed_ns =3D 0;
> -	nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
> +		status =3D nvmet_copy_log_segment(req, ctrl->changed_ns_list,
> +						0, len);
> +	if (!status) {
> +		if (!(le32_to_cpu(req->cmd->common.cdw10) & BIT(15)))
> +			ctrl->nr_changed_ns =3D 0;
> +		nvmet_clear_aen_bit(req, NVME_AEN_BIT_NS_ATTR);
> +	}

[Severity: Medium]
Does nvmet_check_log_page_offset() have an off-by-one check that accepts an
offset at the end of the log page?

drivers/nvme/target/admin-cmd.c:nvmet_check_log_page_offset() {
	...
	if (lpo <=3D len && !(lpo & 3))
		return NVME_SC_SUCCESS;
	...
}

For the 4096-byte Changed NS log page, lpo =3D=3D 4096 succeeds instead of
returning NVME_SC_INVALID_FIELD | NVME_STATUS_DNR.  With RAE clear, no
entries are copied, yet the success path clears ctrl->nr_changed_ns and
unmasks NVME_AEN_BIT_NS_ATTR, discarding pending notifications.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225234150.7763=
6-1-bugs@stellman-greene.com?part=3D3

