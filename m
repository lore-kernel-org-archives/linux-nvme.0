Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED58B606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 09:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QZ6z318G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGsjsMmJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z1T51org/jhrsJa4Y0DZJoBJXIX549XCSjq2dO5Fcpk=; b=QZ6z318G9sxjUZ
	NvgJCFXYPbWcHW5oBhywtL82nFjSN2LfIkcObDKmPl8xOZEhay+238zYYOYC/zaNrM/51QfNiEAFL
	iGK8UTMmEotsmfUIMv1Ionbs0mAyUwPScPPnRxOTqK5Iu8PCZSP2e7tPH0OIJBLXPa/V+VElux9eM
	KVsAiIMuGBuMUfSQ4ahWGFzKy2bkILx5rWXjdkjsssfcCVB3Zfr79xZWyGuaH2zey4O/mn5FOIgCf
	OSl72INV0YE/nLEoILYlhOOVWgFHihDlti+z7R0YeF0mvJbZWyDL8WCAz/TFLKEryS4tWZIdZIuGc
	CsX/rkK0HspwX21NutAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ3P-000000013UF-2we5;
	Fri, 01 Jan 2027 09:36:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZ3O-000000013U9-1SxB
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 09:36:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B00DD42A1F;
	Fri,  1 Jan 2027 09:36:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7F41F000C4;
	Fri,  1 Jan 2027 09:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796165;
	bh=z1T51org/jhrsJa4Y0DZJoBJXIX549XCSjq2dO5Fcpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGsjsMmJewDVzuymW0BalIzA5PquKJJQQudaWeuVpit52HAt6uAN27/VEuz0Ki/3s
	 9hkaCAGN3UKCrNI1idiuh1NaQzwmwj1/x37i3AB6iMrMmnIYg1+ijEMbvZCp7UfvER
	 t+MA5jLUV1sjSlUgrcBRF13LYAZQ+X4TCPy0tDMjyCWFDem5r+gJCyuu5u6Dj5g6xr
	 rqcUa5YeNg3dV7uWTRogylAv+o1gx2HZSh4KFJnWTkg3kGB7ZpjHZUNgwzg/uIVxBv
	 3iBlAyDMYQYW/OHENDf0PcQaGDygqRCmsbIJNE/9sHh6az8Qdw11iousKbIxNTa8jc
	 ms/2W4PGZTlWQ==
Message-ID: <sashiko-outbox-294638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme: use XArray for namespace lookup in
 nvme_find_get_ns()
To: "Cao Kai" <ck@hitmux.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270101091232.759663-1-ck@hitmux.com>
References: <20270101091232.759663-1-ck@hitmux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 09:36:05 +0000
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
- [Low] nvme: 1-based nsid key defeats XArray zero-node fast path in
  namespaces_xa
--

commit b0559ba281786a105016a7711b1b01bc6bd25986
Author: Cao Kai <ck@hitmux.com>

nvme: use XArray for namespace lookup in nvme_find_get_ns()

This commit adds an auxiliary XArray (namespaces_xa) to struct nvme_ctrl
so that nvme_find_get_ns() can look up namespaces by nsid without linearly
walking ctrl->namespaces.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..34fbfaf2b65b2 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -4321,40 +4321,62 @@ static int nvme_init_ns_head(struct nvme_ns *ns, =
struct nvme_ns_info *info)
> =20
>  struct nvme_ns *nvme_find_get_ns(struct nvme_ctrl *ctrl, unsigned nsid)
>  {
> -	struct nvme_ns *ns, *ret =3D NULL;
> +	struct nvme_ns *ns;
>  	int srcu_idx;
> =20
> +	/*
> +	 * xa_load() acquires regular RCU internally for xa_node traversal,
> +	 * while ctrl->srcu protects struct nvme_ns lifetime up through
> +	 * nvme_get_ns() against synchronize_srcu() before kfree(ns).
> +	 */
>  	srcu_idx =3D srcu_read_lock(&ctrl->srcu);
> -	list_for_each_entry_srcu(ns, &ctrl->namespaces, list,
> -				 srcu_read_lock_held(&ctrl->srcu)) {
> -		if (ns->head->ns_id =3D=3D nsid) {
> -			if (!nvme_get_ns(ns))
> -				continue;
> -			ret =3D ns;
> -			break;
> -		}
> -		if (ns->head->ns_id > nsid)
> -			break;
> -	}
> +	ns =3D xa_load(&ctrl->namespaces_xa, nsid);
> +	if (ns && !nvme_get_ns(ns))
> +		ns =3D NULL;
>  	srcu_read_unlock(&ctrl->srcu, srcu_idx);
> -	return ret;
> +	return ns;
>  }
>  EXPORT_SYMBOL_NS_GPL(nvme_find_get_ns, "NVME_TARGET_PASSTHRU");
> =20
>  /*
> - * Add the namespace to the controller list while keeping the list order=
ed.
> + * Add the namespace to the controller XArray and ordered list.
>   */
> -static void nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
> +static int nvme_ns_add_to_ctrl_list(struct nvme_ctrl *ctrl, struct nvme_=
ns *ns)
> +	__must_hold(&ctrl->namespaces_lock)
>  {
>  	struct nvme_ns *tmp;
> +	int ret;
> +
> +	lockdep_assert_held(&ctrl->namespaces_lock);
> =20
> -	list_for_each_entry_reverse(tmp, &ns->ctrl->namespaces, list) {
> +	ret =3D xa_insert(&ctrl->namespaces_xa, ns->head->ns_id, ns, GFP_KERNEL=
);
> +	if (ret)
> +		return ret;

[ ... ]

> +static void nvme_ns_del_from_ctrl_list(struct nvme_ctrl *ctrl,
> +				       struct nvme_ns *ns)
> +	__must_hold(&ctrl->namespaces_lock)
> +{
> +	lockdep_assert_held(&ctrl->namespaces_lock);
> +
> +	/*
> +	 * Use pointer-matched xa_cmpxchg() with gfp=3D0: storing NULL never
> +	 * allocates, and double removal from nvme_ns_remove() after
> +	 * nvme_remove_nsid_range() / nvme_remove_namespaces() is a safe no-op
> +	 * that cannot erase a newer ns reusing the same nsid.
> +	 */
> +	xa_cmpxchg(&ctrl->namespaces_xa, ns->head->ns_id, ns, NULL, 0);
> +	list_del_rcu(&ns->list);
>  }

[Severity: Low]
Does indexing namespaces_xa by the 1-based nsid defeat XArray's zero-node
fast path?

NVMe namespace IDs are always >=3D 1, so index 0 stays permanently empty.
XArray only stores a single entry inline in xa_head when the index is 0;
for any index >=3D 1, xas_expand() allocates a 576-byte struct xa_node.

On a single-namespace controller (nsid =3D=3D 1), this allocates an xa_node
and adds an extra cacheline dereference on every nvme_find_get_ns()
lookup, including per-I/O calls from nvmet_passthru_execute_cmd().  It
also adds an extra tree level at power-of-64 namespace counts (64, 4096).

Using nsid - 1 as the XArray key across lookup, insert, and delete (with
an early if (unlikely(!nsid)) return NULL; guard in nvme_find_get_ns())
would keep single-namespace lookups inline in xa_head and avoid the
off-by-one height bump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101091232.7596=
63-1-ck@hitmux.com?part=3D1

