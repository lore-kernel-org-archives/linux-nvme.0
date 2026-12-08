Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF315606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 10:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yaiyMuAm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ycbSh9LwUvVztPJPMFDKcjIIug/dSLZRuXIiz74dlv8=; b=yaiyMuAmNhh5fqq5hh1TZhgd3T
	6STL8LJalt5a5lGbl1kV9JUqQQctFdIkCZxIazapPlTQhU2dlSRym/+NkFu62UK/2SrVN2YvzLNZO
	7RhubkzB8rgWrU/+wbrdcGJAaTyu6KDv7zjqfqzHPgvhQrwxr41NKwmGMaQgPGSb5LvUpbGJGx3vG
	IqsoUP98Jn6W+5x+u1TVqN/Tt/LjEpdnCvuyseCQUX4cA2zW+2VaJpH6RHVaUaC11xozUgcilbxSv
	5FggsvgEiwscGCEvxAB7gfYoeEy4NMFGRZjGWDipnjY/iQBaZg3TsV/qg2NERFBidWGBPz38T165V
	Epb+7qJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasNp-00000008kps-0o5q;
	Tue, 08 Dec 2026 10:25:17 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasNl-00000008kp7-0iI7
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 10:25:15 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5251768D09; Tue,  8 Dec 2026 11:25:07 +0100 (CET)
Date: Tue, 8 Dec 2026 11:25:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Message-ID: <20261208102506.GA3525@lst.de>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com> <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de> <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022513_359702_D31FF5F5 
X-CRM114-Status: GOOD (  17.28  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:09:42PM +0900, Kenta Akagi wrote:
> 2026年12月8日(火) 18:16 Christoph Hellwig <hch@lst.de>:
> ...
> > Can we please calculate the NVMET_TCP_MAX_MDTS based off
> > NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> > the same value based on your commit message?
> >
> 
> Got it, so you mean something like this:
> +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> +{
> + int page_shift = NVME_CAP_MPSMIN(ctrl->cap) + 12;
> + return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
> +}
> 
> Or would something like this be preferable?
> +#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
> 12)  /* 4 MiB with CAP.MPSMIN == 0 */

Yes.

> I'll also add a comment.

Thanks!


