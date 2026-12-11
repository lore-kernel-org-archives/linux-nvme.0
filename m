Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CEC60A2612
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3LOxzSQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OceUTL4G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oU5iJDoZxuxFOxKWNNodK+TLym27vOd1ta2ad+IUKhY=; b=O3LOxzSQGqYjn2
	gdogK7pef4aXgCXz6PDmPcC5ObyRlE1y4y62fbJd8VHnXVN5Y5DdjYy24SeLw0uRi8XX+rz58LDn9
	FiWCMMOUilOMml91NRVjKb02w0lM/K90/AQQ5tL3ItDxoUSl5c6jkV6+Al0UfBSDYRA1Mg6dwwqeB
	Q2grRi2M113HHatKMCV5KClBQmbGu2mFJS8Y/Qx93xDB1mlDxoC55D9PBgNAWCXU7PiYMqp1plukF
	CFGsrAf1ElUT3aC8r5EkTP9ZYTpMTUyduzaxJcTom+k4avo0iWKKURQJb6y5cl1jhx0birKqi8Fl0
	dfeBfSrtl1kBsA282QLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4gA-00000001WF0-1mhT;
	Fri, 11 Dec 2026 17:45:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4g8-00000001WD2-2pUO
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CDA3402D5
	for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60981F01801;
	Fri, 11 Dec 2026 17:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011108;
	bh=oU5iJDoZxuxFOxKWNNodK+TLym27vOd1ta2ad+IUKhY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=OceUTL4GJLsQ8+qsLTv23RxE+TC9j5p6+Cj7Z+H2tDuISAkqt49qc1MYOHPMcmFqO
	 YNoXx2ROCgrAckN3MyF6bzkrT+SAR3sGS3I9ahvBKUljqFY5ae+8RHB2o5gHKtDblD
	 rKrmJjo8NbCoeUgxzpISrRcY8U9tRHNJXgikbsYbK8rZSb79lyiOmWjIQAJTNHvW8B
	 Fxz47yvn5UaPP7MiGkmuVk/q0DmfOtr1nTzL5H2dgjECA9peosnNVJ3ED0+XtQo1vV
	 RWrfb3DirTM78eSJvwMlDz2eQoT+6ur35UlpjUtuOyiaN90+rD4RGRlSkzZ59wBmji
	 QkVEULb58+j5w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 45889780043;
	Fri, 11 Dec 2026 12:45:07 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 12:45:07 -0500
X-ME-Sender: <xms:ozYca33AC0tfSISZBtBeQY7BPu61SNfO8qREXoP4WApg-T5e4yzN5w>
    <xme:ozYcaw4XvDcmePDrJab41AQZshv9PoUP9F_zzKJxzNCYEA17_vavA-Xz6fIT5VpIp
    9xQK6bVo5ove7h9lgRc433jVSbHXSoUC-3liL_v-vEim--42MZ_Ge20>
X-ME-Proxy-Cause: dmFkZTGGAfG3rhn70awWbSkIwxArju8MwleJp6KEtx3HrFkgNghtRfuHBll8PjvTnWxk8H
    3t5WuqL07N9+zEOxNjnji2Y+7Ms/RzV84z+w6CM414pNN8OUvkYrq64pQ3b1J5etWFcE5h
    TBirm28zEz2aH8JRiKbPVcUdBMpREG9vDViLxqjnqv/Io+seRstTorxKtuuvX/zND7oUUp
    Nme4Wx3+NKI7r7/WINsKKMqlA3e+d0bGVfc+gTYVE753UGeQtfBCAuE6lQP4DnzLuhSd1z
    +l4g0EIfYSfs3jwVURnyq2JyUef69qCxwCUYccvAogRTC+kVJT94r8SZwX9uRBikavhuT4
    Dg3zFWi1JsSdo2lDPGW23Km9q0WgauMUsclH4fK64pzIxsCvl70r91S72mi8EQ5SIPZaAv
    6lRhdxOZLsOfJ68lvNCyw1Gs1BcHkuPWuUtfnr5Vx5SvfWlhQIdP6kAiSUg2SicCBYo+gf
    dSPfskEXjj5PUqNGggxKVsQ7byDnLAcq7unVuQJHydEMSsSygyLuO6qF9k+NFiOCZAnZuo
    n9QW5tRzowa01BN3nVhmArShhhbKXhAdErJJFNSMbqHnvuPsfrRA3om8ZLYjvqpMPlmSaw
    o+Gzgc5K1i0hGxHuczeTB5Q7wpnQXKzQztiW4hhSCIzgxCLiq2Jrh6NHKRyw
X-ME-Proxy: <xmx:ozYca6BZISQiHcoQoQVko7XkX_z6dpET2FjAQj89YsPBs-HfhSty0A>
    <xmx:ozYca6hgO5HZpfbdKivcwQRzZEzJFniFZNvPg1ENc9A0PAWtXnocvA>
    <xmx:ozYca4aAv4140Jth-wtRJSRleHvniEqHfXwT65vCGDzLBHd_dOgIxg>
    <xmx:ozYca7kt_NnodmxkEP4iiZHzWu66FaLi0tF9Us-3A_WYx3-p8IGJFg>
    <xmx:ozYca-hven_GPGihDE1Y0snzepOji3b0Vxiphrhsj6yuMTu9BxSEeEg1>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 04440F60088; Fri, 11 Dec 2026 12:45:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AoTjhGpppsf7
Date: Fri, 11 Dec 2026 12:44:46 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Hannes Reinecke" <hare@suse.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand" <david@kernel.org>,
 "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke" <hare@kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <1797007693.1.15706.0@kernel.org>
In-Reply-To: <1796989184.1.8630.0@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-3-mason@kernel.org>
 <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de>
 <1796989184.1.8630.0@kernel.org>
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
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

On Fri, Dec 11, 2026, at 10:06 AM, Chris Mason wrote:
> Only the header gets copied.  The data goes out from
> nvme_tcp_try_send_data() with its own msghdr, and that's still spliced.
>
> I don't love this part, I can send claude back to Christoph's idea and
> see if it can come up with a better patch.

The bots tried two versions that only kick in after a failure, and it
looks like the copy is still better.

Leaving the request for error recovery does get the socket uncorked
first.  But the header still got overwritten when packets were delayed,
and if the controller is connecting or being deleted, the request sits
there until it times out.

Swapping in a spare pdu does keep the header intact, but it's more code
and a page per queue.  It also only helps when the send itself fails.
If a reset cancels an inline write, its header can get overwritten the
same way, and the copy covers that too.

The copy is at most 76 bytes per pdu, and we already do it for every
H2CData header except the last one.

-chris

