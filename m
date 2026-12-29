Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C51606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 21:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08ww1Xi4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVBSiiWs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LYXwAcC3yHABhRRwKfc2QZZy4R1iogt6tTGAW9mvJ/g=; b=08ww1Xi4M1Ed+z
	SBFg/P+KrWfjM8TiB/bo9kXpzdbO22IhBjOTD7Set1fgsIr2VMM9pT5MKGIe/vzqF8AmcW1vK+3Ja
	P3GnNywWlm9oYWUGEOz8XzuGglGIkfbPVHIwmOHBJa1/iDRtBOhDI8zZoNcwHMUoq+2ev4wq1mKMb
	8p1bObNoKjcrmnuNfP4gZdIlw2IwL2muy7QhfR/ruXeCCJJALS5rq9vfiTdoAFYQjl09MltBMSZTC
	23gDAZUUoxjdop5LBGzUKSQ9X/UachSjMc1vL/N/gWO2yoIeAiGBnH7A179MrlsRRicxjBJQ47nCq
	CFl1hVXGQiVTV5NgMHvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xieLc-00000004blA-3FGj;
	Tue, 29 Dec 2026 21:03:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xieLa-00000004bky-2yqM
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 21:03:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A662A6014D;
	Tue, 29 Dec 2026 21:03:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AEEA1F000D9;
	Tue, 29 Dec 2026 21:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798578185;
	bh=LYXwAcC3yHABhRRwKfc2QZZy4R1iogt6tTGAW9mvJ/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mVBSiiWsqWcgMVcp5fCnjPmXg10Ep3siFk4fnaf3d2IDPLDrE31Mg5TtFx+gONsGj
	 dkislf37tLbogCrkh5dyVNgfcqWvPn9rFkisR+iBC4/WMpRlohhp3YJdloJTWxfaYn
	 J0Ir9fEfbUCgus2Nz6BW/1wJIwgjIl55LPwITuQ/P7WJd1+sZxKmogZ9HX6blcZu6c
	 SaxEsSg83PszWNPcOx7xZLZRns2AGxtaf+a92IVxrvEXPMqrgGG7FaWaYlEzdyqOn0
	 2vKC5fGa7e54wAak1Ckk28wV6qHdKGytyaI7bSiWgpt0PRgDxy3bSs21FscIK0qt2y
	 KRqs10bQ45ATw==
Message-ID: <sashiko-outbox-292091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: retry a buffered request that was only partly
 completed
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261229204753.4136459-1-mc@raidlab.org>
References: <20261229204753.4136459-1-mc@raidlab.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:03:04 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nvmet: nvmet_file_execute_io() replays partial buffered writes
  from offset 0
- [Medium] nvmet: full retry after partial NOWAIT I/O duplicates copies
  and FUA flushes
--

commit 372886fd4fc4bccd26c9bfe28769a766f3012b90
Author: Miroslav Cimerman <mc@raidlab.org>

nvmet: retry a buffered request that was only partly completed

When buffered I/O with IOCB_NOWAIT completes only part of a request,
nvmet_file_execute_io() now returns false so the request is retried in
full without IOCB_NOWAIT on buffered_io_wq.

> diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-c=
md-file.c
> index a2f89ff46229c..ba800470bd1be 100644
> --- a/drivers/nvme/target/io-cmd-file.c
> +++ b/drivers/nvme/target/io-cmd-file.c
> @@ -193,6 +193,10 @@ static bool nvmet_file_execute_io(struct nvmet_req *=
req, int ki_flags)
> =20
>  	ret =3D nvmet_file_submit_bvec(req, pos, bv_cnt, total_len, ki_flags);
> =20
> +	/* Only a part was done without waiting. Retry the whole request. */
> +	if ((ki_flags & IOCB_NOWAIT) && ret >=3D 0 && ret !=3D total_len)
> +		return false;
> +
>  	switch (ret) {
>  	case -EIOCBQUEUED:
>  		return true;

[Severity: High]
Can replaying a partially completed buffered write from offset 0 silently
corrupt data on filesystems that support async buffered writes?

XFS and Btrfs both set FMODE_NOWAIT and FOP_BUFFER_WASYNC.  When an
IOCB_NOWAIT write W1 dirties earlier folios [pos, pos + ret) and hits
-EAGAIN on a later folio, xfs_file_buffered_write() or
btrfs_buffered_write() drops the inode lock and returns ret.  Returning
false here queues W1 on buffered_io_wq with no range lock held:

CPU0                              CPU1
nvmet_file_execute_rw() (W1: A)
  nvmet_file_execute_io(..., IOCB_NOWAIT)
    xfs_file_buffered_write()
      copy A to [pos, pos + ret)
      xfs_iunlock()
      return ret
  nvmet_file_submit_buffered_io()
                                  read R1 [pos, pos + ret) -> sees A
                                  write W2 [pos, pos + ret) =3D B -> ok
nvmet_file_buffered_io_work()
  nvmet_file_execute_io(W1, 0)
    write A to [pos, pos + total_len)  <-- overwrites B with A

Both W1 and W2 complete with NVME_SC_SUCCESS, so the committed update B
from W2 is silently lost even though W2 started after R1 already observed
W1's write.  Advancing pos and the remaining bvec/iter state by ret (like
io_uring's io_write() does), or skipping IOCB_NOWAIT for buffered writes,
would avoid re-writing already-published bytes.

[Severity: Medium]
Even without concurrent writers, does retrying the full request from offset
0 duplicate work on partial reads and FUA writes, and bounce EOF reads
unnecessarily?

On a partially cached buffered read, filemap_read() has already copied
[pos, pos + ret) into req->sg, so replaying from pos rebuilds req->f.bvec
and copies that prefix a second time.

On a buffered FUA write over XFS or Btrfs, nvmet_file_submit_bvec() sets
IOCB_DSYNC alongside IOCB_NOWAIT.  Both xfs_file_buffered_write() and
btrfs_do_write_iter() call generic_write_sync() on the partial prefix
before returning ret, so the retry re-dirties and flushes [pos, pos + ret)
a second time.

Finally, filemap_read() returns -EAGAIN rather than 0 when blocked before
copying any bytes, so checking ret >=3D 0 instead of ret > 0 also bounces
ret =3D=3D 0 (EOF) through buffered_io_wq before it still fails with -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229204753.4136=
459-1-mc@raidlab.org?part=3D1

