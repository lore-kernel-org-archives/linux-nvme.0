Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAE1606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 08:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h7pRrnWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ukpEDaEj0/kj1mWfLHTfmz6S11xZ6fI93sK5p4UWY2s=; b=h7pRrnWYt4H/GDrEnsXt0gKh6G
	sPtdxPuSgSfAyFbgB3khpbRf3zdne/dJGeXkCGJZ23Xig21cqvOKQ9ID38GQDXL10PsLJepvYUddK
	H5nNTgkjTEYEbuAGpa91XIZmsh1t2GRwPf5JK2lI7faUlC7IW/ogHjBat1S1SMW3oJM8Ee57Plmd9
	9MA5McMXjAPBuYN+1y8moZtN6Ww6QoyHesprHasCCr+/DaFrb5lm1A6E9qD+mmKMUUN19uP5oDmPv
	LM1XinPgWEHAuqba+2jNuBHkIRyiqRrEt7feCODUP/J2H2xyQm9zWAAERemtvon4pLPfE9ew6c7r9
	qkgmSwOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIpO-00000006xi6-2WK6;
	Tue, 01 Dec 2026 08:03:06 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIpM-00000006xhk-0nMC
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 08:03:05 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id ADB1B68AFE; Tue,  1 Dec 2026 09:03:00 +0100 (CET)
Date: Tue, 1 Dec 2026 09:03:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out
 request
Message-ID: <20261201080300.GE26508@lst.de>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr> <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_000304_379586_6D88FC46 
X-CRM114-Status: UNSURE (   9.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:49:01PM +0900, Yehyeong Lee wrote:
> Superseded by v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/

Please always send new versions in new threads.

