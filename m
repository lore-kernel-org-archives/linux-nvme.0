Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4178A606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b/rXKMbQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOveqyk5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I522ZysYKTEZJ7rueVIasX4hihO7LMnrCjG0WY4vQ3I=; b=b/rXKMbQOavZF8
	MPpnOeGux5CPsETZaev5ieCtOFPaNhVsqKwhLTOU/QEPmqsU/hItCWHYp3aA51dFZHVl9OTcqtJfK
	XVINE6war9M3lyu2o6VoXjspTc1+3IrQADSKU97x4EvdbiB6mFHF5e5NWhjznliWB89sUkVcxwqKZ
	KMhmU9mTwxGDqRhl7gjLT52kW6eRzSleV8q5dhX9qnnpuyPlXePOgcsUNhxEkidDpfBGJ+ZxEvlo9
	qoMsZlTZqvTRm1RlF0A2vtjsWpw89PlaqmTbSZ8V50hcY4qdhAHRy75NWqg7hm75Y6msNiZksigU5
	DYBcaQCyAM3YR6lUUoTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaQ8-0000000ERhX-1UPu;
	Thu, 24 Dec 2026 04:27:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaQ7-0000000ERhK-1lJl
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:27:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2D086062A;
	Thu, 24 Dec 2026 04:27:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 537DA1F000D9;
	Thu, 24 Dec 2026 04:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086433;
	bh=I522ZysYKTEZJ7rueVIasX4hihO7LMnrCjG0WY4vQ3I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOveqyk5sf0vriaQ6Tad0/sECUIGzeb5+Oe9GXoiiRrB+uGr33tEcVXtLAgaqMayr
	 UTboGdsB9lfFU3tr35sf/uGJZ5A8pTRkr1zDy0ADp5QdQm9EItUhTUrY3CoKIWTZGp
	 iDgq0wrrhVcJn6QQARkQ9K7Q/N0evC68s2nHynfU/h1MkQH3ceQs6hVuYGTMS0Kc7W
	 UGXv9Wn0kJz+1VRzzChLCziGFcFc+pd1Y5hvcIoIrhi8xQcdKZzM3VJ7deXHJv4KSe
	 13rShxORAREw6rjKWLhVK1AMmSHQvkrf7Z7pRZT9h7Yv6KWUE9yn901nYw5S4kjyMd
	 9Uzv4UnxtwKUw==
Message-ID: <sashiko-outbox-286857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/17] nvmet: Implement CCR logpage
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-5-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-5-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:27:12 +0000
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
- [Medium] nvmet: nvmet_execute_get_log_page_ccr() rejects valid
  lengths, ignores LPO
--

commit 91951935cbaea3b295aa9ff37ff0fc45c61cd89f
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet: Implement CCR logpage

This commit adds support for the Cross-Controller Reset (CCR) log page
(LID 0x1e) in the NVMe target, reporting pending and completed CCR entries
for a controller and optionally clearing completed ones.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index e383fc63ece64..b18a49a962b45 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
[ ... ]
> @@ -617,6 +618,51 @@ static void nvmet_execute_get_log_page_features(stru=
ct nvmet_req *req)
>  	nvmet_req_complete(req, status);
>  }
> =20
> +static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
> +{
> +	struct nvmet_ctrl *ctrl =3D req->sq->ctrl;
> +	struct nvmet_ccr *ccr;
> +	struct nvme_ccr_log *log;
> +	int index =3D 0;
> +	u16 status;
> +
> +	if (req->transfer_len !=3D sizeof(*log)) {
> +		status =3D NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
> +		goto out;
> +	}
[ ... ]
> +	/* Cleanup completed CCRs if requested */
> +	if (req->cmd->get_log_page.lsp & 0x1)
> +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> +	mutex_unlock(&ctrl->lock);
> +
> +	log->ne =3D cpu_to_le16(index);
> +	status =3D nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
> +	kfree(log);
> +out:
> +	nvmet_req_complete(req, status);
> +}

[Severity: Medium]
Should nvmet_execute_get_log_page_ccr() reject transfer lengths other than
sizeof(*log)?

Under TP8028, the CCR log page is variable-length (an 8-byte header plus
ne 8-byte entries), while sizeof(*log) reflects nvmet's internal 4096-byte
NVMF_CCR_PER_PAGE cap.  A spec-compliant host or tool such as nvme-cli that
reads the 8-byte header first or requests 8 + 8 * ne bytes will fail.

This also ignores nvmet_get_log_page_offset(req->cmd) even though
nvmet_execute_identify_ctrl() advertises Log Page Offset support in id->lpa;
a non-zero offset request silently receives offset-0 data while still
clearing completed entries if lsp bit 0 is set.

Finally, returning NVME_SC_SGL_INVALID_DATA without checking
NVME_CMD_SGL_ALL or setting req->error_loc is invalid on PRP-only PCIe EPF
admin queues, where nvmet_parse_admin_cmd() forbids SGLs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D4

