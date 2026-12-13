Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EB9606A336
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 01:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cmkidNjj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+UbUtQU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=; b=cmkidNjjAbxoyQj4yf8ZvC5BrP
	AwRttGmhbs0xPLi8olxX9kD/MzT//GDEZLvfCXF58hn4ZcN10nUl2xbXeBTVVd4ErHbpI3PDvyVob
	+80POuQV8WmQ+HWto0w703bYjdJ8OUWdjCOm8Txp+orENvXy4MwvpyrPzTeJnIALaSLXv9qj/zR6T
	fcpr1H2PJH7b6gswV5pUcCdA21rQW3Z463wLfQQOK+HR8YkVDuXSNqUUBJZf58mkXZKK09WPRKBCF
	+c5c/pzfvXvfvDgDt13tEPg3/dNhckwGsqqHbioxcjEQ3DZ2h0t/e6bffMBQQCHf3DCtVwQ++Fj1f
	QFnDdfmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQ3-00000003puS-2WUs;
	Sun, 13 Dec 2026 01:30:31 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQ1-00000003pu8-09FA
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 01:30:30 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1110227a91.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 17:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125428; x=1797730228; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=;
        b=z+UbUtQUgSvJ1fNt6B6XunGTpL7pYlBEewXdGV76dgL4qI3EEXfbp8nxD0cy6p4zif
         BDbxlqC0JJTbnxIw8RG4XnVeAqZxqxvCBesGAjvjEJj6yLioXSI+PCZ0aCd2dSUNa3Lt
         pMPuKRhAwcNGY6jV4yp0JybuVx5FwTkaP4Ry56rrZHyaVYUM01+zthvJb6IjwWSRKN5a
         nxjSZZeee9udq7BX+R1adqXbC0M75vIWFzxn9bUge1tWPEO7UDpcuSylqNuu7jObHKNd
         cdLaQw3hWP0spvd8+yZDyrLFcdoeBKEdi749McvnqE4vP0jmHbJIkK3DFkjq5EWrXtGJ
         pzrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125428; x=1797730228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=;
        b=nw6AnAbOzTqs2S96wxg3o10DIl4UgAXShkUw+yTPetWOl40qQWRSZ7J39DqSd5G+T4
         rZvm9/rS00KNUScPj8KlY4CxhWcbke6dSC/z+cGXINVR2emLMV3BXuj1oC4f2g6tuy/z
         t6H52QBOeYoxrhW9AkE2OBu5JhYriytx0i2WhExlQHqcA7O5GdOWEadcgNDxO0ZGhbLc
         SSotUnprnPpxFCnMctX0qT8XbtZbDsHNnn6R3fiGO7WC2iCJiEhPPGpQ6/Ud4TVuHqkX
         Wedr+fbLPh4MWXinIoj7iDumxKrC0j8bGWlOGaFmR9KrSDTcYxrvSZnv763tOQZCazG0
         aX2w==
X-Gm-Message-State: AB4q+uE4Y2vxgzXikVyQab+fapExmM7jByW4QsjePqV+3Kp9H9Oe4PCg
	uGl8ZQsSILkjYiy+vFHNZpGmkvjY+zs2AjiiTiXP7rAaOV4ZMw/eU1hapJJrD/NK
X-Gm-Gg: AZFdTZfl6L58qgwj6rc3guR4vw3JWy2gel0fGrzjb5Np3D+lsqU8nDDAr1//B4TRX0s
	t3yunCnKrWiAuyE78kdtCsXFOERgi+107nv+t/ANu6FHBg0FoBtE/M0HXuluzL7dgGJLTsx1UyU
	E3ViEyFxQssGMYc47wLh3pBU3SxrpIRL3j7NXj8gPt7YNrcUGRz3Er5EgJzv1XHMDfaL9KNz51h
	IUxwXzSQSeBUju7f7H1+9rAZg7MTY6vi/eZrRCsGhSAIUSxHK0N2NJFv+WsQUtFDEXHYK7sCst5
	IEMWJlUXf6wNlNpW3QfKNhWLtA9PzXeIF9s7Mp3HAvFnxZehtuZr5G/HoT2zqHqREBWtC2RVnS1
	PyHYtVWRMUujZKAY6m1GAFwpAI1V4p/iMcaeEUhbkd5672x1zhGOgKKhVA0RU5SX/NHMSx5lAR9
	2cZiaotvGbAiZ66hAwfGRaGlatmbCttggd0R7Lmn/RjAhCf9Wf7JzC6hZbcWP/cBE9q6BNDlt4D
	y+XCfWGoxIDbNlg5d0cCi5/4xecP8mSJiu9h4cI2KnTUpsoDtcIKyk49dFK7TOS6K5UDBmElitI
	FE3ZJG7RLSwYLCfpGDHL4zcEMXL5rCvGmtCv+PQXh8VGUq/XJgiBcc+PCspMnRe8bMfBogp1q2D
	aAbCo5E3xk6cvtY3SgjPQfJ69vB1T1+eiPV35bWpQvbLGRrSpha2V5PY=
