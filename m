Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C05C606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 10:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mlm663+u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN/JYh11
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wyj0Cws/uio0sc6dLvlEjBEialSsYzFXjlmXWqB55bw=; b=mlm663+uNb/ne0aOCS/4lJIfRi
	fFCiRMB6C/6fy+f/FnMa/2oM+xnl193vqZzGMxpFc/OF3ienRqo0Hw6UdL5hbg2TdCQDKjLFn3eBg
	M8H3Ws3j/n/avsGG//Kl5djULPz8dh37NC2RVwOrYnCtvEMzXZqzuDfgcw5iarJfQHfnq3EEe4iPi
	JNyYD3XA1VqJzGR6nlzfzkbkgbmDpx4mO8I9NxzobIrpyzLHHVKbR6fPX7WyJcEeX+/P8l5PgtSOL
	N5MQX7GmAiX2ZoftUCI+rV4/vemkvbm8jqvXIkGl1Z5E5WRkEM/eZRyaMAysQG7fRYmxuj8+F63pt
	8w3JbYfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVf8-00000005CGG-37Wp;
	Mon, 07 Dec 2026 10:09:38 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVf6-00000005CFu-0Khf
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 10:09:38 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so777670b3a.1
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 02:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638175; x=1797242975; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wyj0Cws/uio0sc6dLvlEjBEialSsYzFXjlmXWqB55bw=;
        b=YN/JYh11rHeWNt91Rm52OI5LzdTq0gQ+t349cZH8P6JI4R7LIIsTEHOWytp9qjU7Te
         ulqktL/S16XuQgBtWEtTiooiJgMkik6JEbUN9FUTInIKFwHjE5QwZZtXlnpKNG726jNR
         VzVHJyG/OSeDa1tk1Pa36+zVTyikA4UhRlid+8BI+I1vL3zGfN///satpsKiGTLYPQ4X
         9nWosZ56iurnY7OlIphh3nRYfRv4e+1+z9xsfE83UUTgzsLAkCSlgpa8XZX9qV/wUd7w
         oEb95+oqkO6sbopMkhgwm/PpREQzuq5WuKBsjkHFAD1iZ0IthfYVhKHij6RQsuhKCO8z
         ARYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638175; x=1797242975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyj0Cws/uio0sc6dLvlEjBEialSsYzFXjlmXWqB55bw=;
        b=FQmKtvRqm4KUY+fCPXivcJGoUBqFvpT40sB1BW0MzWlVJGh+1VEbvvnuTi0KqGOpZh
         Gk52OiD7MohQcsU8Caeyu1TKWHGDkuUvZ/WZ3qJr8TqG/WbL1H7vNNlNDy/6IhPhXR0P
         jOFhW3hZne885qWawXtAPPgdKMTk51vPdypb7CMeFWA4myW1RtxE192rpHZqrsOH0DIz
         fWksZzBtubX1BqfEeQdidHZ3YyPTe//ONnRa1IyZcI3KyLQfFNWlHqQ7BFJFD/PAKhel
         QnNyyGzUdj4XnC2JIsxF6ncHe5LYajD5pg/atxzX8FQ5MsgarStHX4FBycSto5C9BAxZ
         e00Q==
X-Gm-Message-State: AB4q+uFQpS5xS1gemPzYONcadJbv7lqcGO/UEzVlxr/4EUHtdeYdbdqA
	YMldGQ8Nx1AEB7P6nlGx9OO5Kj4njZO0ZvwOWDqddqbRYXqchdtJ08qIm2vHmcEC8hU=
X-Gm-Gg: AZFdTZc1T8zLQwaVV+EEeh7U5aer/mP1Jnfw6F+PTjL742Q1V3MCCNr/WEX88FbAbXa
	GmysVQYTF5OjTf0CF4QIRbj/lLsXOH+y6fPcod6mOiqkTtCfscgnSSFX4h5WF9qYdNSTX9pNYNp
	Ja7sVDgqD9LkoxZo1b+aex8XzbUKy0QUGOchCZy9Tbmf8k0mmMxkD/sUzD4/AsaylybqoEz16+j
	W5a2We8X3kT3LcLqvoyfVaruDArSggIhtORUfuPCcQnMp3ajmwbZtGG9GV2FrXvNoWCVCvvN7Q8
	NFx5RwtnkfS+UnVjMRCl2DO/rrKXRNUSOj5wvWTJHSblBa1S3USEFxHH3na19fnoN5EZj0Uw0DZ
	2kfYkaS9HG8AhVrkJbZolH7OQ3ORCKMDi5CCqM29I28a9gYruEcTFCj9i+UfwyvP7SWBeItkiTA
	j1cilVYd9Mv3tR1AsxpTDE3q6XfhnvEW6GROYcb/HXeWrKhrxZkoUgi7hsJxXzcHug46+bOEAFH
	aqt9p6UBTWqRyYarXcT3+dHejxdeWGxEUNJWe4zYtSePcwXNXIEkoJwNgy98q7jGO4uxthGUETx
	7q0HdiPZ2bMBze1T7S3SG7xBCh4czmGhFs33aHOvRKvt+oxrtwg=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr9210811a91.18.1796638174706;
        Mon, 07 Dec 2026 02:09:34 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.242.194])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm15967241a91.15.2026.12.07.02.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:09:34 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
X-Google-Original-From: Martin George <marting@netapp.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH] nvme-fabrics: avoid reviving a nvme_host on reuse
Date: Mon,  7 Dec 2026 15:38:45 +0530
Message-ID: <20261207100845.9637-1-marting@netapp.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020936_119339_BDF12698 
X-CRM114-Status: GOOD (  13.53  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmf_host_add() reuses a matching host from nvmf_hosts with kref_get().
But nvmf_host_destroy() drops the last reference before taking
nvmf_hosts_mutex to unlink the host, leaving a window where the host is
still on the list with a zero refcount. A concurrent nvmf_host_add() can
then kref_get() that dying host and use it after it is freed
(use-after-free).

Use kref_get_unless_zero() instead and skip such a host, as
__nvme_find_get_subsystem() already does for the identical
nvme_subsystem lookup.

Signed-off-by: Martin George <marting@netapp.com>
---
 drivers/nvme/host/fabrics.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 3d7ad86c1955..b7bde7476a4d 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -54,7 +54,14 @@ static struct nvmf_host *nvmf_host_add(const char *hostnqn, uuid_t *id)
 		bool same_hostid = uuid_equal(&host->id, id);
 
 		if (same_hostnqn && same_hostid) {
-			kref_get(&host->ref);
+			/*
+			 * Skip a host that is being freed: its last reference
+			 * was dropped and nvmf_host_destroy() is waiting for
+			 * nvmf_hosts_mutex to unlink it. Taking a new reference
+			 * would revive a doomed structure.
+			 */
+			if (!kref_get_unless_zero(&host->ref))
+				continue;
 			goto out_unlock;
 		}
 		if (same_hostnqn) {
-- 
2.53.0


