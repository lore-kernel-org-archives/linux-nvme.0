Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286D7606A683
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 20:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=13GiKwuH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crzfdpYF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3GDpNnrWwzFRZqXRooVmhaCTv2DlqrLCMb7kpQhPW9c=; b=13GiKwuHy4RvNs
	8D2q75Uh1KKPQo3zVILum9CztUcx2e9VnTFOf+YptrOX1RXWn2TtJQCSBx0suVb6rdRzyo6chsH7K
	DUJ5pYB23su3MXd92UcGIjLA6BQFLP5D1C3ZwkHv9Jlkzmw7vGB1RRb6fxg407xoeyJ0OqYYbBEPl
	QqHgk6ARVRDtInJrrJurlCcA12VzuJFt1TpQr9HXeZV8m59GKsqnMcJlNmyk5qricrOmS53MF3Y2j
	PRJ+IyLK02W3BdXO0z5XxUns5pOE4farEH3B00VeLIW4yvL1RVuyWuk78xVWIcjZmEG7ur34g7S66
	ewOoym4whfclC6252g4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN4a-00000000WX9-3t57;
	Thu, 31 Dec 2026 20:48:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN4Z-00000000WWy-421v
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 20:48:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 532D14424C;
	Thu, 31 Dec 2026 20:48:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2271A1F000D0;
	Thu, 31 Dec 2026 20:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798750111;
	bh=3GDpNnrWwzFRZqXRooVmhaCTv2DlqrLCMb7kpQhPW9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=crzfdpYFp/FVdI8b2gyfNskjd4wGir9QHDazAJcufrRzNbBbkCbQQRNLNrjQSfqSo
	 ShSSd6vnG13HDu/MvsXXGIDZErP/z3VSt//vDSZLHWFYcNTPP9G1uSLMmtw0POvY9u
	 ybxeG3dDK1pVPHmrzK6XZePEie7G+QYKgK5uWWsq3abJs58RVg8husYihnl2GCUE8J
	 Z9Wx1sYKBbRfw16OJNUR3I6PGhoI8DikcAdZ1oVEiOsvGwzDARWd+7B2BVCZwpgMY4
	 K1KqPgNZN8ucD+v9URHyq0/HazffU2e7wc5nMaYyGSIhIVWTbCxa5pcjPdRcE0SCO9
	 PBVkXPqBKMyrA==
Message-ID: <sashiko-outbox-294263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-fcloop: flush RSCN work before freeing remote
 port
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261231203152.3229042-1-0xbeac@gmail.com>
References: <20261231203152.3229042-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:48:30 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvmet-fcloop: fcloop_exit() destroys lsreq_cache while
  system_wq/ctrls use it
- [Medium] nvmet-fcloop: double-read NULL deref of remoteport in
  fcloop_tgt_rscn_work()
- [Medium] nvmet-fcloop: stale tport->remoteport UAF when target port
  unlinks first
- [Medium] nvmet-fcloop: fcloop_exit() unlinks tport first and flushes
  nvmet_wq too late
--

commit 7acea22a1f1159603aa3717488b71f07df4db9e4
Author: Yuansheng Yang <0xbeac@gmail.com>

nvmet-fcloop: flush RSCN work before freeing remote port

This commit flushes nvmet_wq before unregistering a remote port in
fcloop_delete_remote_port() and before destroying lsreq_cache in
fcloop_exit().

> diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
> index e0ce7c5d5ed5a..ede4e59367933 100644
> --- a/drivers/nvme/target/fcloop.c
> +++ b/drivers/nvme/target/fcloop.c
> @@ -1535,6 +1535,7 @@ fcloop_delete_remote_port(struct device *dev, struc=
t device_attribute *attr,
>  		goto out_nport_put;
>  	}
> =20
> +	flush_workqueue(nvmet_wq);
>  	ret =3D __remoteport_unreg(nport, rport);
> =20
>  out_nport_put:

[Severity: Medium]
Can an in-flight fcloop_tgt_rscn_work() still hit a NULL pointer
dereference on tport->remoteport while flush_workqueue(nvmet_wq) waits?