X-Received: by 2002:a17:90b:568f:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b8ea02f374mr1445542a91.46.1797125427925;
        Sat, 12 Dec 2026 17:30:27 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:27 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH v4 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sun, 13 Dec 2026 08:30:07 +0700
Message-ID: <20261213013009.244493-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173029_078931_02486C4C 
X-CRM114-Status: GOOD (  17.03  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
and are shared by all queues, but each queue processes AUTH_Send and
AUTH_Receive on its own.

1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
   while a Reply on another queue uses it (KASAN use-after-free read).
2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
   its challenge for SHA-256 and replies with hl=64 after another queue
   negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
   32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).

Changes in v4 (patch 2 only, patch 1 is unchanged):
- Drop the hash check on Success2. nvmet_execute_auth_receive() frees C1,
  C2 and the session key once Success1 has been sent, so Success2 reads
  none of them and a hash change after Success1 must not end the
  transaction. This reverts the Success2 part of the v2 change (Sashiko).
- When building Success1 fails, move the queue to the Failure1 step so the
  challenge values are freed and the controller is torn down, as on the
  other Failure1 paths. Before, the queue stayed in the Success1 step
  after the Failure1 was sent (Sashiko).
- Not changed: Sashiko also suggested keeping the hash per queue instead
  of in ctrl->shash_id. After this series a hash switch between Negotiate
  and Challenge only gives the queue a Challenge for the current hash,
  whose length matches its C1; nothing is read out of bounds. Moving the
  hash into the queue changes how it is shared with secure concatenation,
  so I left it for a separate change if that is preferred.
- Retested modes 1, 3, 4 and 5 of the reproducer with KASAN and lockdep
  (results below). The Success1 failure path is not
  reached by the reproducer, which cannot build a valid Reply.
v3: https://lore.kernel.org/linux-nvme/20261212190417.45849-1-ihopenre@gmail.com/

Changes in v3 (patch 1 only, patch 2 is unchanged):
- Removed sq->auth_lock. In v2 it was only ever held around
  ctrl->auth_lock, so it protected nothing on its own. The transaction
  expiry work, its only other user, now takes ctrl->auth_lock through
  sq->ctrl. sq->ctrl is valid there because the work is only armed by an
  authentication command and nvmet_sq_destroy() cancels it with
  cancel_delayed_work_sync() before it drops the controller reference.
  No caller of nvmet_sq_destroy() holds ctrl->auth_lock (Sashiko).
- Dropped Hannes' Reviewed-by from patch 1 because of this change.
v2: https://lore.kernel.org/linux-nvme/20261212154801.1981-1-ihopenre@gmail.com/

Changes in v2 (patch 2 only):
- A hash change seen on Success2 ends the transaction with Failure2
  instead of setting Failure1 and returning success (Sashiko).
- nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
  of the transaction instead of ctrl->shash_id (Sashiko).
v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/

Tested (v3) in QEMU with KASAN and lockdep (CONFIG_PROVE_LOCKING) over
nvmet-tcp on 007722b8211f. Both KASAN reports from the reproducer are
gone with the series. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. lockdep reported
nothing in these runs. W=1 is clean.

Tested (v4) the same way with KASAN and lockdep: no report in modes 1
and 3 of the reproducer, the in-kernel host authenticates with and
without bidirectional authentication (so Success1 with C2 and Success2
are exercised) and reads and writes the namespace, a wrong secret is
rejected. W=1 is clean.

Not tested on v3: the expiry work itself (its timeout did not fire in
these runs, so lockdep has not seen it take ctrl->auth_lock), the two
Success1/Success2 cases from v2 (patch 2 is unchanged), DH groups other
than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.


Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 50 ++++++++++++++++++++------
 drivers/nvme/target/nvmet.h            |  4 ++-
 4 files changed, 47 insertions(+), 12 deletions(-)

-- 
2.53.0


