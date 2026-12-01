Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD84D606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 17:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BTX0Tq1z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQNww/GQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=huIt4u2DWuCLFXTuej1Blee3zLlzd1e9Ff1X5jfSBeY=; b=BTX0Tq1zkB2MUdvYMnJ3CZuhMI
	5H9mhspoX6FULuvxN1aCXRxXPubz73lL1U9TjgD2vxTKf4+N1f2Kf/Lk9DIuGeBdxq4ZMCZgaIcvH
	03FdEKcTUNua9sCEI1APCWPPuujTVD/D+bDViDz5e6FZWZKNy/2/DF/8/BdMG6C4FxvwEd2Vdf06R
	4NmBKs7NRyoFrO9ATqg2zz+oe/47UHwous1kiEZpM0cFxHev4+5iqhXbsoL+ttOPztCNTsMifIKgC
	pH6AGKX0FAe8hZWchwy1NDvQXtLyozZK9liKIhFQUBPAOf/xYj7pM4ww0PvSv/tg21kJ0KVtvSwex
	kLw1IJEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRrd-00000008y1b-48Pi;
	Tue, 01 Dec 2026 17:42:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRrZ-00000008y14-1fBR
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 17:41:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0A8241634;
	Tue,  1 Dec 2026 17:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F591F00893;
	Tue,  1 Dec 2026 17:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146916;
	bh=huIt4u2DWuCLFXTuej1Blee3zLlzd1e9Ff1X5jfSBeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQNww/GQxXpcIwMIBnv5NAS2XaETR91jZ4xqxsBpMfU5W4AKzJMS6icLtWIRVKUua
	 6fsX76Tv17r4jgErYQGkPBB/0MEOmKEDAvur1gOoP4lTaab+lL+Mm0GjFz4Cj3BaKV
	 gRGFL7di23L07xnqfcWxAyvEcFX1WVmKmYxxwfs1cRIYgeRklyz7J0ZMTInArljXJA
	 W94D6PJmVRw8dGtkUaE/H7pB3vb0F80wvGD4efJzCGwQt7wbfxsoa8kKeXmNmL1BVA
	 I7uCrnHDcosIbgpwyiLFwSeuHhOKFYGI/HDrb3mALlgsUgPETIHqyk43UZDAKg5AFn
	 fcDMaymvw9eDA==
Message-ID: <sashiko-outbox-243873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: pr: fix use-after-free of per-controller ref
 during preempt-and-abort
To: "Bilal Hashim" <AeeSec@126.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <179614571010.1268.3635657573115762278@126.com>
References: <179614571010.1268.3635657573115762278@126.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:41:56 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nvmet: pr: missing rcu_barrier() on module exit for call_rcu()
  callbacks
--

commit ebe935e60f135c9929e022f96b4706cc10465422
Author: Bilal Hashim <AeeSec@126.com>

nvmet: pr: fix use-after-free of per-controller ref during preempt-and-abort

This commit adds a kref and RCU-deferred teardown to struct
nvmet_pr_per_ctrl_ref so controller teardown cannot free pc_ref while
PREEMPT_AND_ABORT is iterating ns->pr_per_ctrl_refs.

> diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
> index 8c818f24815bd..e5eb83a3169d1 100644
> --- a/drivers/nvme/target/pr.c
> +++ b/drivers/nvme/target/pr.c
> @@ -474,19 +474,45 @@ static void nvmet_pr_confirm_ns_pc_ref(struct percp=
u_ref *ref)
>  	complete(&pc_ref->confirm_done);
>  }
> =20
> +static void nvmet_pr_free_pc_ref_rcu(struct rcu_head *rcu)
> +{
> +	struct nvmet_pr_per_ctrl_ref *pc_ref =3D
> +		container_of(rcu, struct nvmet_pr_per_ctrl_ref, rcu);
> +
> +	percpu_ref_exit(&pc_ref->ref);
> +	kfree(pc_ref);
> +}
> +
> +static void nvmet_pr_free_pc_ref(struct kref *kref)
> +{
> +	struct nvmet_pr_per_ctrl_ref *pc_ref =3D
> +		container_of(kref, struct nvmet_pr_per_ctrl_ref, kref);
> +
> +	call_rcu(&pc_ref->rcu, nvmet_pr_free_pc_ref_rcu);
> +}

[Severity: High]
Can nvmet_pr_free_pc_ref_rcu() run after the nvmet module is unloaded?

Neither nvmet_pr_exit_ns() nor nvmet_exit() calls rcu_barrier(), and
free_module() only calls synchronize_rcu(), which does not wait for
pending call_rcu() callbacks.  If nvmet.ko is unloaded right after tearing
down a controller or namespace with reservations enabled, the deferred
nvmet_pr_free_pc_ref_rcu() callback can execute after the module text has
been unmapped.  Adding rcu_barrier() to nvmet_exit() would ensure all
queued callbacks finish before the module is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179614571010.1268.3=
635657573115762278@126.com?part=3D1

