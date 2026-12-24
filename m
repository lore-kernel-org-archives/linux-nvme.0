Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0DD606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 17:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KaPo+Loi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIUA+Gly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/DUyw9XtdzOby+eKViv9EEETpwbks0Z7yP2IuPAdQVE=; b=KaPo+LoiJr1hLVUGM8BXkPYKUV
	7orZBLaXmbDjqVN1gxi0kd6N6L2w0LRLiAIms+cSjXoT5SNfOgu4oQ/23INzBdEBDd7+yLxZx5WMF
	1kHnZXfmLh4hIqRuC+FcZlal9PXHdf9RD38grI4ySLUnOgv8lmHPzycv6h3E+VQrUG1J8j+3n/AfA
	yl9PGb9NkuIzjcNY9pRvUylXReCvAQQjRnmnt5K2tEk/J63/BkesGgg4sGYcyOB/9XauTUX+xWew7
	0qXb9Xzy3ZDWI4ry7mHRppmqTa7sp44crn0wPvWMXL9j5s2vXSGVgxfu0/zAsogYNcl53yihB7rDi
	79qBUwVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmDc-0000000FWx0-3fEq;
	Thu, 24 Dec 2026 17:03:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmDb-0000000FWws-0vil
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 17:03:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7719F4084A;
	Thu, 24 Dec 2026 17:03:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3377F1F000D9;
	Thu, 24 Dec 2026 17:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131786;
	bh=/DUyw9XtdzOby+eKViv9EEETpwbks0Z7yP2IuPAdQVE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RIUA+Glyd4ey7WglVsZo2lk9WspXvs97PmJdjw9pV6hM1zodJdXV+5ltuZgjNagiV
	 B0LMKOsMenvzS+TutEww40frbwNOdzv7M8/PKi/Q3I5qwYiZD3qQOK1ixD8Aggmrf0
	 mgv8TqUuxTothTLaeRpup2dOLNlawl2J1uRhQCPNOdG9qehUDQ7g+ax8wcvZsak141
	 BJEWVId2vhD49yoKhBfn3M8Y+k5vHd/DeqU0UNzDIDUeZYjY+6JTiwSodqOwEVevpf
	 tg+0k8T4HSycXGxcjxuYt/+WY/9MHVxLo5pnItWUfHK0zE1n3KJcEiFIJh26SIE5tO
	 A1K1YZ0RQcZsw==
Date: Thu, 24 Dec 2026 10:03:04 -0700
From: Keith Busch <kbusch@kernel.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Keith Busch <kbusch@meta.com>, linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme: test passthrough metadata with mixed memory data
 vectors
Message-ID: <ay1QSP_1bkpK3gWt@kbusch-mbp>
References: <20261215171524.2631442-1-kbusch@meta.com>
 <ayo3OnRMVCiSXcvJ@shinmob>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayo3OnRMVCiSXcvJ@shinmob>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 06:00:38PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. I ran the new test case on v7.4 kernel, and confirmed the
> null-ptr-deref was recreated. I also applied the kernel fix patch above, and
> confirmed the null-ptr-deref goes away. Good.
> 
> I made two comments in line below. Other than that, the patch looks good to me.

Thanks! Your updates look good to me.

On the kernel side, I'm going to send out a series just to address fixes
for stable separate from the rest of the feature in that set. I'm not
sure where we're going with it though; I think my proposal handles the
situation, but Christoph suggested we may want to prevent the user from
submitting such a request in the first place.

In the meantime, running this test on a capable device will reliably
crash your host, so it's a good one to run only on test machines where
that's okay.

