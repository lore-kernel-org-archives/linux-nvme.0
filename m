Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B33606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 16:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZVYLrTF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb7EbAK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O7R3LrEc7wHg/4Jc3o6o0GlxQL0TER695dVaKnv5usI=; b=pZVYLrTF7H/2/SfK8lzWDYvUkL
	ccWAMNJFIG8eqH89sPQ1UCCcdAHdT3cJlz1tt3SJoB8Ox4ZaCvtJifrtibPMedCUA+mfVwpOQvWYm
	1Zw2dQfMh0vaYeS6ZloArdiSODPioujZePiV/ON05UcUnkkB+3Hj9Rg2xAYBQVwjui16rnzH3Mpff
	ZKvSAYUhx9DQU6xRxQi7Knnk1Kht7y3ZCCRS+3+aio+J+p715L8UQj6T1s6rmdPifbQY4giG31kic
	1QY1TXxHNs26o47tLU+gkFL34dJQgGhECDHsSyseC6ljEwhbnIdRBc+2Dc8xxdciUwmdC82vYQAP0
	plDegvzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabVn-00000006SmO-222Q;
	Mon, 07 Dec 2026 16:24:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabVl-00000006Sm5-1wQ8
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 16:24:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 22AB641984;
	Mon,  7 Dec 2026 16:24:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D100C1F00A14;
	Mon,  7 Dec 2026 16:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660661;
	bh=O7R3LrEc7wHg/4Jc3o6o0GlxQL0TER695dVaKnv5usI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hb7EbAK+FzdVpHYU8PfsgQl9vvj8xGJ6rfUdx9vJNJg5MARPaT2yxWI84Cn7Lhqaw
	 ShU/mKgIHWZn93wYKxnC8YRLKlrlBAmGnmO1PurdowPGnMidRIFWIlcMF/b4+aqktI
	 I38Eaz9hoscJB+3UX6EgzQoRX4tAa1CEXtiJbFa7B6PBoPnwp4QRlfTn3NZvtFZsPQ
	 ZI7ypXPbUpQQxC1j8dLl+a37UTCseGddjIOnLL0u/5/qftD0hv+JW/WbDtslhFXSxy
	 zDQYXQO2jVf0S1Sx4jugNEKee/vaq8dBghK7iHbUBL1YqlJ37oMkfyAJjKhUXjeff7
	 eRW+Qrp3xqh7w==
Date: Mon, 7 Dec 2026 09:24:19 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org,
	erwanaliasr1@gmail.com
Subject: Re: [PATCH] nvme-multipath: flush every path that completed writes
Message-ID: <axbdsy2eQiTou_RQ@kbusch-mbp>
References: <20261130211438.556153-1-kbusch@meta.com>
 <20261201080535.GA26695@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201080535.GA26695@lst.de>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:05:35AM +0100, Christoph Hellwig wrote:
> On Mon, Nov 30, 2026 at 01:14:38PM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > The nvme specification says a flush commits data only for commands
> > completed by the controller, but the multipath head sends the flush down
> > a single path. Writes completed through another controller path are not
> > made durable.
> > 
> > Track which paths completed writes, and send a flush to each of them
> > along with the original.
> 
> I think the spec is wrong here, and we need to escalate this to the
> technical working group.

The result of the spec committee discussion is that we can at best
change the wording to "should" with respect to the Flush command's scope
to cover all uncommitted namespace data. I think this probably matches
real implementations already, so happy to drop this patch.

I threw out a follow on proposal to have a controller actually report
its Flush scope so we can get better than a "should" guarantee, but
that's a bit of a longer term project. In the meantime, I think we can
just carry on as we've been doing.

With respect to reacting to the VWC WCE feature, I think this still gets
a bit tricky. Since the feature is still controller scoped, a shared
namespace can have volatile data in paths the host doesn't know about,
so I think we may need to keep the BLK_FEAT_WRITE_CACHE for shared
namespaces regardloess of the WCE value so we don't short-cut the
REQ_PREFLUSH completion.

