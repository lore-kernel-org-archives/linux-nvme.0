Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5739A606A6A1
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZOIwHaU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E16xnPmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rXHSVc9H0XidtKxRFtT639DLvMdhMWnPCkOxuXWE/Eg=; b=RZOIwHaUFw+c86
	I2KMHOT3Vn4aFRjXLVVow+UZEksUn3gZvo6hP/sO97DtMRIrpZzcZxci6Xx1iofndQdAJnZiXt2eV
	FC5WHq1gYKIzsZxgBmnwFN6AQ+qy2NnnEfXpA/BWXPC+zpHE/SrFebkEBc3Ar1wkOGZMec8Vv3Wf8
	qj7qLhpH2s49pqzvcIMZuzZSiS5aTPFNzsT80j2+PzwVF6d/Ho5dSe/He+0taUdQa1k9zOZTXL/Xx
	TKGxBQMeiO3YNCMO28USUsNNc19Whlv6tA4DcJQ/bVLClmVMmtP+4YvNL4xhgcwC2KI99HXusxvsH
	5jcTu5933ziscET6xuJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdbF-00000008A69-1snF;
	Mon, 21 Dec 2026 13:38:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdbD-00000008A63-2g7e
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:38:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3222142E62
	for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 13:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D201F000DA;
	Mon, 21 Dec 2026 13:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860327;
	bh=rXHSVc9H0XidtKxRFtT639DLvMdhMWnPCkOxuXWE/Eg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E16xnPmKWmjlWGByYXqyfJ2kIRnNHSN156z6rfSTADp5kXEieuonTYD+j8VLGb4mg
	 bqhR3HA3kk3t8hyf6Kw6p7xclX973YB4bjDhIE103TO5dijaPq1xku6rs8zuteUW5X
	 4oeNmtELbUN6OghIwN1v1wfC1zk7C6pQHrjI1n4tHFEak7whYxnWocZONNIIDzxtjm
	 7NTRc+2uB0m1g3xyGW0OiYYog6YQMibS4PLArsjvz3FUtchMmvrvGr5VTXhbY4Hozx
	 WEHbFgyC89TpOudlBG3qwJNLNqOcIh5AsgMH32bhNGfpFo9oNndiIysMS7d0r4oDCl
	 g/KU53MYsaCQQ==
Message-ID: <sashiko-outbox-281723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] nvmet-fcloop: use the named local port when a
 remote port is re-added
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221132113.1887818-5-sashal@kernel.org>
References: <20261221132113.1887818-1-sashal@kernel.org>
 <20261221132113.1887818-5-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:38:46 +0000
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
- [Medium] nvmet-fcloop: unpinned replacement rport UAF in
  fcloop_h2t_xmt_ls_rsp()
- [Low] nvmet-fcloop: unused rport->lport and tport->lport retain
  dangling pointers
--

commit 9ee7b4e6dbe6d03704e857e3a530329de97989f1
Author: Sasha Levin <sashal@kernel.org>

nvmet-fcloop: use the named local port when a remote port is re-added

This commit updates fcloop_alloc_nport() to replace nport->lport with the
local port specified when re-adding a remote port, drops the nport->rport
clear from fcloop_remoteport_delete(), and switches fcloop_t2h_host_traddr()
to read the local port names via rport->remoteport->localport.

> diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
> index 2eeb249ad62eb..18545ea94ba27 100644
> --- a/drivers/nvme/target/fcloop.c
> +++ b/drivers/nvme/target/fcloop.c
> @@ -543,8 +543,8 @@ fcloop_t2h_host_traddr(void *hosthandle, u64 *wwnn, u=
64 *wwpn)
>  {
>  	struct fcloop_rport *rport =3D hosthandle;
> =20
> -	*wwnn =3D rport->lport->localport->node_name;
> -	*wwpn =3D rport->lport->localport->port_name;
> +	*wwnn =3D rport->remoteport->localport->node_name;
> +	*wwpn =3D rport->remoteport->localport->port_name;
>  	return 0;
>  }

[Severity: Low]
Can rport->lport and tport->lport be removed now?

Neither field is read anywhere in fcloop.c after this change, yet
fcloop_create_remote_port() and fcloop_create_target_port() still store
uncounted pointers in them that dangle once fcloop_alloc_nport() swaps
and puts nport->lport.

[ ... ]

> @@ -1420,10 +1419,8 @@ fcloop_alloc_nport(const char *buf, size_t count, =
bool remoteport)
>  		nport->port_role =3D opts->roles;
>  	if (opts->mask & NVMF_OPT_FCADDR)
>  		nport->port_id =3D opts->fcaddr;
> -	if (lport && !nport->lport) {
> -		nport->lport =3D lport;
> -		lport =3D NULL;
> -	}
> +	if (lport)
> +		swap(nport->lport, lport);
>  	spin_unlock_irqrestore(&fcloop_lock, flags);
> =20
>  	if (lport)

[Severity: Medium]
Does replacing nport->lport allow a use-after-free on a replacement rport
in fcloop_h2t_xmt_ls_rsp()?

When rport1 is deleted while it still has an LS request in flight on
tport and the remote port is re-added on another local port,
fcloop_create_remote_port() registers a new rport2 with no active
controllers and points tport->remoteport at rport2.

Because rport1's in-flight LS request only pins rport1 and
fcloop_h2t_xmt_ls_rsp() reads tport->remoteport without a lock or
reference, a concurrent del_remote_port on rport2 can free rport2 before
fcloop_h2t_xmt_ls_rsp() queues the response work:

CPU0 (nvmet_wq)                   CPU1 (del_remote_port on rport2)
fcloop_h2t_xmt_ls_rsp()
  remoteport =3D tport->remoteport
  memcpy(...)
  lsrsp->done(lsrsp)
                                  __unlink_remote_port()
                                  nvme_fc_unregister_remoteport(rport2)
                                    fcloop_remoteport_delete(rport2)
                                      flush_work(&rport2->ls_work)
                                    nvme_fc_rport_put(rport2)
                                      kfree(rport2)
  rport =3D remoteport->private     <-- use-after-free
  spin_lock(&rport->lock)
  list_add_tail(..., &rport->ls_list)
  queue_work(nvmet_wq, &rport->ls_work)

This dereferences freed memory, corrupts the freed spinlock and list,
and schedules work on the freed rport2.  Routing the LS response back to
the originating rport or taking a reference under fcloop_lock before
using tport->remoteport would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132113.1887=
818-1-sashal@kernel.org?part=3D5

