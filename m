Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0F2606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cgypQe0s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNzOLOtE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HQqiQoXP1+m0htToAcouMgsf15FyCqWEtLJVXfSDRK4=; b=cgypQe0s1s7L5YGOoEgWC/JorB
	ZjRTa2owzBtu4O8rzbZhuY7bnDXmTWxzbLa4vWNv1MW92/WnuxkhxoELR6WNvBnuBFeOeyxV/RBn+
	IfkAbVVsnu0DGambfSsCsykf26gQdBP24d8rY0sdkN+Z/iBn4ZqGLMqxEzUhyO/3C3Ex47FzJdON9
	hFa1xuM783mDAczyfk199uIHPYjh22dfWJfzLxiUV/zcfBSGqzNC4TolWag+Y0sGQNnjkJG/4SgVx
	Av96JlAirPK/f27CUhrcY1qec1CYs4pbTK9KyFhtEKwwMb2tJTF/Ew0y7SOMFnVPbo8+sHvdMp9qA
	WF1T4e3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmiI-0000000C3Pr-04gY;
	Wed, 02 Dec 2026 15:57:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmiE-0000000C3PF-3VeA
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95F9342DAE;
	Wed,  2 Dec 2026 15:57:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227062;
	b=YTYSSILCt/p+mIXZSamq1ilUmf8f2Nk5jGfOQ6g/JsWYpAHaWt0mucC68t4tfbsDMYrm
	 Co4awQEDgFT6j41PmlbyHlb5bhep/30nGw+KPUlvZdTd+tAtqZi5S42QnwpyIhYfTFjva
	 iFQqs6q9fAg89QE1jnknkD7xsks405nv8BHlJfeaiklLOyYLagbPiRObq4bYGgHtv9Cwq
	 vSiMrgoVBDzJKRpeZjofN9tVIOTl7TkPChMvMB11mWxV8znBY7LB9M4mTvS1F67V2p6VN
	 D/WsgTbSx9dPhc4zzzlo1a5T7dAQP9UxAsIqirANqyilEtQv71BkxlYQMwpUJ//p49g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227062;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HQqiQoXP1+m0htToAcouMgsf15FyCqWEtLJVXfSDRK4=;
	b=Z7+uPKk8GJRFxOu4xo8lYo5gQTA3czRS39HpgKHHZsCsRAUKB3HCH3gXCHjiqVQUZ2r2
	 NRcklRJG86cokjWPQZUPtCzs+4DshE3qH+xgX4+W25/Nz/7VnpAYma12lyNZ8oDn+HWL6
	 Gxf3Ed6R0BL8+jnjJ5v++YJ09hKE39aStEJ/lIAkswYkS9pIthJMtBZcZ2kZUh6EaboHb
	 kD/6wGhntOx5/dIlSbT3SGgXfEGwoa0dy3qCyIws0G+bJQDoqGxgFJo6lH77vUMqCM58D
	 BiSdRerGeBatJrdQ/rNOc0DNnFSCBpkpfeK9sgq7g+pf9NcCFaakB0eDJf/ETeuVlpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED3241F0093B;
	Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227062;
	bh=HQqiQoXP1+m0htToAcouMgsf15FyCqWEtLJVXfSDRK4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mNzOLOtE1TTyeNoqFGPs+xInJb02g3Lh+PG2FsJeZ+twPbFlngA63aTyu5ZFu21M/
	 rCP59sxV+YbAtssLSNMpBQ2yy2dduEDPrCUmDQUWPXr7rHoCQvdwRE1qikNrgkrCB/
	 SdOQfHOsZZD9cqsC9j80hViEl2RujbtgDHVQ7zgIc1dKzOehhckvzHr1MMHxtWwWGe
	 GbRPblEAbz5oYEeQyISfgthC3PqPd4bkO+27DjDXxgv7AxuFlwmkbpEiyBZUW0097O
	 6ajIg1uRagp+TxSG5C0jaX2F6AcpNgYNj1LyEdC/4zywBclSe157VQ+xaXWGM2TrTF
	 nTVxclcnYNsCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B3E14F4D8;
	Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: [PATCH 6.12.y 0/3] nvme-tcp: consume TLS records without
 application data on a live queue
Date: Wed, 02 Dec 2026 10:57:28 -0500
Message-Id: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqCQBBFf0XucyPuIMvWr0QPujvVhFjsmCTiv
 7vVy4Vz4ZwVJlnFcKpWZJnV9DkWcIcK8d6NNyFNhcENe1eGBp2FbOr6QciTY0qBW27CMbUxoGi
 vLFf9/JJn+NpxveDy/+3dPyRO3x62bQePIIm8fAAAAA==
X-Change-ID: 20261202-live-stable-6-12-d8242089d4c8
To: stable@vger.kernel.org
Cc: hare@kernel.org, martin.nvme.dev@gmail.com, sagi@grimberg.me, 
 axboe@kernel.dk, kbusch@kernel.org, linux-nvme@lists.infradead.org, 
 hch@lst.de
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227050; l=1121;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=mTGlu9rSYrUXTY8TpF5+4VW2vMWMZ33iTsDY6Zr3wYQ=;
 b=iHKlYiP1FvbadSMTo5IsAG5OxQHezQYF71LpEvFlpu75n3sjcL50IHErnLMyIg5BGEvKz5duK
 sFlP9ReVl+WBMFosPIc+OWETGIoeQ3sibbidQxCpTu3nJ6ub9YK2f++
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: martin.nvme.dev@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport of the three patches that failed to apply to 6.12-stable
(FAILED mails of 2026-12-02). Patch 1 had a context conflict next to
nvme_tcp_cpu_queues. Patches 2 and 3 then apply cleanly.

On 6.12, patch 3 also adds the TLS_HANDSHAKE_KEYUPDATE define, which
came with 0471b1093e3a in 6.14.

Tested on v6.12.120 with records injected on a live TLS queue:
NewSessionTickets, close_notify and a warning alert no longer start
error recovery, and the data read back matches. A fatal alert and a
KeyUpdate still start error recovery, as upstream.

---
Martin Belanger (3):
      nvme-tcp: use an aligned buffer for the TLS record type
      nvme-tcp: move the TLS record read loop into a helper
      nvme-tcp: consume TLS records without application data

 drivers/nvme/host/tcp.c | 170 ++++++++++++++++++++++++++++++++++++++----------
 include/net/tls.h       |   2 +
 2 files changed, 138 insertions(+), 34 deletions(-)
---
base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
change-id: 20261202-live-stable-6-12-d8242089d4c8

Best regards,
--  
Martin Belanger <martin.nvme.dev@gmail.com>



