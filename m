Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD89F606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nGE+nVYA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liWZ8jDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sZgztqeHvNF6cAgfGMGB/WDO2FNh582sdjhHPomrD30=; b=nGE+nVYAxESA65
	yOGvdcBXypWEzPJn04ON5k9J3QcxOjQJu42KqD+MNAsPviPJVawfQkd5W0arIe7HhsJxJmp4eaiP6
	IE6QtaxBnxuuwQB+icOXbbo8IhC+1rBS0LC8JLevcgDdAG4kLAThRqfiEvEgRG0vUSbkuWtIf/R+6
	ciWlMPUdwj/tL8wLWPkIF/qYdIO0MNNcj2h/qQ5BHcqWdQDxz/W60lTJPB1yuYBzafaHJReuILmTh
	XSq+MJn3Sruk48zrM/ue1j7I4bXPiA+cEEkskly/1LqhNwg5qngv2FwPWfRyNYkr1koOneAhoqzez
	DfypFTrGtDqPAE9SLk0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaR3-0000000ERrx-2746;
	Thu, 24 Dec 2026 04:28:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaR0-0000000ERrZ-0QBF
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:28:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 564606062A;
	Thu, 24 Dec 2026 04:28:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE45D1F000D9;
	Thu, 24 Dec 2026 04:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086489;
	bh=sZgztqeHvNF6cAgfGMGB/WDO2FNh582sdjhHPomrD30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=liWZ8jDT5aUOCMGwF55Vqffavnrxzd4QFcXjRY9TEgpyqQm4/eAAtqgywk9nUIWhc
	 /dVKI/ozw5Oij3/0dVu45i5EkqiGvnAWqjsoi9g5TRsoCDcOGKv4QSu7Q/TZibgHS6
	 9deHlqwrhFhzHRuEZugK6ZAXREevMt0BRinatKSNSIn/tZnZdMWGFcc8PI1ePT8wJA
	 fxGYX5JGapTu2OlqBvtSYsPz3b/mpBit2u8qvT+5hk4QuPQ0fOnxjdMfFLwQKK+utl
	 e7nxD+cwY/DORgSr/tDqEW3nSeunPQKmlVsb9OgAKmoV28IDXkxtU80wvMRBlkxJ8r
	 uDoWK0feQwEzA==
Message-ID: <sashiko-outbox-286858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/17] nvmet: Send an AEN on CCR completion
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-6-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-6-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:28:08 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvmet: unbounded ctrl->async_events growth via repeated CCR
  completions
- [Medium] nvmet: stuck CCR AEN mask bit on
  nvmet_add_async_event_locked() OOM
- [Low] nvmet: missing NVME_AER_NOTICE_CCR_COMPLETED in
  nvmet_async_event tracepoint
- [Low] nvmet: passthru controllers do not mask CCR AEN in oaes or AEN
  features
--

commit ce66398147e7dcc4cef135f7fff8d100573b6363
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet: Send an AEN on CCR completion

This commit splits nvmet_add_async_event() into a locked helper and queues a
CCR completion AEN to source controllers when a targeted controller is torn
down.  It also enables NVME_AEN_CFG_CCR_COMPLETE in NVMET_AEN_CFG_OPTIONAL
and clears the CCR AEN mask bit when the CCR log page is read.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index b18a49a962b45..1917e93d1726a 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
> @@ -654,6 +654,7 @@ static void nvmet_execute_get_log_page_ccr(struct nvm=
et_req *req)
>  	/* Cleanup completed CCRs if requested */
>  	if (req->cmd->get_log_page.lsp & 0x1)
>  		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> +	nvmet_clear_aen_bit(req, NVME_AEN_BIT_CCR_COMPLETE);
>  	mutex_unlock(&ctrl->lock);

[Severity: High]
Can repeated CCR completions cause unbounded growth of ctrl->async_events?

If a remote host connects a source controller without submitting any
Asynchronous Event Request commands, each CCR completion allocates a
struct nvmet_async_event in nvmet_add_async_event_locked() and leaves it
queued on ctrl->async_events.  Issuing Get Log Page for NVME_LOG_CCR with
lsp bit 0 set and RAE=3D0 cleans up completed CCRs and clears
NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked without removing or
deduplicating the already-queued CCR AEN.

