Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D0A606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1FxPMbRd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9RrpcFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qTXwANcp8xCFvrfuRqnOM19qC1P+BdpqJmkVI1V2Sw4=; b=1FxPMbRd/A3JaAalOZeShMgo1o
	mI6tJuzIM5/vjq4GUqbAH8wGMnfgbTAf1r80h0gdgLP6SP0/cUxCQQhhSJL3PkZIuJDgUFn1T8X16
	DrgoxQRx2J652Y0VyM9/YYFoBMnA3QQ00v2ZNhwrTbX0S+jEcrpD1oBn7C44rWi2HPyQI+30MI7Py
	rvO+Fg/G2uPFQvcUSnyaZPTHldUjPqFcsr+P6+K2Xfc4fIDKdVbGT6G2RIFeIVlMvmqsb6NgK+m3j
	4lS4X9Ouc7S4qjfOt58/DGNnjoyfdXo5TpQ9DwwGZ/L8vxk3RVnzihLvKLC97DqSJcXi1Ctlf8Scr
	3+CJLFzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQIv-00000008e3k-1vun;
	Tue, 01 Dec 2026 16:02:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQIs-00000008e3K-1wY7
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 16:02:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C486340AF6;
	Tue,  1 Dec 2026 16:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4A01F008A0;
	Tue,  1 Dec 2026 16:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140921;
	bh=qTXwANcp8xCFvrfuRqnOM19qC1P+BdpqJmkVI1V2Sw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G9RrpcFI/noSUG4utA4YojEQmc1B82g+PTX5MdgZJPsMUnBsnuPTF1xY5hbKUyWCk
	 wwiI6+3Fb4A2XGLfCycLrK15bVe4tdaBc0fpRL5nPmF/YHeVxMLpQyLNDY+GOWcdO3
	 hW/FW+IYK66pJXdD4RNAvnCwsZfWWMC6D8LMSre3uyDcmnv3Upjvypj23CBBF98Uus
	 ZNR8dU3LGmk6USXUfwLYxD1OMkay+LOrxN4aRXscyFKogqqSnJDqarW1N9Dic1FYlX
	 SMUQr7vY/1NtAElk7g9yGiR0hqim8le4cXXvA/qObuXMtk/IWin4ZdX1UCPxBtWJ5X
	 63jqcp9K/SfjA==
Date: Tue, 1 Dec 2026 09:01:59 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org,
	erwanaliasr1@gmail.com
Subject: Re: [PATCH] nvme-multipath: flush every path that completed writes
Message-ID: <aw7vd1c-g6oSAoT2@kbusch-mbp>
References: <20261130211438.556153-1-kbusch@meta.com>
 <20261201080535.GA26695@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201080535.GA26695@lst.de>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:05:35AM +0100, Christoph Hellwig wrote:
> On Mon, Nov 30, 2026 at 01:14:38PM -0800, Keith Busch wrote:
> > From: Keith Busch <kbusch@kernel.org>
> > 
> > The nvme specification says a flush commits data only for commands
> > completed by the controller, but the multipath head sends the flush down
> > a single path. Writes completed through another controller path are not
> > made durable.
> > 
> > Track which paths completed writes, and send a flush to each of them
> > along with the original.
> 
> I think the spec is wrong here, and we need to escalate this to the
> technical working group.

Yeah, I also thought the spec was weird here, but that is what it says.
I started a thread. You can find it here with your login:

https://workspace.nvmexpress.org/wg/Technical/mail/thread/28780#58632

