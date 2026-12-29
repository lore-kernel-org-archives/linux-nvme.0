Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BDF606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 22:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ITV90Fi3;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=yuHSCOJi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X0EBBGREoBgTW6NhAy4EiuvLS4SOFRO+pDxBhX/+SOA=; b=ITV90Fi3FxzoY3
	sjyB7Y9AH6ZeEN0Zx5SUEVUjTcrIfmgYFa3/VySCDY7aSBIhcTK1k/Ws7wJtpIJ9CTvku1PreY/Gu
	Gc+fNxxvM2p4LbujRtuFaCgjw3qC/nErv0fPImaLKQCopkvJvHEEqgFht2RxHfMG+B5zvW04w7Z0y
	XFGQMjbsRTPyS+h31fz3tXks9yF1I5esCSw2pVHuV3cs8G6IYW2VyEZYK/XzL2ivCUtYdt7h7YsE4
	ELIsdIOjcCuo+Yr7Yu1IpgnSDNSfNBy7R368j9fuvnNwhFPUnfDtsA5U71t/8DFF6OaT3c8yIceyG
	kXR7PElFNtZjkWbRae5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifhg-00000004hy9-1VuK;
	Tue, 29 Dec 2026 22:30:00 +0000
Received: from mail-4397.protonmail.ch ([185.70.43.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifhc-00000004hxH-3Q5j
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 22:29:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798583392; x=1798842592;
	bh=X0EBBGREoBgTW6NhAy4EiuvLS4SOFRO+pDxBhX/+SOA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yuHSCOJiq4SDszSHfztkwIKboCtQegeP9/EDQb87paGzSno/H2XzwtyWf7Kj3YSqJ
	 NwUsYnXQbcEsY+O0HsMwClBQ+/5qgt5kI1L5cOVWyc6QCLK9BJMRykFUFfsrcqrf0u
	 iH7//NjGimtn6CR9nilrSnxYSCIQBM+Q8oD1MvIOBHpl6G1z3p7KQYQVi60gzDFYXP
	 KtNSFALG+62J0XNywfHVLkB5jaY2+7Ewx4s2eZnF/ho1S2CI1UpJ8jzhnAqp/zZRmf
	 LmT0qTNQfpjoUFZ/BS3aFuiOckSmfCH08hmSsbjKvWFNBh8vM9IDlS9P/1tAMbErUD
	 +Vtbt3ie9VDhA==
Date: Tue, 29 Dec 2026 22:29:48 +0000
To: sashiko-reviews@lists.linux.dev
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-nvme@lists.infradead.org, Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH] nvmet: retry a buffered request that was only partly completed
Message-ID: <x4gYGE5oashiXV2iNKKpAaEWSlPb7_2t2zqB2l6-vJRXRVuvrQ4V1E3eMIy6sQF0MZJpbdHaGROINqpgKZGjTjSn35IZOCw5B3dQiija19k=@raidlab.org>
In-Reply-To: <sashiko-outbox-292091@kernel.org>
References: <20261229204753.4136459-1-mc@raidlab.org> <sashiko-outbox-292091@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 7f9bd118a3b9c65ed349fa193bf536ec14859467
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_142957_490083_A082BCB9 
X-CRM114-Status: GOOD (  18.59  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvmet: nvmet_file_execute_io() replays partial buffered writes
>   from offset 0
> - [Medium] nvmet: full retry after partial NOWAIT I/O duplicates copies
>   and FUA flushes
> --
>=20
> commit 372886fd4fc4bccd26c9bfe28769a766f3012b90
> Author: Miroslav Cimerman <mc@raidlab.org>
>=20
> nvmet: retry a buffered request that was only partly completed
>=20
> When buffered I/O with IOCB_NOWAIT completes only part of a request,
> nvmet_file_execute_io() now returns false so the request is retried in
> full without IOCB_NOWAIT on buffered_io_wq.
>=20
> > diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io=
-cmd-file.c
> > index a2f89ff46229c..ba800470bd1be 100644
> > --- a/drivers/nvme/target/io-cmd-file.c
> > +++ b/drivers/nvme/target/io-cmd-file.c
> > @@ -193,6 +193,10 @@ static bool nvmet_file_execute_io(struct nvmet_req=
 *req, int ki_flags)
> >
> >  =09ret =3D nvmet_file_submit_bvec(req, pos, bv_cnt, total_len, ki_flag=
s);
> >
> > +=09/* Only a part was done without waiting. Retry the whole request. *=
/
> > +=09if ((ki_flags & IOCB_NOWAIT) && ret >=3D 0 && ret !=3D total_len)
> > +=09=09return false;
> > +
> >  =09switch (ret) {
> >  =09case -EIOCBQUEUED:
> >  =09=09return true;
>=20
> [Severity: High]
> Can replaying a partially completed buffered write from offset 0 silently
> corrupt data on filesystems that support async buffered writes?
>=20
> XFS and Btrfs both set FMODE_NOWAIT and FOP_BUFFER_WASYNC.  When an
> IOCB_NOWAIT write W1 dirties earlier folios [pos, pos + ret) and hits
> -EAGAIN on a later folio, xfs_file_buffered_write() or
> btrfs_buffered_write() drops the inode lock and returns ret.  Returning
> false here queues W1 on buffered_io_wq with no range lock held:
>=20
> CPU0                              CPU1
> nvmet_file_execute_rw() (W1: A)
>   nvmet_file_execute_io(..., IOCB_NOWAIT)
>     xfs_file_buffered_write()
>       copy A to [pos, pos + ret)
>       xfs_iunlock()
>       return ret
>   nvmet_file_submit_buffered_io()
>                                   read R1 [pos, pos + ret) -> sees A
>                                   write W2 [pos, pos + ret) =3D B -> ok
> nvmet_file_buffered_io_work()
>   nvmet_file_execute_io(W1, 0)
>     write A to [pos, pos + total_len)  <-- overwrites B with A
>=20
> Both W1 and W2 complete with NVME_SC_SUCCESS, so the committed update B
> from W2 is silently lost even though W2 started after R1 already observed
> W1's write.  Advancing pos and the remaining bvec/iter state by ret (like
> io_uring's io_write() does), or skipping IOCB_NOWAIT for buffered writes,
> would avoid re-writing already-published bytes.

The case that Sashiko points out here (A written and read, B written,
A written again) needs 2 writes in-flight at the same time, and to the
best of my knowledge the NVMe spec does not guarantee any order of
these [1]. It seems like this would be an issue only for a misbehaving
host, right?

Either way, would you like me to handle this? If yes, I would do the
position advancement as Sashiko suggests.

> [Severity: Medium]
> Even without concurrent writers, does retrying the full request from offs=
et
> 0 duplicate work on partial reads and FUA writes, and bounce EOF reads
> unnecessarily?
>=20
> On a partially cached buffered read, filemap_read() has already copied
> [pos, pos + ret) into req->sg, so replaying from pos rebuilds req->f.bvec
> and copies that prefix a second time.
>=20
> On a buffered FUA write over XFS or Btrfs, nvmet_file_submit_bvec() sets
> IOCB_DSYNC alongside IOCB_NOWAIT.  Both xfs_file_buffered_write() and
> btrfs_do_write_iter() call generic_write_sync() on the partial prefix
> before returning ret, so the retry re-dirties and flushes [pos, pos + ret=
)
> a second time.
>=20
> Finally, filemap_read() returns -EAGAIN rather than 0 when blocked before
> copying any bytes, so checking ret >=3D 0 instead of ret > 0 also bounces
> ret =3D=3D 0 (EOF) through buffered_io_wq before it still fails with -EIO=
.

Yes, the ret > 0 check would be better and save a "roundtrip" before
returning -EIO.

[1] NVM Command Set Specification revision 1.1, section 2.1.2 Command
    Ordering Requirements

Thanks,
Miroslav

