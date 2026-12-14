Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A15606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 14:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=13JjTT+S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxXYFG2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c0B6FNrKR8CBMKf/gw9kmD9tO0R+o7rcJNrm7rUqhgM=; b=13JjTT+S0YwN4jjRxVvgGrzBFs
	CtoBlrU/jRIfJtZTx/HINQBmMeBnN5qn4m73VVg8jpY2DdA9VfFSGaxk9E4mFcD2w2TwBNwIB5DZM
	tvNQJ4vZ2OO1UYcqW+KKFxBhg7db3y7UjEfAuEB2lyyaPIiaD9AiGjQtcQx1GZFFO46x8MdMp7qga
	sa3xJEFkjJfKMt/REtAWxCUCZZH7Tr0C7d6Nu2/mBXgFjSklKCDRW1fWCYD0RpH3F0UEq/Ox7s/Gr
	Zj/oBoxif63QKEVPpmK/vO/USotnkyUmggFbt7q1wIQXJBl6prebNUC5bhYNtdtQMlcPCdKjDnr6X
	ei7Rde5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75Q-00000007pXV-117Q;
	Mon, 14 Dec 2026 14:31:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75K-00000007pX6-433g
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 14:31:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 59DBC6219F;
	Mon, 14 Dec 2026 14:31:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49BC1F01563;
	Mon, 14 Dec 2026 14:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258686;
	bh=c0B6FNrKR8CBMKf/gw9kmD9tO0R+o7rcJNrm7rUqhgM=;
	h=Date:From:To:Cc:Subject;
	b=gxXYFG2SoVjsOXbJ4boFM9ab18zGRRvU1V9d2eW5zJQI3HyEHr9sUWzFXnD/UQd7S
	 BGuzVTrJpsAagBLaphftHO56aapfZrJpe0XhkGhu0HSqTiOdd/npUBlvDVeUc/t9WY
	 CHYreusoZsN/sfgyeU4Nod6wk+LvAwwDY3QYvzhLOEtVnCXPo+95chNzbwiI0vRKT9
	 2VV+ovcGskqMD0kF9hl3JFDBC1ucMqjmykFg6dmcd+muvQoPpkaIhGCbyoaB2ykY1K
	 rp00auOVKUnxCbKpUF/VpIw7dtLRDXsnDqW2JpwQ+BNZFZYG/nQC6xyPYivgzj7gw6
	 tl2jsTSAflh2A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 6F1BB780043;
	Mon, 14 Dec 2026 09:31:25 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:25 -0500
X-ME-Sender: <xms:vf0fa8W4fhsGr1rr0cvBfn2bf-haA5zkgQhNOw6vJPFsSXk2mnMyPQ>
    <xme:vf0fa7Z9IJbkrdprEgMLuMJwtpCgbTrZc6C-VXt8sr_AqKOLGBt6q1ykg5NJbYwHG
    e89eaKr85MWhWRb8eehiEIlKC2CT_v27BFOk9UVijnzd5RKgUqi0yYr>
X-ME-Proxy-Cause: dmFkZTGPgfzJoADkpql6sDer4OQhybkfLvUPM5mZDCtjJL0/6XSdFc7LVzCxGpors0pF6X
    fqFSg9JaZ9gohORWUQG7UjdoX8wVABVcJvIuDa1PHmUI79rN3cDED+eqhlexfaeJCyKaIF
    iS+pX7kpfRybTCU6DmBGhczWGX/LsmnBxwwOgYavyiHrM0k6ozOLqsw4jgiC+fSiHnBL+D
    3BICNtgZcE8WHF+x1A7y52CQfZefPjrMPUti+cq72lFYB8zlR4cYLQuY04gnCfDnaGoiI6
    D0uxenHxzpZz3Ttufv1XNnmr9Sn4bSmUbBDan4980SbZtD/hlk8eonlLYE7AV0CBshmwry
    PsMfoSexxs25YceznSpgzdIKJc5ID+RaaHF829CTdTL3Tys/qUEEdjM6+H4QDjj8P7fg8K
    bbZrjHXg1TwyQCjU3PssHpGeZHQKLg2c1MrLHw/q/1S3DGWtgZlfz7pJM6oDeQC3Wl4TP2
    XZmlzNqSbwRyxYF1/mrLk9Qxp/Ob6Hz6r4kKaRsTr0JrIUoMqjOx5KMg1mOWZPencAS+KY
    F/6i6GhFTBiIOUzia5LSa+BKPOw7nx3Y37DAQ8k1IdCO28bleB6pPeo8h2tFP/qLX4FsfF
    rUp1EiBmSuGCIuXBrcayzWpzDAj97R61Bf/Fy172zTw/nR5EFnwXazqdo67Q
