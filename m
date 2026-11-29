Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575E6606A31C
	for <linux-nvme@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KfeEMbWy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPpsl0K6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1z++yPIOCkTK5xm6OhKaaIJgYxgzlg8aDjm3Qi3K8kQ=; b=KfeEMbWy01d1Nb
	yPM2xqnLPkMQ1/GxIvKbFnnIMDrVzbNbakDkgYcZ/a7oFHnvNynIr+V97R3ETAdblFI25pWkRcN7k
	eE9huXUKXRbo0LDgTilrBMCd+BIx93MT9YoxJ5f+l2nV9QsoJggtoZhAXNzpxv4W8Po5WG3std9wD
	xjgaMbfm4Lo2PENKeyJ9sc+ICR1vtbktdVZsqUP8RIxMGSl6tit76kygbBXsiW7t5AyeJLUF3Vsz5
	DA8nuop9VkQZhcO+ORp7yWKRdJHJbDYbS+Hcxs1o5oXqo+Er9xXj4nRAznH/ER/uATNGC1yRqLEoh
	Bn3QnVc/xt5AILFCHW3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk8a-00000002MzW-30E1;
	Sun, 29 Nov 2026 19:00:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk8Q-00000002MzJ-3OzO
	for linux-nvme@lists.infradead.org;
	Sun, 29 Nov 2026 19:00:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07CAF6182B;
	Sun, 29 Nov 2026 19:00:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3331F0089B;
	Sun, 29 Nov 2026 19:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978825;
	bh=1z++yPIOCkTK5xm6OhKaaIJgYxgzlg8aDjm3Qi3K8kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPpsl0K654ntiZpwbBO9T/LDQOWNfLoRUY04Fd1NO3bmif4OgU9RMNZ5TiYrPWE1Y
	 amH35+7tqVFWBGK3+ygK8bGW139wRgDK7xi3IlLrqhtQN8S6dF2aCDuwl3LHK9wz0w
	 NnznPQwymU2whLNKNPJ61Q8JwwJknUbc/PkcqZfvm0RlWGAjvR7kA2ZMN+ECTxaaWY
	 U7UkkqxC9j+p7IpH7O2jyodhfYdw4mFqCepRY4J1R/ofury3xvcWnOaADBtXyTLhRK
	 DL2wR1K6fKW34lhuvgjDhvTReBnJYG94S0OxdP9Um4oOVuiJyO3gK0NAf5MfsG6xjz
	 4K3GguPf8tIZw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Daniel Wagner <wagi@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] nvme-tcp: fix usage of page_frag_cache
Date: Sun, 29 Nov 2026 13:59:44 -0500
Message-ID: <2026-11-28-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nvme-pfc-66b-v1-1-1e9e62f279aa@certik.com>
References: <20261128-nvme-pfc-66b-v1-1-1e9e62f279aa@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ adapted to 6.6.y: no lockdep key cleanup in the queue teardown ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

