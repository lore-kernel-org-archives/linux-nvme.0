Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6227B606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=et2H4cmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dNVUV/A49Io3rJbv1pxsxCW+OrYWpx4aOvd30GMM9ts=; b=et2H4cmcAsgJbEtivJi3nLuJXs
	xjLdu6ZpuXdI4QdBE2jt1QRYRpxG1ebYSDl/hzRqH/SiKU35aXQPlFcQ5JiMTfpY38bPFfS/EAVVL
	LJcwMfLcWUH9RvjncjQJxwS3n0rRFo3NLjs+x41IsX5gf+Yp019uNZax8vhtF46UaD21O6+WCFKTs
	UREV/lFCUAX5v9VqGbhYDeebjEcMZM8NVA0UseOJadJk5rczhntbSr8voeyujYz4tN6rba/u7TTis
	ihQL8pbQYH+knhGm5ZV1P8okXpzJuS1W96jR90W2vAydAX+9mDVRdqkk7LodvXG7njxRleRND5Nhz
	Rr4LpoHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi2m-0000000Cfn4-0FMX;
	Wed, 16 Dec 2026 05:59:16 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi2k-0000000CfmP-1Q5Q
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:59:15 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 034BD68D0D; Wed, 16 Dec 2026 06:59:10 +0100 (CET)
Date: Wed, 16 Dec 2026 06:59:09 +0100
From: Christoph Hellwig <hch@lst.de>
To: bbusacker@micron.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	linux-nvme@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261216055909.GB19945@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215914_525683_33A7FDBD 
X-CRM114-Status: GOOD (  14.20  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker via B4 Relay wrote:
> From: Brandon Busacker <bbusacker@micron.com>
> 
> Commit 1161be71d1ec ("nvme: reject passthrough of driver-managed Set
> Features") rejects admin passthrough of Set Features for Host Behavior
> Support (FID 16h) unconditionally, before the CAP_SYS_ADMIN check, so
> even root now gets -EACCES.
> 
> That breaks existing userspace.

And that is intentional.  The Host Behavior Suppored bit is the guard in
the spec to not allow passthrough users to enable features that the
kernel driver does not support.  Allowing passthrough breaks the whole
promise of that handshake.

I have to admit I have no idea why the Telemetry supported used a Host
Behavior Supported bit, so please do some research why that was added in
the spec, and then add the required bits to the kernel and enable it
from the kernel.


