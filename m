Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2368D606A338
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 08:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjA+t202;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPZSWcBr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9L2KXpTpasxFXewEaqjqiKOyH6dFu86+TGoX9RKjmnA=; b=AjA+t202mgNWos
	7q4totZa2Fw44+CtVtxzWH3wMLaC5QX0BOiU8S5kSbGL+hMyAP/Za2EmkiYngT3LSQcW9CE6W5XFM
	LoDDItd8yYL/50hziAILnIwQSTQbTUoUBW1cq9zGwJv6HwnuuSipT4M3ZXa66oMgnivUV96B5CtpO
	n/4+hRtz6x0Zj5TPL/mzDLOuYnhkoy2U9O/Ocg2YIqXJbDRZ8lPHoE4Or29hVNrqY3xgQfkxzJwpE
	FlK3ZDQCFx5H5iA+K2dENaZELpDGZtwIFuSDl/eaAsz45/KPC4cyiu4zTMOhIStJmCceuCti8B1+r
	xISC1u4/p49EkPtYdBUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepyP-00000004PmU-2vE3;
	Sat, 19 Dec 2026 08:39:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepyO-00000004PmN-3wLI
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 08:39:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6152843A2E;
	Sat, 19 Dec 2026 08:39:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E42D1F000D9;
	Sat, 19 Dec 2026 08:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669564;
	bh=9L2KXpTpasxFXewEaqjqiKOyH6dFu86+TGoX9RKjmnA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mPZSWcBrFh4+CeCBtKomAVgD9ShBA3xl3Mu9RDI6vjH9Hk/spf3y0CGymIhKeCeWk
	 yayJCTKXWZ4oN/urFyaHNwztyZh7Z9z8MuGxlfnWQ6bfOSY5g5AV0r5VwX/AL0KBEq
	 gscICoB0G5tYEx/5Ot5P72tIjhDN0AQwYJQZFcXqw/lcr3z7B53EgUKsLw+8UaJEqV
	 wcsL7+Qch0vuRdJAdRyDlx5VotFBWgyCs1kWf9gvWccN0N4Iodn8PsSYEa2PLOk8/2
	 bImv5X7VK0WQOU0HlUG03EjZd0pzqQ5b1Zmfe03cYgQs68edhOzKlqjyuPr5XKGfY+
	 ZbvhloDGfl6CQ==
Message-ID: <7cdeaad0-df2e-4f92-82d0-4e048dd6dd82@kernel.org>
Date: Sat, 19 Dec 2026 17:39:21 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: pci-epf: bound the SGL segment walk
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218182803.61372-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261218182803.61372-1-bugs@stellman-greene.com>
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
> A PCI host can send an SGL segment containing only a descriptor that
> points back to the segment itself. The parser keeps fetching the same
> segment with no limit. Limit the number of segments the parser can
> process per command to one per byte of the controller's MDTS. Commands
> with longer chains now fail with status 0x400e.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Allowing up to one segment per sector would probably be enough, but since that
is only a limit for gracefully handling broken requests, I think this is fine.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

