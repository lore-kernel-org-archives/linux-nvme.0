Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20905606A691
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 15:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yaoVySxV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1mhSDaH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VHWlTYQ9YFmDFLKiKcLVBffPs1rAkJufsw3LHB9Owws=; b=yaoVySxVOr+3zA
	+6DIxWyBI2QrpvIbq89L6GGHtBu1zzYAxgmswZIz9YxeJ56YZ4Vg15+R2jVeGzljgi02wfL4KoqpQ
	eTeuQY0/gkJ0GT263JeEQgIPaE5FBmm03sa9/Eg3CROXJfXqK18PhF+smy/zDVATQfDT63juEsL0r
	eNPG8YaHsBU4AMXmukyZ7Oy7P3jUvf1nP4a+97ep4OqKaJxkGlNr9OOKLVST9/Mzg7/QD2WM3l4wu
	siJJ9V9xpXVPxn3tUl5C2vg3OgAOMKrM2m4Vm2w5gjDBTIbRwgv3whPhcjXCYekC+y351ZmHq7UGD
	RAnFfv+kxIE6QGkUaAnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc26v-000000014cF-27kl;
	Fri, 11 Dec 2026 15:00:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc26t-000000014bn-3mMe
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 15:00:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C2D442AFF;
	Fri, 11 Dec 2026 15:00:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F158A1F01562;
	Fri, 11 Dec 2026 15:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001235;
	bh=VHWlTYQ9YFmDFLKiKcLVBffPs1rAkJufsw3LHB9Owws=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Y1mhSDaH9FcVD0hEyJDyRTho3Q8FKgDhSNNk0swWMZ5q8AB4OmDgF0/+MF4C8cKgi
	 udMvwzKJUSQXka304aXRjj+IY+kt9rZ1aeK1WlA69DP8L6b0zP65qlPHeeP8A87Vu/
	 bGMYccn33uu+SIssa47Y8RAPLozSDKeN+pSzVvbFD/iy2d5vZptDr5w7NNTlOEaXes
	 +HuDanSwfBLKhKFftqWz0flxZyNGrXXrHwuIDH5GuSe7+jyUFz8vYoBKzmlHwAIR3q
	 cJVLwyPqzzzPJLaf7Ror3BojeELbghQ2V6lLv9kcr6BBYmNODTziKtSbnm4RQoOznm
	 9/srktRjFfDFg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 72F2F780043;
	Fri, 11 Dec 2026 10:00:34 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 10:00:34 -0500
X-ME-Sender: <xms:EhAca9JXh7pEuPFgKNdEWPfrHyDTzZQFxhjeB42zwcldl4f4ZbLUWQ>
    <xme:EhAcaz_krfGzK0QKr8ic0q6IjE5TMkJVti8mGAVZaj-MpugWMUWMnA0qYr3x1BbwF
    b-Ab1an8LfC6E8Q4hsnjJ5tQpCj9pI69u_yuU6RkzyX0bkuL4wxmpQ3>
X-ME-Proxy-Cause: dmFkZTE6LTSrlxjpjvH4W9TTlpDwPGT2cZULKjR9g6vj9TEjhiucPbF8SGmvaNtkJO8cgC
    ZRqjMXrYDEU+JT6AftO1+JbPpdSA1ItvbnppoA3DSCfPLTKc54kxBa9/JHuzjVLvVPqejH
    WLiYK+qWIhfr8l2bvbzhzRe5AvM6kGNYrXcH7b+dQzQ7nB/55hfy8nzJTwiJ8k5fcEmjDB
    5BDldBMONJLdmhbuviNkGeHHHmlbl9DSpHiLRqXiT/6lUpQGo2ILwLnYCHpjv9o1xjOgKL
    RQzEhXA2Jcu9ulMUVH2c+WKstqs7dyn8ru5jd3705FFpJVnuzW1x98VbJFVJlcJqUSmgil
    wDNH8GGqu5dL9kUH8QRLn7Reus/uN3qA6pZbmnq+li+D3rFLBjipmIpAON3papJnRiBTqQ
    WRCLtaFG13uw/OHdUwDaMTL/9lKA3UdqL4QQ9Y1aez+0RnUHTMREy1ZjX6Gp1t4ki2ZHKI
    D6RRqthVH/chmlD3P/tlLehOG5sB+vJCf2MC9u0vUlvQsqISCeP6WZphcDtmJ3fkovMmZL
    9TMNJ+oepLACF+ozudWX2/y4pCBY54K9u0BiLNMTDrR54WenQzkdXya5yaNOtgo42QGTUE
    9QMHneqmguSk0UHKFXh+yCLfagSxm5R/JtMVqoXuSAtJ283s7KCQvE+FaINg
X-ME-Proxy: <xmx:EhAca8OS4aygqBFmCVl8ofWTflTqTxZw7h-L6iblKc8NOmXc5GhLoQ>
    <xmx:EhAcazYiVd8Xq7MQbW6hsqns19b-9TQL8BlTslLvgw3UDaDvP4z6yA>
    <xmx:EhAcazCFp1JlLqXqlqjzoVOKmScFqPh1wU8DeZkFSBy-5UG8oBLDeg>
    <xmx:EhAcaxGlznE9tAUtJBnweOagITY573un_tkg3HLokNjELfwa9VUBFQ>
    <xmx:EhAca-OYoCEhvugy9Ogaz9KlS4zpC4e4zyToZyM-6vkrT7Z8O2I9orIv>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 20AE4F60088; Fri, 11 Dec 2026 10:00:34 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnsYoT6QckK7
Date: Fri, 11 Dec 2026 10:00:13 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Jens Axboe" <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 netdev@vger.kernel.org
Message-Id: <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
In-Reply-To: <20261211064715.GC26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-2-mason@kernel.org> <20261211064715.GC26950@lst.de>
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
> On Thu, Dec 10, 2026 at 02:43:02PM -0500, Chris Mason wrote:
>> nvme-tcp corrupts data on disk when writing a page that has reached the
>> folio refcount limit.
>> 
>> TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
>> not the data:
>> 
>>     nvme_tcp_try_send()
>>       nvme_tcp_try_send_cmd_pdu()   /* sends the header */
>>       nvme_tcp_try_send_data()
>>         tcp_sendmsg()
>>           skb_splice_from_iter()    /* -EFAULT */
>>       nvme_tcp_fail_request()
>> 
>
>>  		bvec_set_page(&bvec, page, len, offset);
>>  		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
>>  		ret = sock_sendmsg(queue->sock, &msg);
>> +		if (unlikely(ret == -EFAULT && !copy)) {
>> +			/* TCP can't take a page reference, so copy the data */
>> +			copy = true;
>> +			continue;
>
> Meh.  We really need to fix this shit in the networking core.
>
> The callers literatelly do not give a f**k if the underlying code does
> zero copy or not.  We just need a notification through say
> kiocb->ki_complete when it's done.  This whole mess of networking core
> randomly refusing operations for no good reason just creates masses of
> boilerplate code and bugs in the callers.
>
> I guess until we get this sorted we'll have to live with a fix like
> yours, but this really sucks and probably shows up in tons of other
> callers as well.

I'll do a search for similar problems and see if I can mock up a networking
side fix.

-chris