X-ME-Proxy: <xmx:vf0fa4lK6s8oUaAsbmykIZdrwZcgj8O2Y1t-hyedje43xRXLGce9Qw>
    <xmx:vf0fa4SIppsFOtIOr7VXuI0z7kD30U0pCDe24ACMCjGwzEWRB_q8QA>
    <xmx:vf0fa3W0Rf_X8yyoYRQuqwveLl9BKt5chckvYKQsApZAYlcNCpInsA>
    <xmx:vf0fa8LadppYXCOMTNTEd5usHR58yIpYHEYtjgpK6mJNscsZ6DT7Sg>
    <xmx:vf0fa32po-fLMubRwfT-Ljm1eKa45xFgjxf3VWCu_eavgYaePehrXjPj>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 3EC74F6008B; Mon, 14 Dec 2026 09:31:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ApGF2MyXXhkF
Date: Mon, 14 Dec 2026 09:31:05 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 0/3] nvme-tcp: fix data corruption after a failed send
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v2 of the AI generated fixes for data corruption in nvme-tcp.  If
a send fails in the middle of a PDU, we move on to the next request, and
the controller takes it for the rest of that PDU.

Patch 1 is for a regression in v7.4-rc6.  Since commit 7cdb6670b716
("net: skbuff: limit folio refcount when splicing pages into skbs"), an
unprivileged user can make the send fail.  Patch 1 alone is enough to
stop that.  I've also sent a TCP fix for the same regression [1], and we
can drop patch 1 if netdev takes it.

Patches 2 and 3 fix older bugs.  A send can also fail on a live
connection for other reasons, like kTLS running out of memory.

Patch 3 looks a lot like Josef's "nvme-tcp: start error recovery when a
send fails" [2], but it doesn't replace it.  It leaves closed
connections alone, and blktests md/001 passes.

Two existing hangs aren't fixed here:

- nvmet can hang if a connection ends between a write's data and its
  digest [3].  Patch 3 adds a way to get there, because we now drop the
  connection when the digest can't be sent.

- It looks like a reconnect can hang in blk_mq_update_nr_hw_queues() if
  a queue stops working while a rescan removes several namespaces.  A
  truncated PDU can still trigger that.

The bots tested these with reproducers, injected send failures, and the
blktests nvme group over tcp.

Changes since v1:
- Add Reviewed-by tags from Christoph (patches 1 and 2) and Hannes
  (patch 2).
- Patch 2: say in the commit message that the data is still spliced.
- Patch 3: use WRITE_ONCE() for wr_enabled (Sashiko, Christoph), merge
  two if statements, and reword the comment in nvme_tcp_queue_rq().

v1: https://lore.kernel.org/all/20261210192717.31744-1-mason@kernel.org/

[1] https://lore.kernel.org/all/20261211172730.32051-1-mason@kernel.org/
[2] https://lore.kernel.org/all/20261029155252.2332266-9-kbusch@meta.com/
[3] https://lore.kernel.org/all/20260912053921.49151-1-kumar.shivam43666@gmail.com/

Chris Mason (3):
  nvme-tcp: copy data if splicing it fails
  nvme-tcp: don't splice the header of a PDU with data
  nvme-tcp: stop sending after a truncated PDU

 drivers/nvme/host/tcp.c | 47 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 4 deletions(-)


base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287

