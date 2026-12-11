Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD41606A32F
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JSOMmP2f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ke890jFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7gqxf53kj3+RHI7pnx2YkeRAYzT2nEZDMkE3qMn/Xhg=; b=JSOMmP2f3ez4azsnNX0sR5+oLw
	Y3WX/U2ARcDsxAd64uZZSxW0piffgyyBUqFcHRd5YA34b3yVeKRSaNAAqpw34g1cg1WaF5Afctv9X
	eRL2tOxoD9GFCs707XYlOBP+acwZaF0oZB3dFflojLeq/DySO6QfdIzR1w/dVQoQV5eExOcW+khwW
	59864eke8gQ+KCGf1ALDysq/KXsEl4UosqnBIawM84rQwYQnFhBJnaanPcsjFvFQgSPCY2FUiuTAq
	cpCgXx6WCnSxxoshGRyf0PQnx5FAPNLR48sLBVU82+s9bcMYqnl/UiESmhZnSgGkiasaJNHRD4gqx
	jWILEmJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4eN-00000001VT9-1d1j;
	Fri, 11 Dec 2026 17:43:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4eL-00000001VSo-3sng
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 17:43:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF58D618E2
	for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 17:43:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577101F01563;
	Fri, 11 Dec 2026 17:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010996;
	bh=7gqxf53kj3+RHI7pnx2YkeRAYzT2nEZDMkE3qMn/Xhg=;
	h=Date:From:To:Cc:Subject;
	b=Ke890jFxGExxfdwybHgcfwdWrFdVm6kDGnoRpW+NsE762s2oO4Eus37V97hXncu0R
	 1e2JK/tpp0Kwr9S9xfXlyXAV9vPRPIDspGLqSFSnu/JLZJUkzfFAIrQNc3h7m5GDtH
	 +ELYZcD6mcMOUtxYHL62ut83HOCHKn8nO70VFiJE7eI/sTTJuP4NiOMa2A0X9gvHaO
	 bzUe5cx/5Dhp29sjfBZYqFryB70P2NnWCbtxGsVMan3rPUETTVhMiQ6l8J/ej7BeKd
	 yY8fS9pkIUSLehUB7HMwxJ0wdmTcdKYpmINPT7apBNTtN3aYOhCuQfq2Maqij6hewH
	 xo0BoihUcIRzQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BD6E0780043;
	Fri, 11 Dec 2026 12:43:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 12:43:15 -0500
X-ME-Sender: <xms:MzYcax4QUHI32WWdPzey8yzNYuNS_J6UloPWBTjbMyL3og4CJmBQhQ>
    <xme:MzYca5ukyFWDiT_x20vRoIhOChWGQqx2eMjJbHXta1SIkLKmsFeKW-06y_UsArrK8
    13Ow7RCky88yU8qs4yhSE4heG42fq29gdV2erF39AUQmZ9xQdwbUoWz>
X-ME-Proxy-Cause: dmFkZTEZ+jbboLpkXx81FYg75QTA1gSp2R16CeCdn3q8WhE6DWuZMV2aPGsOCuI96Pbm8G
    3hFdK83316iZaWpM8PLmOpoT7UnrnwT3taUsUB9CrEj1Yoq0BSYwbFL2wFYCv8on2ydJU8
    AA+qFyjF7dHe4+UqJcaKB4q78OheV8zx9BTFbLftXR31mAvuY+23mSurGLmHvr+anxdqKf
    KMIvjfqASdvBfOtkBeR0oGXF8ozmxdFyE8mFO2sR1cgKNSj/1FQx5F0rYKntI6bDvDQII5
    LJ7ky5oQ9CtrZGn5zXGueXeFKfR5rmINT+22AbU2jIC8cmFuPb7SdXT1YhOhGD8gps6ReI
    FQu0RGR+9Hbwo5Sp6aq3qq4lHQCi9e9+/FX59prXT7vXwbStschoKlN6QxKNiKboPnHDbN
    VFh/xtC4rCkx2XbF9PW/4PjHAUZSexS/z4V46J6d/u2gEAmrcEeFuRvwtyGMMPYfg8h73Z
    u8SzmQwHsSDaLtrUAYZadqtQ3anMWoluiDz1kpt1nerEHAkleYMzvhkCofphUYPL6yT2Lg
    hs1ATumjCPQiH1nHGWA3alcciY5hW6u9nA5xB01xtEPru1CEsdO+L9i3tOQmSTQlLryMrF
    g2lS82RBAUGTd/5C+NUsNhUapzRCQXWeDraTKCYDwaXWXm74gnKIECllbyCQ
