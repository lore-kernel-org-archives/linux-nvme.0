Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EED606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 19:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNpcq803;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzlC3qnV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XlI/Vpex+TWa4ReEb4INPMXlN5hAXTx9YqqRZSnNjCI=; b=mNpcq803LS+W2L
	AS2QA+qOXuEf5h21fjtmrQb7WpxDxR6L1bM9rODMIpXGZQSc46PULXC9iyfc7/GbJL9Bra3TGxGlt
	uadFriied/psrW1+fZW0NOKsNmtz1RodHPgKc9tdyu42GWEX7xGXt3NHeQOiKtN/VAsKxAJufhgXP
	P0lerJU28gO8pxSB8n2yPXB+9ucaxB5gu9tOPgF6WX0B0ADUVazIiaXQ0q2p2yvt7av609xv5ou8v
	7mAbiv24V4QWqMW8RywJ+kBiv0XAaPqWiRMLG7ciCLDFWS3KImT5tQzMl2SmQMcn5VVAFPHxIMUnF
	3NyLEj0b8+Uc5NpIcsZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHUP-00000000JF5-1aM0;
	Thu, 17 Dec 2026 19:50:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHUN-00000000JEF-3hdq
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 19:50:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0EC1262C58;
	Thu, 17 Dec 2026 19:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B835E1F000DB;
	Thu, 17 Dec 2026 19:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537006;
	bh=XlI/Vpex+TWa4ReEb4INPMXlN5hAXTx9YqqRZSnNjCI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MzlC3qnVSlkc9WoVjkBYL1G0ARHuv6ybzgwzKnk/ckP/nZQYoruuqPn46JSHZguf1
	 CjOkZiV+C2ofebpahWepcxj/4CjbnsiP8wsF6JNWcal6o/nYj9/0Ov8ELYJs6dhSVg
	 fAPzp6R7uw+WDSeMmx86Al7jdCVxGkFP88ap/mwDvUw+/b0c8Pmn5i4WZJ6hD3y1en
	 SfNfK7ilywCR6bTeWfDTNRHDE5gnoNbLwsa71nRSpeL4TONTZ7S7lfGSvjM5zpmNcA
	 TILUxWqu8n6e+Yd+yygigSYAhMtAXsVJe1uEWg0lofJtHmyEfT8DakdYhxwFCgKkEP
	 tG6TBsXEQZNvA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACD91380823D;
	Thu, 17 Dec 2026 19:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179753700524.671388.12384098891138525204.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 19:50:05 +0000
References: <20261211172730.32051-1-mason@kernel.org>
In-Reply-To: <20261211172730.32051-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, davem@davemloft.net, david@kernel.org,
 netdev@vger.kernel.org, kuniyu@google.com, horms@kernel.org,
 pfalcato@suse.de, hch@lst.de, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 12:42:55 -0500 you wrote:
> nvme-tcp corrupts data on disk when writing a page that has reached the
> folio refcount limit.
> 
> TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
> fails with -EFAULT, even though a copy would work. nvme-tcp then gives
> up in the middle of a PDU, and the target takes the next PDUs for the
> rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
> connection.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fall back to a copy at the folio refcount limit
    https://git.kernel.org/netdev/net/c/165445225ae2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



