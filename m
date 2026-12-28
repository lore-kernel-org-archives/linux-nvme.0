Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C57B606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 06:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/5xQT2W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOwzVF//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J6Lmf/XwQBFXQKVclyZb4YSxCXV8uk8dLvFcThkN2LY=; b=Y/5xQT2WTu77x3
	boPO+nM5BlzpktNTE8OEv/IkC0BnqvTxvrsatF5nBOVqZbNzGIistpQu4S1EkQuLNK3C/WSgY3oiN
	czm2XTYATdhs8bHb+cm3YPc2dNO6VWrG+XrV4Vdp84yjWYyTF8vg/sLT4qsBPmMNG9euURrrbPz9f
	tp0BqjQYlsORSq6sAU74LjxMPyScMPpkq7M2k3Vnwc7tXQbZpKw3m2R52OJLzUN0eELYdUU5kSFV9
	tSUEz5EsZp3Dbplk8HbYozcjSrdfANtvYQ7LixHNhM6R+PzzEv2hJhQlhSX9IePcr7SBbekE6Fqr1
	CJ9l6DBr0sdwITG06oAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4F9-00000001h3U-2bbh;
	Mon, 28 Dec 2026 06:30:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4F9-00000001h3O-14IQ
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 06:30:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 037FF439FF;
	Mon, 28 Dec 2026 06:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E091F000D9;
	Mon, 28 Dec 2026 06:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439402;
	bh=J6Lmf/XwQBFXQKVclyZb4YSxCXV8uk8dLvFcThkN2LY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hOwzVF//IPxNBzAo/9M6A+pAbiA/xVU/aXB7RoGc+9KuswAZkia3nlXfJptxKxH5n
	 id/3JpoEo2f8b7Gb1cLjmExhDGa40u5ro4F9XIBhKWTHt/onwWDgd1CFP/v8s5RtdX
	 qSEPzdruUDRKc4aLnq+3NBqoB6bU/dFRnjvm+30yws+7HXkPk2dMYg41PiaiCx51p0
	 zr4z5LnId6bjMsNJfE/KRblM3/wQ5NF9UOJ8bArgwGYW4fsCk2mSYLMKcwBHZGi/LH
	 fSmeihwV/izh2pxZ6HkgQjqKNBOlaOCgLVslrkNxNrGomzL2tfdlPN12cgzTXsNNLR
	 mJxvb4hvIsO5A==
Message-ID: <sashiko-outbox-290064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] nvme: multipath: serialize the ANA state update of a
 namespace path
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261228061405.3494058-1-kanie@linux.alibaba.com>
References: <20261228061405.3494058-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:30:02 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme: multipath: race re-caching pending path in
  head->current_path[]
--

commit 6199e4b30dcf36d72524a74a7db74a8e8efea54f
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: multipath: serialize the ANA state update of a namespace path

This commit moves the ANA state update in nvme_mpath_add_disk() under
ctrl->ana_lock so it does not overwrite a state assigned by a concurrent
ANA log update, preserves NVME_NS_ANA_PENDING when set, and drops the
path from head->current_path[] while pending.

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index e2ded689323e4..10bd51fdc4b5f 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c

[ ... ]

> @@ -1512,34 +1528,68 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns =
*ns)
> =20
>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>  {

[ ... ]

> +		/*
> +		 * The group of the namespace is not in the ANA log, or the log
> +		 * and Identify name different groups: the namespace has moved
> +		 * and the state is not known to be current, so re-read the log.
> +		 */
> +		if (!desc.state || ns->ana_grpid !=3D le32_to_cpu(anagrpid))
> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	}
> +	pending =3D test_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	/*
> +	 * A log update may have cached the path for a node while its state
> +	 * still was optimized.  The cached path is used without looking at
> +	 * the flag, so drop it here, where no log update can cache the path
> +	 * again in between.
> +	 */
> +	if (pending)
> +		nvme_mpath_clear_current_path(ns);
> +	ana_state =3D ns->ana_state;
> +	mutex_unlock(&ns->ctrl->ana_lock);

[Severity: Medium]
Can a concurrent __nvme_find_path() re-cache a pending path in
head->current_path[] right after nvme_mpath_clear_current_path() clears
it?

ctrl->ana_lock serializes against ANA log updates, but __nvme_find_path()
runs under head->srcu without ctrl->ana_lock (for example from
nvme_numa_path() during I/O submission).  If ns->ana_state is already
NVME_ANA_OPTIMIZED from an earlier ANA log update whose group differs
from Identify:

CPU0                              CPU1
nvme_mpath_add_disk()             __nvme_find_path()  [under head->srcu]
                                    nvme_path_is_disabled(ns) =3D=3D false
                                    found =3D ns
  mutex_lock(&ctrl->ana_lock)
  set_bit(NVME_NS_ANA_PENDING,
          &ns->flags)
  nvme_mpath_clear_current_path(ns)
  mutex_unlock(&ctrl->ana_lock)
                                    rcu_assign_pointer(
                                      head->current_path[node], found)
                                      <-- re-caches pending path

Because nvme_numa_path() only checks nvme_path_is_optimized(ns) without
testing NVME_NS_ANA_PENDING, subsequent I/O on that node keeps going to
the pending path until ana_work updates ns->ana_state or I/O fails over
on an ANA error.

Waiting for synchronize_srcu(&ns->head->srcu) between setting
NVME_NS_ANA_PENDING and clearing head->current_path[] (outside
ctrl->ana_lock), or checking NVME_NS_ANA_PENDING in
nvme_path_is_optimized(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228061405.3494=
058-1-kanie@linux.alibaba.com?part=3D1

