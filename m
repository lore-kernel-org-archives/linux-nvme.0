Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B41606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 08:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xooyyxxd;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OecvwKAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gHeIBxrGfsE6hEnBgs3KKPmQbedRnhOwdREL9sbqbIE=; b=xooyyxxdNHDyV/
	xW9cyKrQzJMswk0sjOlVNZKfkKtI4Io2kB2I1BsGZ3SHVSo1k1/U/lZsUfaAEHbvV1ZgxAQ4O1LDw
	COv0MeyrSDYooH/Ym7q/HnY9LvYWrk1ReycbRdAYNaFiVb1tZe/2JiaS/49sRI68BdrVZBaGaHWtH
	255uH/WxI6E+9WwD34pVcRg3wnThs2r2f0RyExwMeXWK+W3IKp6m8dP3iVLkm12I//2RDgO6KXl0x
	p+eghkEzarcMd3AQCTl7ACh6Xs7SlQZSMAOLj0Fu29RPIMYMoedH8csNN9KpE0W1RCW6ilrZY9E+w
	1YWKG5kmob14PKTrblbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXeg-00000000zGZ-3iTF;
	Fri, 01 Jan 2027 08:06:30 +0000
Received: from out-75.mta0.migadu.com ([2001:41d0:1004:224b::4b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjXec-00000000zFi-2fXU
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 08:06:28 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gHeIBxrGfsE6hEnBgs3KKPmQbedRnhOwdREL9sbqbIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798790784; v=1; x=1799395584;
 b=OecvwKAdfvnMGnep0NRtztWNKN7dClNEud8j60oeYlaCvqrPwTTkRMxsTUPXiuq5UFAT9sdq
 qqp/XBGaWF2pLTJVgQmGn4n8MA1VqAWetkTbwSinrGO+uWJQlBpBby/Q6LYMUtYrVu4f/ZRRpbr
 9GHQvJsr2oTjtwdczH058s6U=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a110cb01f314f32e;
	Fri, 01 Jan 2027 08:06:24 +0000
X-Mizu-Trace-ID: a110cb01f314f32e
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet: Clear changed namespace list only after successful transfer
Date: Fri,  1 Jan 2027 08:06:10 +0000
Message-ID: <20270101080610.2691-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
References: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_000627_412169_B3ACA180 
X-CRM114-Status: UNSURE (   4.50  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

As suggested by Sahiko, I have sent v2 of the patch with the "Fixes:" trailer added.

Reference: https://lore.kernel.org/lkml/20270101073834.2616-1-sreeraj.kurup@linux.dev/

Best regards,
Sreeraj