X-ME-Proxy: <xmx:MzYca6LupUHu0iWqLmJgZghjJDv1oxO2RQD7mIckYOyK369SwvSA7w>
    <xmx:MzYca-imRMIUzH6I9KK7rrGIvfEQYceJBr0PuQBis_BmjGqAfw3w5Q>
    <xmx:MzYca_IRy7UXbq0qf0T7OVPi1eqBdjS-auOH4aUXQhGa_6ok-t4h6Q>
    <xmx:MzYca9gk48fqS10Iu9QMp7zOkbi5NAaybaZrba8M_WByO20yVcAmQg>
    <xmx:MzYca91ftyLWbWgE-IWMKnfhsM2flrNfg7RnMtt1k2mKPe_z0QukrtJN>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 7B08BF60088; Fri, 11 Dec 2026 12:43:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Aw1fE-HlVEPN
Date: Fri, 11 Dec 2026 12:42:55 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Eric Dumazet" <edumazet@kernel.org>,
 "Neal Cardwell" <ncardwell@google.com>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "David Hildenbrand" <david@kernel.org>, netdev@vger.kernel.org
Cc: "Kuniyuki Iwashima" <kuniyu@google.com>,
 "Simon Horman" <horms@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>,
 "Christoph Hellwig" <hch@lst.de>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211172730.32051-1-mason@kernel.org>
Subject: [PATCH net] tcp: fall back to a copy at the folio refcount limit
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-tcp corrupts data on disk when writing a page that has reached the
folio refcount limit.

TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
fails with -EFAULT, even though a copy would work. nvme-tcp then gives
up in the middle of a PDU, and the target takes the next PDUs for the
rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
connection.

skb_splice_from_iter() has no socket to allocate from or wait on, so the
fix used here is to switch to TCP's existing copy path. Zerocopy TLS
offload still gets the error, which it needs to limit its own page
references.

nvme-tcp mishandles other send errors the same way, and that needs a
separate fix.

Found by LLM code inspection, and confirmed with LLM generated
reproducers on an unmodified kernel. Fixed by LLM, and tested with
the reproducers and existing kernel selftests.

Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
David Hildenbrand wanted to fail here instead of copying [1], but that was
before nvme-tcp came up.  I posted fixes for nvme-tcp, and Christoph would
rather have this part in the networking core [2].

UDP, KCM and AF_UNIX still fail at the limit.  Their callers only report
the error, lose a datagram or stop using the socket, so I left them out
of this fix.  skb_segment() can also still fail on pages that were
already spliced.

[1] https://lore.kernel.org/all/8e4ac3be-8d0e-4846-9577-6c968ceab776@kernel.org/
[2] https://lore.kernel.org/all/20261211064715.GC26950@lst.de/

 net/ipv4/tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef9..f4a0afa862ba9c 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1375,6 +1375,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 					tcp_mark_push(tp, skb);
 					goto new_segment;
 				}
+				/* TLS offload needs the error to limit its own
+				 * page references.
+				 */
+				if (err == -EFAULT &&
+				    !(flags & MSG_SENDPAGE_DECRYPTED)) {
+					zc = 0;
+					continue;
+				}
 				goto do_error;
 			}
 			copy = err;

base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287

