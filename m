Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2B9606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hJpU4Ncr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPgrgF73
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TjWwVmAJOay8qi1t+B0AcafOmNdaMY1b2oJd3pCHNnY=; b=hJpU4NcrnbH00i
	59yGIU3HyxgoQB8ok9v6OrhM4cMOPxs61ni2NfqzqiDsc2+DNiYdGtX6XEtyd48QZWXEK96fP3kcK
	GIW0vSU1GVOIIk7kMbG+hllCj4hVba3c1K4B0m9Tssw+NoOSVhLgri5xSfT7isBrPspQ/qan7CjV1
	0eMWFSJoaAdXVUsIXAvuRZsMgIineQ9ye+gmTDFSNmbWfQ9CnhvwC2CtzlMP0410Wt6Sx58fYoIMv
	j7QvuO9tPo8qjejFgqVg/5DMac5ZyQXEA/nMFvLGQXLJOCaNu+tLtdEkmCajwzhKDHnX2msaVVRCp
	c4UPa0i5oxyBXETTw9NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCkc-0000000799d-08wr;
	Thu, 31 Dec 2026 09:47:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCkb-0000000799V-1N97
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 09:47:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB0FF611A3;
	Thu, 31 Dec 2026 09:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0961F000DA;
	Thu, 31 Dec 2026 09:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710432;
	bh=TjWwVmAJOay8qi1t+B0AcafOmNdaMY1b2oJd3pCHNnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iPgrgF73PtHpBFOSzmhHWK1fvaz+R5ik1GTLCN6T3xyb6pPN8sJEjnGofSY2Vokzz
	 0hhAD5UFJlEC2/I1qb+08321L6ExulSbLd4N8MN9/wK4segf4OypoxlbWqCLOZ1BR6
	 F19TS0mPlRTdjsGqeky1BOmAaBgr8gVM62h2ZCRH8C2KeFmqNVcNLetHUF93B2MXpM
	 J3iiagVEprpei/D4/ncyD8TBNMSqM37Hsme3S0qrGN+t6BOxXUyGmu2m3+jVGySm9Y
	 J8/edMdd4svhgwTbXDxbf4oxE/tB69nV6/jabxdDQKeMjdUqDXbXzBjyxNSBrLB4T7
	 +zWFgZF8LX4VA==
Message-ID: <sashiko-outbox-293804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme: use XArray for namespace lookup in
 nvme_find_get_ns()
To: "Cao Kai" <ck@hitmux.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261231093555.468837-1-ck@hitmux.com>
References: <20261231093555.468837-1-ck@hitmux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:47:11 +0000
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

commit 3c395633ce8ca452fb4ba6c2e1ed29c6cbba7026
Author: Cao Kai <ck@hitmux.com>

nvme: use XArray for namespace lookup in nvme_find_get_ns()

This patch adds an auxiliary XArray (namespaces_xa) to struct nvme_ctrl
and uses it in nvme_find_get_ns() instead of linearly walking
ctrl->namespaces.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..d12b7b2c83b82 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -4321,40 +4321,60 @@ static int nvme_init_ns_head(struct nvme_ns *ns, =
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
> +static int nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
>  {
>  	struct nvme_ns *tmp;
> +	int ret;
> +
> +	lockdep_assert_held(&ns->ctrl->namespaces_lock);
> +
> +	ret =3D xa_insert(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns,
> +			GFP_KERNEL);
> +	if (ret)
> +		return ret;
> =20
>  	list_for_each_entry_reverse(tmp, &ns->ctrl->namespaces, list) {
>  		if (tmp->head->ns_id < ns->head->ns_id) {
>  			list_add_rcu(&ns->list, &tmp->list);
> -			return;
> +			return 0;
>  		}
>  	}
>  	list_add_rcu(&ns->list, &ns->ctrl->namespaces);
> +	return 0;
> +}
> +
> +static void nvme_ns_del_from_ctrl_list(struct nvme_ns *ns)
> +{
> +	lockdep_assert_held(&ns->ctrl->namespaces_lock);
> +
> +	/*
> +	 * Use pointer-matched xa_cmpxchg() with gfp=3D0: storing NULL never
> +	 * allocates, and double removal from nvme_ns_remove() after
> +	 * nvme_remove_nsid_range() / nvme_remove_namespaces() is a safe no-op
> +	 * that cannot erase a newer ns reusing the same nsid.
> +	 */
> +	xa_cmpxchg(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns, NULL, 0);
> +	list_del_rcu(&ns->list);
>  }

[Severity: Low]
Should namespaces_xa be indexed by nsid - 1 instead of the 1-based nsid?

NVMe namespace IDs start at 1, so indexing directly by nsid leaves slot 0
permanently empty.  XArray only stores a lone entry inline in xa_head at
index 0, so every single-namespace controller allocates a 576-byte
struct xa_node and takes an extra dereference in nvme_find_get_ns().

That extra level hits per-I/O lookups from nvmet_passthru_execute_cmd(),
and the off-by-one shift also bumps the tree depth at 64 and 4096
namespaces.

Indexing by nsid - 1, with an early !nsid check in nvme_find_get_ns() so
a zero nsid does not wrap, would preserve the zero-node fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231093555.4688=
37-1-ck@hitmux.com?part=3D1

