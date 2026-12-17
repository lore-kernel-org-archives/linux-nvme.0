Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C89A606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eoj4/l17;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2En74NA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M5YhyQpByHub5wDMwufadsTNJeQg62g8pXo/5oadJIw=; b=Eoj4/l17lxTABK
	zuYz3f7mo/Kd9cd1jm5SKLcsLoCNDmoKlm8AKVX1Xbb48Ha6Bbo2BdYQC73cJEAxiqtYCXJifQg/E
	o0QBA0ltZ/PMEXhKr1a5JqZGVeGPAyTUYcey/yAGHYGtCgwGKExeuKSE+TsHj6XwQEdZuc7wOZMny
	K3fPB1XQO1YOD4pRsNOHm1j/pJl4fvDP4q08o0eyZtzPqQLxw8pdOHCglzVqnVTMxHfy/M5ppAaf6
	iq1DHgRWakmhVcZWVQyIGr6eghVfRXiIUPuvWIsWYjWkmkCFF1r5wasTzPif5/reysMnCGN/0dfzK
	FJFFXL2J0cw2InQwQsJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8F7-0000000GKhx-2Hkt;
	Thu, 17 Dec 2026 09:57:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8F6-0000000GKgP-3LJZ
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:57:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3659E44E2E;
	Thu, 17 Dec 2026 09:57:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063931F01564;
	Thu, 17 Dec 2026 09:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501464;
	bh=M5YhyQpByHub5wDMwufadsTNJeQg62g8pXo/5oadJIw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J2En74NAKqKCoxDIQW7Z+COzwGyzbAb5Y1LVyW+fZlHC0uTknW0b9gEBR87NsmjIY
	 Fn827SoPogujsbfjQtfs148WtIIASf9s6PWQf1DCCuGlhjysm7NxjF02Ld1CmhPTfT
	 r7P/mFlOfBFFnvn0S69FUShXn/a4LV1Q4SM4X6nHrBJi8A/pXo96i8trgZvJq3U/TE
	 5hsEqjfdOwdjwgyFTGAHSah2oSAIb/z+kCtorXMQ8BTxGSOA6WaE/jqiEjgJygGncU
	 jeF27dzH6QmkBg9aVbyKHrEk4xKHySa1wqDNXDECtGkoYQJ9nXi5BpPIYGAqrM472x
	 bD5dVgnLdAuFQ==
Message-ID: <sashiko-outbox-274945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] nvme: add a tracepoint for path failover
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261217094709.2815517-3-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:57:43 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme: commit message example shows impossible flags=3D0x15
- [Low] nvme: stale cmd_setup across retries skews failover trace
--

commit 02950b11694e622e38e3f57db5bc363d485cc6ce
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for path failover

This commit adds the nvme_failover tracepoint to nvme_failover_req() and
tracks whether a request carries a prepared command via a cmd_setup flag
in struct nvme_request.

> Example output:
>
>   nvme_failover: nvme0: disk=3Dnvme0c0n1, qid=3D7, cmdid=3D4161, nsid=3D2,
>     cmd=3Dnvme_cmd_write, retries=3D0, flags=3D0x15, status=3D0x371

[Severity: Low]
Can the example output actually produce flags=3D0x15?  struct nvme_request
only defines four bits in flags (NVME_REQ_CANCELLED through
NVME_MPATH_CNT_ACTIVE, max 0x0f), and cmd_setup is stored in a separate
bool field.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index b30b82981804a..7a18db91875f9 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -1155,6 +1157,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, str=
uct request *req)
>  	}
> =20
>  	cmd->common.command_id =3D nvme_cid(req);
> +	if (!ret)
> +		nvme_req(req)->cmd_setup =3D true;
>  	trace_nvme_setup_cmd(req, cmd);
>  	return ret;
>  }

[Severity: Low]
Can a stale cmd_setup =3D true survive across retries and skew the
nvme_failover trace?

On a requeued request, blk-mq keeps RQF_DONTPREP, so nvme_setup_cmd()
skips nvme_clear_nvme_request() and cmd_setup stays true.  If
nvme_setup_write_zeroes() zeroes the command buffer and
nvme_setup_discard() fails, a later failover logs cmd=3Dnvme_cmd_flush.

Similarly, nvme_retry_req() requeues a request with cmd_setup still true
after genctr was incremented, so failing over before nvme_setup_cmd()
runs again logs the previous attempt's command_id.

Setting nvme_req(req)->cmd_setup =3D !ret here and clearing cmd_setup in
nvme_retry_req() would avoid both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094709.2815=
517-1-kanie@linux.alibaba.com?part=3D2