Repeating controller connect, CCR, and Get Log Page cycles lets a remote
NVMe-oF peer accumulate an unbounded number of struct nvmet_async_event
allocations on ctrl->async_events for the lifetime of the source controller,
eventually exhausting target memory.

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index dff94e625597e..b313009182bb1 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c

[ ... ]

> @@ -2034,6 +2042,18 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_a=
lloc_ctrl_args *args)
>  }
>  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> =20
> +static void nvmet_ctrl_notify_ccr(struct nvmet_ctrl *ctrl)
> +{
> +	lockdep_assert_held(&ctrl->lock);
> +
> +	if (nvmet_aen_bit_disabled(ctrl, NVME_AEN_BIT_CCR_COMPLETE))
> +		return;
> +
> +	nvmet_add_async_event_locked(ctrl, NVME_AER_NOTICE,
> +				     NVME_AER_NOTICE_CCR_COMPLETED,
> +				     NVME_LOG_CCR);
> +}

[Severity: Medium]
Does this leave NVME_AEN_BIT_CCR_COMPLETE stuck in ctrl->aen_masked if
nvmet_add_async_event_locked() fails to allocate?

nvmet_aen_bit_disabled() sets NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked
via test_and_set_bit() before nvmet_add_async_event_locked() runs.  If
kmalloc_obj(*aen) fails, nvmet_add_async_event_locked() silently returns
void, so no AEN is delivered and all future CCR completion AENs on that
controller are suppressed until the host independently reads NVME_LOG_CCR
with RAE=3D0.

[ ... ]

> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 46e88811e0d57..108bf65860c81 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h
> @@ -45,7 +45,8 @@
>   * Supported optional AENs:
>   */
>  #define NVMET_AEN_CFG_OPTIONAL \
> -	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE)
> +	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE | \
> +	 NVME_AEN_CFG_CCR_COMPLETE)

[Severity: Low]
Should passthru controllers mask NVME_AEN_CFG_CCR_COMPLETE in AEN features
and id->oaes?

Passthru controllers do not support CCR: nvmet_passthru_override_id_ctrl()
zeroes id->cirn, id->ciu, and id->ccrl, and nvmet_parse_passthru_admin_cmd()
rejects nvme_admin_cross_ctrl_reset.  Because nvmet_alloc_ctrl() initializes
ctrl->aen_enabled from NVMET_AEN_CFG_OPTIONAL and passthru handles
NVME_FEAT_ASYNC_EVENT Get/Set Features locally via NVMET_AEN_CFG_ALL,
passthru controllers now report NVME_AEN_CFG_CCR_COMPLETE enabled by default
and accept setting it.

nvmet_passthru_override_id_ctrl() also does not clear
NVME_AEN_CFG_CCR_COMPLETE from id->oaes when the underlying controller
supports CCR, exposing contradictory capability reporting to hosts.

> diff --git a/include/linux/nvme.h b/include/linux/nvme.h
> index 898d7464e8538..d1736668c5f4f 100644
> --- a/include/linux/nvme.h
> +++ b/include/linux/nvme.h
> @@ -873,12 +873,14 @@ enum {
>  	NVME_AER_NOTICE_FW_ACT_STARTING =3D 0x01,
>  	NVME_AER_NOTICE_ANA		=3D 0x03,
>  	NVME_AER_NOTICE_DISC_CHANGED	=3D 0xf0,
> +	NVME_AER_NOTICE_CCR_COMPLETED	=3D 0xf4,
>  };

[Severity: Low]
Should aer_name(NVME_AER_NOTICE_CCR_COMPLETED) also be added to
TRACE_EVENT(nvmet_async_event) in drivers/nvme/target/trace.h?

nvmet_async_events_process() logs delivered AENs through
trace_nvmet_async_event(), where __print_symbolic() maps every other
NVME_AER_NOTICE_* value; without this entry it prints the raw 0xf4 hex value
instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D5

