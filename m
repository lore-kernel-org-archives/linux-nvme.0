Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CD8606A32F
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WatErd82;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCccQkrg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t1ZYswjrmGy6rsjblLVTw8NWMzS/OD92OYOtPdcHd/Y=; b=WatErd82VFdoHB
	vVpH4yHodq2mSItmUOUkTomptD9U5NV3BfYFQi8dIRNLyoDWvQncgtKSsluWQ6xP8JwCPQoyR0hL0
	JHcKH4h4ZMswE2W0RghxyJa6LZWeSPd5jF9DZ10T9YXEHCuwlpiJiDJ2BIjHR0mng5GIW9EnB8u9k
	TKJefFWscFvCmBf63CdlPC9s8bf3At9gsMTAsEuDPj5w0Oz+S471UdRhorkqvzemKh07m2sv0KUBW
	J5tbxWKPPF1hO5QiBP72H9AmaTz8YRIK5y9s5an2xTMcSsNxQb78rYXVSFXPiyVSWu8qMgw+ciMho
	UWvOc9acMBdRSoWn/sRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepsv-00000004PCp-0I3n;
	Sat, 19 Dec 2026 08:33:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepsr-00000004PCW-05tV
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 08:33:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1EEC86023E;
	Sat, 19 Dec 2026 08:33:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00FD1F000D9;
	Sat, 19 Dec 2026 08:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669219;
	bh=t1ZYswjrmGy6rsjblLVTw8NWMzS/OD92OYOtPdcHd/Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PCccQkrgaid5C618QYvm2s/PBucmhko4w5pp9ALy1xMS4lXyYxWx9X4aXHGssS0vP
	 Qi6XgoOQUWasJ8O8t0i9DiRso1VAvJzBVi/TYrqVa4sGVJbc8V2cphS2kcH4SeDxpz
	 Yy8ErXEiQ/5X6wFhcqrBZwjjGP9SVTGu8qsHqV7GltkiGJ84HtSeQYUhTCrEZDIt4b
	 687iJgsugeETNNIWNl7BDlJYyda3ZD9ov7LcU46wJrrngFo4hoXAtgjeikCk7fqaoF
	 avjB/Vx9f2JWTlXdTfPeAZm6VxnETQq93tvpqvaBNB2moSdBDIi41S+K7OUchLaUgp
	 5R9v74Biw0Q5A==
Message-ID: <38a020ad-b9d2-48b6-8f6f-99433a3d9d5f@kernel.org>
Date: Sat, 19 Dec 2026 17:33:37 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: pci-epf: complete commands on the SQ's bound CQ
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218182801.61350-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261218182801.61350-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 03:28, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> The endpoint records which CQ an SQ is bound to but uses the SQ ID to
> select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
> ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
> allocating the IOD.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

(I think Christoph sent a review on v1, not this V2).

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

