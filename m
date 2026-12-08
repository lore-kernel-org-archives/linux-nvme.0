Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13410606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j1VEVCBH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5h89g0q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y+8/BOjRDfxIQpGy/0U+7loQwIDbJ4fehInxPyklDe0=; b=j1VEVCBHcSiPCdbgMYgSn2sXio
	saKmghRA58c9x7bDofRQOx1jYUOFO4V+TTBTmjS2B19+6w/j7qygu4yWR9OpjdYpVt/TU/cSNmpNa
	u37M0D03ATldoxii2ZMxTdZkSeEaX/BRrguS2LKLaLWyfHbnKQNWP+xSL4JJqFD/0RHmG3uHF89mZ
	hAJ/V3fc/cJBUqMgx+gDYSgKTg2N5asmegIc/L9H2sXntm9HERH/YMO/Y4J4FZx0MWSYi4A1Q44BN
	GzOW53NRgERaoI2TrqEmQXtJ1jvH9leh2JO9NyXQACXzNTKv+jE6eaeXhztxbe836gk5hJ4gepC0z
	Rs8mY3zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaryB-00000008h5a-2y3I;
	Tue, 08 Dec 2026 09:58:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaryA-00000008h5B-1cWG
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:58:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08F8843F1A;
	Tue,  8 Dec 2026 09:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0960F1F0092B;
	Tue,  8 Dec 2026 09:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723925;
	bh=Y+8/BOjRDfxIQpGy/0U+7loQwIDbJ4fehInxPyklDe0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E5h89g0qDXYwMfIGpL6NH4CxxFhmjt/kMgUM7UbU43mDqNx9Sgs9MZPFWW7t/86Nu
	 hvmxFwL79kpsPcr2wwAORUhPvwcCKFUmijl/iS9Pt23AWXuYFf7voXQmXivRp7sgnv
	 yoWVEcDBwsYE0dY47PWmPP0g9OmT9YjxKhsgq0FB1YRr/efQqN8Uo6JcVuJPWu8A5x
	 wgycM/MXQrw+TDOEukkHIOmdvJlKhcde8b/bVquUPPFCNQQOAJ95LXvjwgqZCz63dr
	 4vTmD0fNyhRlz6d7S8wxXZ+IHTQrU8ECLRPkMP6LokOcE6xgvFTzJTkYRtP3IGYXwd
	 C7Djv6Vmc4cZA==
Date: Tue, 8 Dec 2026 09:58:41 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group is
 negotiated
Message-ID: <20261208095841.GR12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-7-lee@kernel.org>
 <20261208093926.GE2592@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208093926.GE2592@lst.de>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> This looks good, but unless I'm mistaken I've recently seen something
> that looked very much like this submitted already?

I'll scan the list again for dups.  Thanks.

-- 
Lee Jones

