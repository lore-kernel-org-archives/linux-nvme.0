Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C4C606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wz/VdxQT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHotBr3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DKnPS/jNBE6DSYTe1pO7iAdq3wq4sLakPpX+nrxWFEc=; b=Wz/VdxQTqf7x2E
	htCzoYPV/mCyCC7SOs4tkpdXP/KMBr6cR+QfG9FjkUct+YNiZ8/XzIhsF7DpzzzYlgN5E/xrFqn8c
	Aoh9Ku2qwP6v0yUlToVYi548giLeaSPCpaLHuVuLQEA7Os0D2v0tiydzD8QiDvchl1efzwChOPt0F
	wGPhHUCZklDlh42Vg0hgB+TLuEqdvI+uzdCfQuoqV4yfyFd0LVuuO+MH9MsiG2PJQgqiONUXiClU9
	ftwdwEp1Bs+ApKs5Ge7puZSPJb/1JU5TilgR5gv+l0ccNJFFlQp/N8Fd47WWKRhyWPaapjOC13WFV
	y20oSJCET87j4kktZr7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVnI-00000003uZS-1Bdw;
	Tue, 29 Dec 2026 11:55:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVnD-00000003uZJ-15cV
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:55:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8EA9F44136;
	Tue, 29 Dec 2026 11:55:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9D41F000D9;
	Tue, 29 Dec 2026 11:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545302;
	bh=DKnPS/jNBE6DSYTe1pO7iAdq3wq4sLakPpX+nrxWFEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHotBr3fZ2X/wuo3WHZVlUljL4HmKZl7DsxUjuTApQVIiMvBIN6OkmwR0P6I7gYgM
	 qw7T0gthDjJdKH8GGuxwHSsWex9aOtReEz02sPBfnTcVyFS78ipaMBufopM1uE42nc
	 hBZf7cx6tEfM7sTv9k7v1srsgToiZOl2wstRBmgM82BARNmSujwrdhUc+YpQcwnXZV
	 iPChLQXnQbc/GxzCDk5LzO8T6EJcNEgyB54yQlwtbXCCeS4C0ISU5ZQ3kvYqtqcKDV
	 f0zvOUo04Zu7puc9zFWysxNJvpH+hzFdyRs9O5RHUfzZ8zs5vr6F3NMjgtzj3uPWhG
	 8GHkTkgYVmWBQ==
Message-ID: <sashiko-outbox-291467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme-rdma: unquiesce admin queue on teardown and
 failed configure
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261229114320.694475-3-zong.carry@gmail.com>
References: <20261229114320.694475-1-zong.carry@gmail.com>
 <20261229114320.694475-3-zong.carry@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:55:01 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-rdma: unnecessary synchronize_rcu() on new controller
  creation
--

commit 0c9363c270119f3e44b5c6091de8d3e7dbafbf29
Author: Zong Cao <zong.carry@gmail.com>

nvme-rdma: unquiesce admin queue on teardown and failed configure

This commit quiesces admin_q before starting queue 0 in
nvme_rdma_configure_admin_queue() and always unquiesces it on configure
failure and in nvme_rdma_teardown_admin_queue(), removing the redundant
unquiesce in nvme_rdma_error_recovery_work().

> diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> index c45e45dec2878..cd5b5fcd84613 100644
> --- a/drivers/nvme/host/rdma.c
> +++ b/drivers/nvme/host/rdma.c
> @@ -827,6 +827,7 @@ static int nvme_rdma_configure_admin_queue(struct nvm=
e_rdma_ctrl *ctrl,
> =20
>  	}
> =20
> +	nvme_quiesce_admin_queue(&ctrl->ctrl);
>  	error =3D nvme_rdma_start_queue(ctrl, 0);
>  	if (error)
>  		goto out_remove_admin_tag_set;

[Severity: Medium]
Does nvme_quiesce_admin_queue() need to run when new is true?

Because nvme_rdma_ctrl_ops does not set NVME_F_BLOCKING, admin_tag_set
lacks BLK_MQ_F_BLOCKING and nvme_quiesce_admin_queue() ->
blk_mq_quiesce_queue() -> blk_mq_wait_quiesce_done() blocks on a full
synchronize_rcu().

This adds a grace-period stall to every new nvme-rdma controller creation,
which adds up linearly during multi-controller discovery or connect-all.

When new is true, admin_q was just allocated in NVME_CTRL_CONNECTING
(nvme_dev_open() returns -EWOULDBLOCK and no scan or keep-alive work is
active), so nothing can submit admin commands yet.  Moving
nvme_quiesce_admin_queue() into an else branch of if (new) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229114320.6944=
75-1-zong.carry@gmail.com?part=3D2

