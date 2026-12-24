Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BA2606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 17:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lY4Izc4c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SktmaN4X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=; b=lY4Izc4cHeREvl
	+7K8ESMtVVRAxAfDL++EaNcfNFBLH76Y+qyTa44SpTGmbg6ssHHr7r7IdoX8+kOTwYHWOrP7KrcBL
	QTUoDNaqlXDjaNvqoCXnirhuK8k2jf0ryWMs7LWhuR9t8osyHMzWFyx+VfxId3gbOfbc7UnToaz3f
	lMxBf7//VUAg1CfgqAfSZyRGzhMnk4Jn97XfEaN7IprXd8W+1lQQGcCcyU7y+y1yZ3c4Oj3qrFjCU
	UBJSzZfufg9RjdHvwbUX4fhovgl4BVZJd0UCSDRAOGDxOa19r4CiAguFi7KBarSWtcXLF+UEJp6Lt
	rYCpFf63+Cao1hBHzx0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmBp-0000000FWmD-1fwi;
	Thu, 24 Dec 2026 17:01:17 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmBl-0000000FWlp-1ePG
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 17:01:14 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0d66a36d5so2870785ad.0
        for <linux-nvme@lists.infradead.org>; Thu, 24 Dec 2026 09:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131672; x=1798736472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=;
        b=SktmaN4XZr3IvE9ybrc4VG9K/X0QLlpDusPmdbOfrSknzzvpJpUHoH9009TLQAq95X
         JGf0BxFGRB0fwdU9q9cNJWPja0rX6NmM7HC4DdU0jPZpfnnL9d9ASv9cUZGHI/Rmx+P8
         EUuTCldKuFy5tfWo7Ndr7jA2PIskXH0EPYuKjGWS7axqGlATcAevxI7gof2TiSCrubVk
         AOAEg3xonNA6T1DkN25vldIsn0X1VrXwyiEia53IL6I0fEZaiZBkIMmDZiW2hFg2FrqC
         eMluKp5nrj7Wg9uVdO9P+/5LeS6Z4mVkrG+5JYPXzgEP+cS3W8eXmvlLT/WTWfu3tBMi
         Z7oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131672; x=1798736472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=;
        b=BFrM3455Kbt+ff6mwcYVpaUMkOz872UZ5wNHvbzWrdT2hvS9JlNwEHrTRUSRq+fESY
         B2rSHh1mhhAEEWG+0WoCHEvGykttVh15LN1fbCkt80eAODRF5+NzyJeQ94LM/uM1gg4F
         ETxspsUShd7bYhWSc4DS26YWNuof1EYg46gk9ol2+NiR9uAk3g5ZUHZy993CsepOrF8l
         Hyt5R4tMRiAkQfm2ITo7bJ88q8pV79NwMCWbQZc5IXy/y6y30kCxmvxhVgLGpAPBpuKC
         vXQimzAXGGlypSewZI1hbWZd+mSrhdBD4mkT9lmXY9iazcobjNQpBAAbacww9sI2MrQO
         XZmA==
X-Forwarded-Encrypted: i=1; AL+hErF/p/08G1VZPDGUSw3puOpPMdDeyUirqHJIzS1sV1m162vQEpC7cuBtRCphRVEoDoEU4/2CAoWPUatV@lists.infradead.org
X-Gm-Message-State: AB4q+uFfg+jo+TO8fT0h3IjaIRFjTMWurhOaczqOx0udjH0Yrr4Rzf0G
	M7UHXCQRJub1S2pfK/kgnIHHq1RvAlaF2E/J0DfMXtqwv9dTiKH+oC6324P9Wg==
X-Gm-Gg: AZFdTZeTvA36oOCTPcG5NyZIfiFySm8e55WaEyB6P7P4w3e2pmGAwYZGs9FoCxHiGAz
	xLqaDKL6ApxD2ukZkO8AepKxdYhFlJ574prQAHAxOB3b31q+r7zuMMII9r+gF8RhzzskLyBUfxz
	wP7PuwYbU+4EOuJJYGgN1CWNvpAb4C9bqOePc4RPcJdleRF37qP3oolNLDC1e2ed4q4CURkcStY
	w8S2ertutg31XJBIHoFDzCF35LsB+5Yd/8JbgGD5l1KUisv9QMqHjeRDQS6iSKkj/PvbrYkdYJj
	uSOJkj40BzM6asZ/prBmnJmbww6j0J6h9uJ0Iei1kStGfwRAAApOTyC6OFrN7iCw0eL7yfCz/6K
	oc+eMewrJJAEHdidnpEOC0vEVsq+iOhPbxgKLm9Wk0rsRMmCtfmv+K9RdR3jKiCXt+xLHSoaAHl
	ygtxZXvYBBRqguOI9QCk30J/zPyk0qo1R71rGyfXp5t82q3ljZXZK01cCNOsknuXg6rYL7Z/vNZ
	OQFl4YDbq/2wjrAjfjCQ0PIt19X+i1ZCJyqOIPL7bg1KLP71MT0MwnaEpiOzzYML5XnCttI5eq2
	JrAWmBSV/W8l25qqsXYZfnEkBGrQ+PXFJkFDld0mzVn+LFbjkVsO0ckl5GaPMl5BxLD98oVe1XJ
	cBUOmEqvibJHNTCwpB0lPmOtMpkYACwUsd+TsrbR4ZDFcOpIx4J1KU+5diSaLO2v5HlT54A==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr11402420a91.6.1798131672238;
        Thu, 24 Dec 2026 09:01:12 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (180-177-200-47.dynamic.kbronet.com.tw. [180.177.200.47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm26656238a91.10.2026.12.24.09.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:01:10 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Fri, 25 Dec 2026 01:00:49 +0800
Message-ID: <20261224170049.7051-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay0F3_4SkUN-YL-5@shinmob>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com> <ay0F3_4SkUN-YL-5@shinmob>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_090113_467596_31F9C1FE 
X-CRM114-Status: GOOD (  14.50  )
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

On Thu, Dec 24, 2026 at 08:54:40PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. Overall, it looks good to me. I ran the test case
> on v7.4 kernel with and without the kernel fix. And I confirmed that the
> result was as expected: it failed without the fix, passed with the fix.

Thanks for running it on both.

> One nit comment is short options. For readability and robustness, I suggest
> to use long options instead of short options, such as,
>
>   mkdir -p   ->   mkdir --parent
>   mount -t   ->   mount --types
>
> This guide may make some lines too long, so no need to be strict too much.
> Please see if it makes sense for the options in the test case.

It does. v2 [1] uses long options for mkdir, mount, truncate and stat.

v2 also skips the test without CONFIG_TMPFS, stops when a mount or
truncate fails, and unmounts when it is interrupted. What it checks is
the same.

[1] https://lore.kernel.org/r/20261225-blktests-nvme-085-v2-1-zwwe1f@gmail.com

Chung-Wei

