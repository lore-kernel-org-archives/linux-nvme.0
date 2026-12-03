Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6414606A333
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 13:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MXTKlg/+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3+9Jdzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nSemR1XIkmkRX7700uZgfRts7224eZ+UD2wXK1J/yjE=; b=MXTKlg/+RV7kgD
	TBwXJo0m1NPOLkEtJ2YrnLxY4P6by/P1Q6CXODDEoprbGsQ98gOAGOd0Jlekdee6MyrFwirBfnOir
	pp7nRTagKLYZUdRzAPsDqJCszZwdFsa5OYJoEBVozQf3tnwpJugtGmxSDrwi23PQpc5VZBTttSjHc
	jMcfUDI/99O9XXoiorDeg6SGOdmFNIOvRUlxWVKKzyzgqRIolzEOAg7tuHUcnDmu1nIsq9op7p3Qq
	+fMIYkI1QBntWk7jSad+GLL77Mv3w1YiPWyxiJnn5SI+PUp+y3LjwLxE8htehvF06oFPTVpd0G7qp
	lv0bfkCMeva1WI3XkB1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ae-0000000Eo0E-1klr;
	Thu, 03 Dec 2026 13:48:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ab-0000000EnyJ-19zL
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 13:48:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D92B5403CE;
	Thu,  3 Dec 2026 13:48:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14001F0092C;
	Thu,  3 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305699;
	bh=nSemR1XIkmkRX7700uZgfRts7224eZ+UD2wXK1J/yjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d3+9Jdzh7oJpzsVz9iN9Et7FwnKbndvw7UVjkohghLpela08DKUFLdxiBBGN1m1vf
	 pOHZEnkIHMQvOCDxA5cNPl68XxIxv3kLOenyjHY8LvXM0214MyuQxAHvj9awF9IFdG
	 vnlcbtRAHP+sPTX+4a7mgCM30Q/5Trvfz/9uqi8Yva7XBoJmBiHuWUrAjAJFXqP1Tf
	 7TutTP/fTUvxr8qKEQwY20S5jWpDPhXn6NLJ36rOpTjpcLdfPcy0CzcGN3UHeQo4kl
	 IBAFjIBLPNLmLv05cqje/PjdNfKTEPxIuHZq2eQJxV6wMIyS3gEe8qllitMcyfXOCl
	 ruGnu3xvrwxjg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: Re: [PATCH 6.6.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 08:47:48 -0500
Message-ID: <2026-12-03-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203085216.2391532-1-shunsheng1218@gmail.com>
References: <20261203085216.2391532-1-shunsheng1218@gmail.com>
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

> Here is the manual backport for linux-6.6.y.  The only conflict was in
> nvme_uninit_ctrl() because 6.6.y does not have commit a54a93d0e359
> ("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Queued for 6.6, and your 6.1 backport for 6.1, thanks.

-- 
Thanks,
Sasha

