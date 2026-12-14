Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD44606A338
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 06:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdExP3l6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D5mr7SVdcm2b0wr+HA/M/afYUu0448ww53yeE6LD4KE=; b=LdExP3l6/Z6CwlnEojhGstJ9re
	A+oifYFRmxj1LBXYSWcjZF7vHunDirfFIUyK+eHOUvZclCFU35IwNCP1pqGhix/6SdVOzYibqRftV
	qhFll1qSI6sRDe6/6tt3XzNwxFQgeSM2JrUlypAxxgBoF0fpRiUQ/mlrVdBauSvKIx/n/323ZrURr
	d4Kr9oZt605UexesVeodoyGbLoiQkn27c3euOlIALjPw9ePKkSjjMyDoIb6Eb4rcECeC4HJImcgKu
	qsTIqk/FZNq6MV2THhFRyfocmyJvXCtJ43dmy/gRVHSNPKnjw1Rr5xKvCEHoWz1MmOS4reP3+/FAv
	oB/7Cdmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczvL-00000006NuF-3kDE;
	Mon, 14 Dec 2026 06:52:39 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczvJ-00000006Ntt-3i4k
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 06:52:39 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 581CC68BEB; Mon, 14 Dec 2026 07:52:33 +0100 (CET)
Date: Mon, 14 Dec 2026 07:52:33 +0100
From: Christoph Hellwig <hch@lst.de>
To: "Amin, Mostafa" <Mostafa.Amin@windriver.com>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
	Armen Baloyan <armenx.baloyan@intel.com>,
	Ming Lin <ming.l@ssi.samsung.com>,
	Jay Freyensee <james.p.freyensee@intel.com>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com" <syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com>
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show()
 to avoid deadlock
Message-ID: <20261214065233.GA7694@lst.de>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com> <20261208092513.GA2267@lst.de> <SJ2PR11MB830044771C9CDA041221E75E9D532@SJ2PR11MB8300.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SJ2PR11MB830044771C9CDA041221E75E9D532@SJ2PR11MB8300.namprd11.prod.outlook.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_225238_093864_D673C0DF 
X-CRM114-Status: GOOD (  15.80  )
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

On Fri, Dec 11, 2026 at 09:57:10PM +0000, Amin, Mostafa wrote:
>     The only standalone reason to still drop nvmf_dev_mutex in
>     nvmf_dev_show() is avoiding reader stalls on /dev/nvme-fabrics: right
>     now a plain O_RDONLY read(/dev/nvme-fabrics) (e.g. libnvme probing
>     opt_tokens[]) blocks behind any concurrent slow or timing-out
>     nvmf_create_ctrl() connect holding nvmf_dev_mutex (in a quick test with
>     a 3s stalled NVMe/TCP ICResp, read(/dev/nvme-fabrics) stalled for
>     3008 ms on v7.4-rc5 vs 0.11 ms without nvmf_dev_mutex in
>     nvmf_dev_show()).
> 
>     Would you prefer to drop this patch and let the IMA fix resolve the
>     syzbot report, or would you like a v2 reframed strictly around not
>     blocking /dev/nvme-fabrics readers on slow connects (dropping the IMA
>     deadlock framing and Cc: stable)?

Yes, please drop the current patch.  If nvme-cli ever runs into problems
due to stalling, which can look into simpler locking changes.