fcloop_tgt_rscn_work() reads tport->remoteport twice without holding
fcloop_lock or caching a single load:

drivers/nvme/target/fcloop.c:fcloop_tgt_rscn_work() {
	...
	if (tport->remoteport)
		nvme_fc_rescan_remoteport(tport->remoteport);
	...
}

If __unlink_remote_port() clears tport->remoteport between those two
reads, the second load can pass NULL to nvme_fc_rescan_remoteport(),
which unconditionally dereferences rport->lport.  Reading
tport->remoteport once under fcloop_lock (or via READ_ONCE/WRITE_ONCE)
into a local pointer before the check would avoid this.

[Severity: Medium]
Does flushing nvmet_wq here still leave a use-after-free on
tport->remoteport if the target port is unlinked first?

__unlink_target_port() sets nport->tport =3D NULL without clearing
tport->remoteport, so a subsequent __unlink_remote_port() skips clearing
tport->remoteport because nport->tport is already NULL:

CPU0                   CPU1                   CPU2
fcloop_delete_target_port()
  __unlink_target_port()
    nport->tport =3D NULL
                       fcloop_delete_remote_port()
                         __unlink_remote_port()
                         flush_workqueue(nvmet_wq)
                         __remoteport_unreg()
                           kfree(rport)
                                              nvmet_fc_discovery_chg()
                                                fcloop_tgt_discovery_evt()
                                                ...
                                                fcloop_tgt_rscn_work()
                                                  nvme_fc_rescan_remoteport=
()
                                                    <-- use-after-free

Clearing tport->remoteport inside __unlink_target_port() as well would
prevent a late discovery event from seeing a stale remoteport pointer.

> @@ -1807,6 +1808,7 @@ static void __exit fcloop_exit(void)
> =20
>  	device_destroy(&fcloop_class, MKDEV(0, 0));
>  	class_unregister(&fcloop_class);
> +	flush_workqueue(nvmet_wq);
>  	kmem_cache_destroy(lsreq_cache);
>  }

[Severity: Medium]
Is flush_workqueue(nvmet_wq) too late here to protect remoteport during
fcloop_exit()?

The port teardown loop unlinks the target port before the remote port
(__unlink_target_port() then __unlink_remote_port()), so nport->tport is
already NULL and tport->remoteport is never cleared.  It then calls
__remoteport_unreg() for every remote port before this flush runs.

If fcloop_delete_target_port() already unlinked tport concurrently,
fcloop_exit() skips __targetport_unreg() and calls __remoteport_unreg()
with no preceding flush_workqueue(nvmet_wq), freeing remoteport while
an in-flight fcloop_tgt_rscn_work() still uses tport->remoteport.
Unlinking rport before tport (or clearing tport->remoteport in
__unlink_target_port()) and flushing nvmet_wq before __remoteport_unreg()
would close this window.

[Severity: High]
Can kmem_cache_destroy(lsreq_cache) still run while system_wq or host
controllers are using lsreq_cache objects?

During fcloop_exit(), __targetport_unreg() sends disconnect LS requests
via fcloop_t2h_ls_req(), which allocates from lsreq_cache and passes the
request to nvme_fc_rcv_ls_req() -> schedule_work(&rport->lsrcv_work) on
system_wq.  nvme_fc_unregister_remoteport() does not flush
rport->lsrcv_work, and flush_workqueue(nvmet_wq) does not drain
system_wq.

As a result, kmem_cache_destroy(lsreq_cache) can run with live objects
still allocated, and fcloop_t2h_xmt_ls_rsp() can later free into the
destroyed cache or re-queue tport->ls_work onto nvmet_wq.

Similarly, when a host controller is active (act_ctrl_cnt > 0),
nvme_fc_unregister_remoteport() returns asynchronously while controller
teardown continues calling fcloop_h2t_ls_req() and allocating from
lsreq_cache.

In addition, device_destroy() and class_unregister() run after the port
teardown loops, so concurrent writes to /sys/class/fcloop/ctl/add_*_port
can create new ports that are never unregistered before lsreq_cache is
destroyed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203152.3229=
042-1-0xbeac@gmail.com?part=3D1

