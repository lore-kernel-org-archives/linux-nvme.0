Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC21606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 11:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D5GQzkVZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQqxum9q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Cc:To:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6i/1w/2kSp6a+mEyPaeWythqzou/+TqHqAKFB2+GJ3o=; b=D5GQzkVZ3x4B8hr+ZMi6xOdElT
	Y9aDM+Oacx5StvmmMBoYl1heHC8MJV6bi4N6mIzp2bZnKCA5f6DAgKXPmX8EGdUYXirIb8qwEHbQx
	XswwgxOs17qRcGnl8fRyCVdbS04A82d95vJmdBFecmq8dUb8UqVMPPqi11MrgjbJyZgzyeraWMxpg
	ywr+X1LdcMiuXPg8OtSawbVxJJRHoTVRhqlbPKUEM4B960JGB7LvuGvjE5Zj7v6P09By8O3gnsbR3
	qKEdEV1o00+DS3BlrjIaMcpBfVlMbig+W9QyWKU3EqYA4lkAndN7Q9g+Y8C2cyuy4UZ29flbXuIBf
	ksi7XAhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9T-0000000HN6x-36UV;
	Sat, 26 Dec 2026 11:41:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9O-0000000HN6e-26rg
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 11:41:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2AD840C1E;
	Sat, 26 Dec 2026 11:41:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285285;
	b=ofMROUzKo26yvB04kyXE5sP3a/h5cu6TvWpBwzOszdiev5tWfwZuwuNGPdW1HZFK+Myh
	 Gr5mWWi9iYEElxu9l4envr3Z/8/8hwoMu3M+UNt9go41hCpBhF2u89Y4a6FKUsm/1mMyH
	 bpJWbTFk8d/Fp44Q+c4LcL/Qkt/L9g4cD85dzkznj7eWQXA6U4jNZTSTfwegH1ai/1Lzu
	 bEqN4o+1wAUBUjSE3wmxn6h+Qa2qccRZfQ1785GDvzz5U4S0e5Qe8bqRFPO8UocsRJnbb
	 oMDnQsYXEpmM+Af8C6+SG96ZHDBfLtvaZFmBqNTJAXbEPKUZi0zY1HLTts7UTOcDh8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285285;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6i/1w/2kSp6a+mEyPaeWythqzou/+TqHqAKFB2+GJ3o=;
	b=mdlCbWkL8vhpOPubg+ni7aalrCAo1Q+LLehzNmpb0rImZi/LhE7/0YbgRiYJD5wiwJud
	 +/+GVbMRqQSkpLrWHO8rEx/VCon+rcJ+uyrheI18T4siX5VpjeE+MWtaY7yPs47URmuYh
	 Giory5a4L5Kht9seNeZe8OSnAH2Ah+qkFzRjTKi137iAnPnFGlSEpvSsarM4f1g0b8guu
	 UeFgN0zgeU+96BmxTDPuAsWPYxn1yhEm0qB81qUF2f5B/S8O3gMVK8U6qFuJDnBcbryBu
	 pkMJ4A91QwsT8pozmvC9DYETXLxKyhLRfvdqVAYx/OnFAetJO05qdRpxwLZh9+SRt/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7CF1F000D9;
	Sat, 26 Dec 2026 11:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285285;
	bh=6i/1w/2kSp6a+mEyPaeWythqzou/+TqHqAKFB2+GJ3o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KQqxum9qEFLc66RxkSc6NSZpadZuUoifTiXcyJNvFFnjR77dLuQoGGhmBWVcfwOz1
	 2C8HlqaGObQuNDrqEUMMZIOqR8Ik/6Gt2d+n/kONrMI1yso4rGWHAmTzf9N/Tc5UYW
	 BTGlYtTitj5TMI1bR5nE5BiZKLmkvEMvB3ZYOkrMFAHj5mjpkWhFrSHYFgzeUebwU3
	 wi3dghhyWa9ipl1zCo5VbdWfOtvl3ahG+++snNLciWYPr5mjbT1Rz/gCLH5D83QJ38
	 YW/V3qxCfcyJKCI5gwHtUrt4TnO0BtnH0owgvDggJMsgv6TYWRUp4ysOHnd7Y48OGh
	 R/svji5mbuT7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7EED857BF5;
	Sat, 26 Dec 2026 11:41:24 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 19:40:48 +0800
Subject: [PATCH v2 0/2] nvmet-tcp: cancel pending TLS handshakes safely on
 teardown
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>, Chuck Lever <cel@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, linux-nvme@lists.infradead.org, 
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
X-Mailer: b4 0.16.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285282; l=1799;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=A4lEYiddFKW85c3XOE8bmWP42jF5eZO2xG4PUosobcU=;
 b=ztoepFTJ3yAsnbZBDtJ38FvBPXqbJzRKV4xMtvVOXCcjQcOkLKjMmAv0W0UFCMj4DtIEEM6uT
 p5kdrnBO+DbCKzBaalY7HCFuYiOinK4GYkQhNcGgm3z6/Ey70yhhJWn
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: luob87709@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE hold an extra handshake kref
and an armed tls_handshake_tmo_work delayed work on nvmet_wq, without
nvmet_tcp_state_change() installed on their socket.  Disabling the port
and unloading nvmet_tcp leaves the handshake and delayed timeout work
active, causing a page fault in unloaded module memory when the timer
expires.

Patch 1 adds optional consumer module reference pinning to net/handshake
TLS upcalls so module text cannot be unmapped while tlshd is still
executing the completion callback.

Patch 2 fixes TLS handshake cancellation, kref/state handling,
nvmet_tcp_set_queue_sock() shutdown serialization, and queue drain in
nvmet_tcp_exit().

Changes since v1:
- Pin THIS_MODULE across the TLS handshake callback via net/handshake
  (Patch 1) to close the rmmod vs. nvmet_tcp_tls_handshake_done()
  module-text race.
- Replace the blocking mutex_lock() in the nvmet_tcp_exit() wait_event()
  condition with lockless list_empty_careful() and wake_up() under
  nvmet_tcp_queue_mutex.
- Hold lock_sock() in nvmet_tcp_set_queue_sock() and unify teardown
  through nvmet_tcp_schedule_release_queue() (removing the duplicate
  cancellation helper and preventing missed TCP_FIN_WAIT1 transitions).
- Guard nvmet_tcp_tls_key_lookup() against overwriting
  NVMET_TCP_Q_DISCONNECTING.

Bin Luo (2):
  net/handshake: pin consumer module across TLS handshake callbacks
  nvmet-tcp: cancel pending TLS handshakes on teardown

 drivers/nvme/target/tcp.c | 40 ++++++++++++++++++++++++++++-----
 include/net/handshake.h   |  3 +++
 net/handshake/handshake.h |  1 +
 net/handshake/request.c   |  6 +++++
 net/handshake/tlshd.c     | 47 ++++++++++++++++++++++++++++++++++-----
 5 files changed, 87 insertions(+), 10 deletions(-)




