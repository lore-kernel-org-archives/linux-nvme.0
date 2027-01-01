Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE91606A689
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 10:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLEvRr3L;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EXgOUFOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pQiBLPxiQO6Cbk4eE7ind2ZI4xZca6N3QEa8nQG5ias=; b=uLEvRr3LN7/Vcd
	awTfUJPjcXs1XmZc5ZURW/5vAWFyU27yAOFm+itZVG+hDTb9JDpIf6HuiYT5gNuGzDs/Bi48AshQt
	K1J40nHP+m/wb0MF+GMiMrwO7qlPOSLqORO9rx1luHH/ABYzA+PyvxXVYAYlxxooo5OdpXO4coo35
	+MgP4qjb+OrtAXrhI09rl7KLo48ucB6w62UxXlcmwzwfoEBZiByYQmeMxTi2hMlfTZpbD5qV327gA
	sHRqQASXVUz3YHLykXlVtHWZpiMtfAmBB5YxGdZlrdPB1T08+jHLS8Yi77zkgj75N+syHpj5gkxdF
	MUDO/7q3V/QL/YY1D11A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaFQ-000000016oD-3Lix;
	Fri, 01 Jan 2027 10:52:36 +0000
Received: from out-3.mta0.migadu.com ([2001:41d0:1004:224b::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaFO-000000016ng-4A6W
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 10:52:36 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=pQiBLPxiQO6Cbk4eE7ind2ZI4xZca6N3QEa8nQG5ias=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798800752; v=1; x=1799405552;
 b=EXgOUFOiRMRDItrwyMMNI0idAKStowtz5orek2QetjGyQB9ZeX7P98NN1jnJQkoY9R2f2H91
 aMVWxnpzPj3pxrVTOZdc3hRwscfNxw0ezM78qnanZO+KrEEj0gI/V2CtRp5r6FgFx+Xu6Ch0vhr
 bnm8W40KpenIqtQpSV3BOCBM=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 121007e03d8cd060;
	Fri, 01 Jan 2027 10:52:32 +0000
X-Mizu-Trace-ID: 121007e03d8cd060
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet-auth: fix authentication failure handling
Date: Fri,  1 Jan 2027 10:52:12 +0000
Message-ID: <20270101105212.3401-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
References: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_025235_164281_7E4D130E 
X-CRM114-Status: UNSURE (   4.89  )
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

Reference: https://lore.kernel.org/lkml/20270101104314.3157-1-sreeraj.kurup@linux.dev/

Best regards,
Sreeraj

