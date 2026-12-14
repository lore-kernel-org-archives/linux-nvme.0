Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959F8606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 08:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KjCb0ono
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7llg9Yku4uPwE1kw3LePIUubXWRVYrmJUogED482E48=; b=KjCb0ono+ZP/o0PGFY+2bhNeb2
	oUtCXnazlY76cLCFWFQaE1YoyFQL86g7Rv1MIRsGgRpLG6IBZRCRuQ9GUeAYtvMGdr1uJ7vEdU53O
	9hBCzaJs4OpSkNPA3YNbuEUDELzmEsbsr9cb8yLMydeK1M11GFA3jRgyy0wcGREUY6Tr1gJ6XXoqW
	n48mwDUcA8BgVh8cnhpPemrD92ww0YuMyBVvi4EAa2NRnDi8t+QBotUP3puSXXKNruikE/ZF2nHSw
	bSS75Dxdl3i1eIiv0P7giWK8fk81oBZuTkHpqRY2g6Vbmr7c9DFLjSOL/kaqbLUyAWZgs3tgpQ4as
	iopbxYcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Om-00000006g2u-3pz8;
	Mon, 14 Dec 2026 08:27:08 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Ok-00000006g29-1yzs
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 08:27:07 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1F21568C7B; Mon, 14 Dec 2026 09:27:01 +0100 (CET)
Date: Mon, 14 Dec 2026 09:27:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: John Garry <john.garry@linux.dev>
Cc: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
Message-ID: <20261214082700.GJ8589@lst.de>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com> <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002706_659650_87C7F927 
X-CRM114-Status: GOOD (  13.00  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:16:13AM +0000, John Garry wrote:
> There may be other bools in this structure which this could be placed 
> besides to improve packing. pahole could help prove it.

If we go down that route we could just use an unsigned long flags and
use atomic bitops.  Maybe as a follow on.


