Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899E5606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HhW97trX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW15eEl6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=10Zd24dZJrlk+mL/rKcPq4nOVs7XMp07nck083wHTq8=; b=HhW97trX+YnxwY
	7e8eTWpGtKlZGuoLGXpgdjjTilO0lN+vz8RPNCRPPXIvyqWIP0C0gsjaKKMyYWj8cnw66GOXDMoZ3
	b2ATmIApmGOGO/U3wnve/xjU1lwIdpLn0afaVs5gOl7zAslTlnu03fSe0yon21/3ma/jFux/CTKyR
	PbS1ASVLHFAjXWJoBZK1OeOkdv5X1SsLV+IjS66ArRjjMEY1BeNHCJGJ5CmNjAWm8fYzGAtyzJR2f
	KRs06VCFlWFyikT5mbmnD8xAZK1R0ds7GUQ0nxYtLclxG70aDRBw1X9RlMa4CiME6rK7o5ivuFpE6
	3AbUdTBn7jWfV5aKWKrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzoX-00000002buI-13CR;
	Sat, 02 Jan 2027 14:10:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzoW-00000002buC-0aXQ
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:10:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3F26419E5;
	Sat,  2 Jan 2027 14:10:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824251F000D2;
	Sat,  2 Jan 2027 14:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899031;
	bh=10Zd24dZJrlk+mL/rKcPq4nOVs7XMp07nck083wHTq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CW15eEl6Hq0MBFM6o32n3AboXCz/axBcXCk6sDEiOgdTANu/jksEW/g3k0i/Hkj2T
	 6Iq9iGYE0EIhxX1A2fwD9K6+OgoeQIAfSK/zQggqI4SfJrnphl9DgsG6EUAQGHUPcN
	 Wf0vY0WnzVc//NEFCJcueLVDYOusQXP2J0J+jF5RzgrnTcOzuzv1Ke13umew+aJorg
	 h6jXxpJ3EmY6dgb5iES6jcuz6dfw/a1GFO3217Moi5jdE8SO+enKjWvE9r3f6DijyV
	 LL6vtCQkEk0uMxHwDLb6OF6zJ/mYMNXmSGEK5GtCGZJNMCOmj83mfUpYg9ppJVwCep
	 JKVERqg4kDq3A==
Message-ID: <sashiko-outbox-295503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] nvmet: use SGLs for unchecked passthru I/O commands
 if possible
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102135921.307144-5-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
 <20270102135921.307144-5-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:10:31 +0000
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
- [Low] nvmet: unnecessary req->p.use_sgl field in struct nvmet_req
--

commit 35804308b936812657619360849bf3db7c441be4
Author: Hungyu Lin <dennylin0707@gmail.com>

nvmet: use SGLs for unchecked passthru I/O commands if possible

This commit marks unchecked passthru I/O commands with NVME_REQ_USERCMD
so nvme-pci uses SGLs when supported, allowing the controller to validate
the transfer length.

> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 174d6e2aa2837..c4c44156a5048 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h
> @@ -506,6 +506,7 @@ struct nvmet_req {
>  			struct request		*rq;
>  			struct work_struct      work;
>  			bool			use_workqueue;
> +			bool			use_sgl;
>  		} p;
>  #ifdef CONFIG_BLK_DEV_ZONED
>  		struct {

[Severity: Low]
Does use_sgl need to live in struct nvmet_req?

Unlike use_workqueue, use_sgl is only set in nvmet_passthru_check_io()
and read immediately afterward in its sole caller
nvmet_passthru_execute_cmd().

Passing a local bool from nvmet_passthru_execute_cmd() to
nvmet_passthru_check_io() would avoid adding transient state to struct
nvmet_req and initializing it in nvmet_setup_passthru_command().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102135921.3071=
44-1-dennylin0707@gmail.com?part=3D4

