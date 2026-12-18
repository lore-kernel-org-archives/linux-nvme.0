Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16641606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 08:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W7UnARIQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGFGvGoH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=; b=W7UnARIQwnwr90
	M1pKp3vjHoC8gX5FLC2B7P6u2/cOmhbw3b+9Z4LqXvlsJ0Cldlk3hbPVuAIHjFLlxYJIhi8F3F75K
	hyreEsRs20L3JUVW5+fLqv3YlS3qlGhiteNhCLGYot7wH1Sznc0jDaIlRA6xeurn6+a8Rxam2Itqg
	khb/Cw/Xfhc/9y6oGbrQ3njr+pwlgpCSLL3rquEMLk9aoMNQ+SRTDOF1qb5BzUoTT88+jfDgoLyut
	OC6XH1NjQdaJMIbRD4ocTAINWpbGRhpvwgke29D+hJxIIHuncwmMSol9e9AneCl5aSAuescGRdVdW
	4dBSzFK35cEsmX+Te1xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTkH-00000001hXp-07l3;
	Fri, 18 Dec 2026 08:55:21 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTja-00000001hMy-3Wkg
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 08:55:17 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce3c73bb1c3so163855a12.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 00:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584078; x=1798188878; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=;
        b=MGFGvGoH4QXohRwjh3z9GXc8xmyiq0Fj+KbagmiITr6fXDVDkhDXJiJRe/agGHKuzA
         CRiQdtND9qLRNOYJixPNhL1N+FjAQ7r9+ziIv6PsFN+rDTEvRc4gC6xvvvW37mLQeGyC
         5LA6V32SK5GrBpYVDJQUToVxJG26dup3FkiZOF63o1dKBfTny8yh2LnbcwE0FQ4urpGX
         pu2QSO9O3jUPadviZNKojtCsy2VEVcnQFJC/asWBVHGS7jrIGi+T2fgO2L55P/2qhzLj
         nVXEH/F2/qRf06tIG4PuARSbryTkmVm0Bob4PCk50wpNSe7SR/uCU1yE6xumSuG2rrrx
         P3ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584078; x=1798188878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWc+AwBZOpXr5Jero/mHCDnDCjd369q/hP61OAAuhLI=;
        b=TFkdV8cvo+L+tsxjBr79a6N1PS/BJC5EJufzBM71rrLtDNA1KxLok7iXJA90Mtkcq9
         p/5dYyvURbO5K0IYeadi0X+t1ueLe18IhU3dWyxS7HOk/jKPMbTmTwdoNlu92c2mvxaS
         VTghpzxo68qHpWoK+0sCglDBed1NQTnAdPDDmjHLEAczr5I7IsXogxmKwtt43UM/Wew1
         T4ChgHSo4nSBppd7+zO6XBOi/h7Z1C1xY79Ls0mLz0BktqZ+XdKbcysIWJO098LmW+8u
         3emquIp7ibGZjaqOaabIi21hyxuZywktZCTGw2o+EVzd1h6Ysex53pZu5wOykgnpY+t2
         Be+w==
X-Forwarded-Encrypted: i=1; AL+hErGn1GA3PGeVLWWwgA+aAeixBOWaDurGyNjFZhtLOyS2e3plxxRFKPUyhpEs2N+KkxOBgEXkRFjTSNzg@lists.infradead.org
X-Gm-Message-State: AB4q+uF9V67GP0xxZrqoTwuJivv2n8TY08DeI/43mVRQghuoxcVHgBlw
	DmMAVm1ZxB4e7+7wYI8bEPlBkBL4DfLP08DERmSCPxrGB+jow2QJRKGofXkS678A
X-Gm-Gg: AZFdTZflQ2ZXgk33swKFfD07mwbCfMDTAC1Ax+27u1tbGCCTpzig/6KTO0rVbeSMkoQ
	jLiZG6cY+XQwIgwHlN3t5RJg6tCeIPEyxCrg3eaYzHXAM9xIg5dyFZyC3riaEYdDdGDCxCL9Qrl
	gEBumgWDWY0yzcQcQQNL0UxghJN+pVgeQ2xC7AYJ0W9W0tfLa4cUIN7N+awdlJdupCPXKvqFNBn
	jF+RdDCI1mFjFKXiYoD4EZ9/tlyjKHMyH57+qop7xatDPKX6BWbAX8JHi7Xsh6DRnqDI0QYw4Mx
	HZ3fcyjgUqsU1OXkgm6mmuzrvtR8Pdq9OnZG4V2mpt1oFK1CKV/tMVuj7NyidZZgbv9RLTgl9R1
	u2B9amQa3PoQmX5kZeJVFhWebllamToTQsUkmjYlsd30iA+xkN4tPXWlyvQjsMdKBJzGnYF31RQ
	Hy2IHQkyVlA7WjMDzmvF9tO9v+xYPe2aVn/Q6JC0VmkzZ1GjKBvJGEwwBAboey0OznICNQMQ7D3
	9xNJMS2pov2Bx5xAll9ls68uSx/JW1kHG72iqfVlPNl8XyGcFAjv6biPZeSWrCcUdWz/Wo3EyOV
	agO7j3bzx2lu4CVS+j91249ffgCMXhq1inX6185KnXUS+NbkwiIU/qRFyC+gXfzy5aV62t/Oq9I
	846+ahK3BFC8Dvkw/A9ggFsvvmF7gHYuPs/Gx
X-Received: by 2002:a05:6a20:c52f:b0:425:4c44:ee98 with SMTP id adf61e73a8af0-429e79aa87fmr5778466637.1.1797584077745;
        Fri, 18 Dec 2026 00:54:37 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm8298985a12.23.2026.12.18.00.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:54:37 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-loop: set dma_alignment from the namespace backend
Date: Fri, 18 Dec 2026 16:54:17 +0800
Message-ID: <20261218085417.5084-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218075851.GA12127@lst.de>
References: <20261218075851.GA12127@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_005438_884104_B557CAB1 
X-CRM114-Status: GOOD (  19.14  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:58:51AM +0100, Christoph Hellwig wrote:
> Multiple issues here.  One is that we should not add infrastructure to
> the nvme host code that is not backed by the spec just for nvme-loop.
> So if the backend has a higher DMA alignmen requirement than the dword
> requirement in NVMe, we should just refused direct I/O in nvmet, either
> entirely, or on a per-I/O basis if that helps.

OK, v2 leaves the host alone. nvmet records the memory alignment the
backend needs and checks the data of each read and write against it.
A command that doesn't meet it skips direct I/O. Per I/O, so aligned
commands still use direct I/O.

For a file, that command uses buffered I/O, as nfsd does for writes it
can't align. A block device has no buffered path in nvmet, so there I
would copy the data through pages that nvmet allocates. Or would you
rather fail such commands?

> > +static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
> > +{
> > +	struct block_device *sb_bdev = ns->file->f_mapping->host->i_sb->s_bdev;
> [...]
> > +	if (sb_bdev)
> > +		return bdev_dma_alignment(sb_bdev);
> > +	return 0;
>
> Also duplicates of this code need to stop.  Please add a dumb
> generic STATX_DIOALIGN and wire it up to all the simple block based
> file systems instead of poking into file system internals here.

Will do. A helper reports the limits of sb->s_bdev: the DMA alignment
for memory and the logical block size for the file offset. With
__blockdev_direct_IO() both are the logical block size, as it checks
memory against that too. Of the simple file systems, ten do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2, ntfs3 and udf.

I'll send that to linux-fsdevel first. nvmet v2 goes on top of it and
only asks for STATX_DIOALIGN.

Chung-Wei

