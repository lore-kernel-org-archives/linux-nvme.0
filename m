Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA9B606A332
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 16:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvtgoS1E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKid2g6N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zQhYlnLvdyOdZJFgKALLozfxOsDAy29JILxm/cAFZtA=; b=cvtgoS1E3Xw1Qi
	EtrllRnYyg5DISQfOYIJvuK2YZ8bF8MTqADNR/zLCuXYlNx7fSLnSz6S0udMgSz/FFtvF5a1by0vx
	zEbHuNpDbMby4zemgpLasocxHZ+h+1cdZepB8n6y6hl5qLL5gI75rMZmpgp1WkZT5dd1K7XWDqCS+
	wU/8LoTfFCsT7SPvWCkUJ8ZdkuxomrlUdJAbRIo6s0XgPqlJu4RAdzbUCdjUs34LkHfK+ceDNdcdI
	ufyFeOyJeZPor0IGntFAXTA+am/vjSQAgLDadd0XXw4EEo9yOp+x9lRi92vkXQdOWfnz/eednh4O4
	ACvDOmBGpB/hlWsw683g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexJV-000000057re-2nX9;
	Sat, 19 Dec 2026 16:29:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexJU-000000057rW-1dU7
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 16:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5BAC40351;
	Sat, 19 Dec 2026 16:29:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD3F1F000DC;
	Sat, 19 Dec 2026 16:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697779;
	bh=zQhYlnLvdyOdZJFgKALLozfxOsDAy29JILxm/cAFZtA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dKid2g6NHFiX7pRYOc4fjgpJcqPbEqBZjxTLVwaJjeGrJypDdUftl8fGoC3AZWF+P
	 YrUr2fx3c460muP6rR+ZFhr9rR0uZFFrH1NBrQ0hEn7inKcCu17Jvj3GL1yhCf8Zia
	 LDqS3h/YvSEhpQVkssu2PyBJDG0qpH1PLS19Xb/W45mA63FREUlRnUswJcrBmSjP6j
	 D5Ie0uYoGkM7XWvgi8WB/EAQgmaE7TOIs+E4J8M+lrEZnme5CdEl2sifKEb+4MdYCd
	 MzNEMgeT8ienFTKQdXUq4984tbsaW1KF1cjg2PM4KPG86okPpg1smOH8T7/OW7w/rH
	 Gt+WujeAtd5QA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 24EF5F40066;
	Sat, 19 Dec 2026 11:29:38 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 19 Dec 2026 11:29:38 -0500
X-ME-Sender: <xms:8rAma03B_dxiBT6J7jWt9spDpqKFToUdO6JxGRa6A5FXYqswSW6itA>
    <xme:8rAma55PQej6SF6MQG87N20asI9BapYS2SNq804XmCq9Ww3MnvW2SHuGwv0bygScf
    tlkN-J9-2tLDZSoHubCJTeD0frkY14ZuSiaefWBG_DZx0_NQZ7k6wZM>
X-ME-Proxy-Cause: dmFkZTGAq6glrkR56qoUv0GyzSmgevn9iZJNH4vKGgz1voyjPvZJ0D3UkJ768Yb1pbpjej
    2564vTjf6dNmhDiBVawVGzCDaddBUvv4XysLNh1SmMujbhgwFerz8CWOLKNVifJ0sCIE10
    EZaLYV1tEuIoHHZGV0VexgIMuPHAxppIze+SpHR84pSKZbRCqyeqNYR3ydU8kcNaG6OeDj
    vZE4h7QlHwvFcUO520KwySn9UhZ46oiZNOw3T9tl+oIew+qk4QQYSd/8mISyWbin6dnWiB
    ocqiGiho6vd8hJ2YUS3gMcm8AH1sDIdxqB/77zWxIRLgz9kQkz7vzhohF7UQuiy4+fRsDh
    zt5FDG36QuwrQHafxb4r/u4dWJpooUygFGUCLHv4XnykO88CuruEu53k7ptq+pKtiDu2pR
    pZB19nlN79j/KbsrTbt8i3Wi8b4dsDCFoKMVVqDgjSin/y6QSbFZrj7T7dmE4aku62095Q
    ATVBAGZZb9Wc7r4PKMZKHQQ+XGyxG0vSEHmGyh4HjzzAh5WxIaxGIspKOOxL9xRP7jWcG2
    EjhOgrOueHnVDcoIt/hE1Bb8AjxuxbEuG4E3VmgkG1tUJc1vRDN9kxnxidbXbT3xUIbPsF
    VaOkmCrKaTxXQsjSTJ4x9jopzr19bBZwmpyNSn+3dW76meluARBFQ4slavxw
X-ME-Proxy: <xmx:8rAma3YckGFYWbVmrfEwQMdsSBspjW8gz4vkQrBpGu-62o1mK5dKGQ>
    <xmx:8rAma0N_IpmofS4diNKJrUJho_eJH4gbpBuAWENHIss3GF8I-RrR2g>
    <xmx:8rAma63grL5oimNqq6tlPwQmU8ehmqaWbqqYr1rDPNWWyJwFTn5wIQ>
    <xmx:8rAma4key_1gpYJEvNs4dZQUISaWzsIsRxEQ6kLVqroMoRps7BQ9fg>
    <xmx:8rAma47N52gZSaeRUINL0wkk6YLWUCTRcvxcALHsUu2cWWc7VGDv-Jl2>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EB135780075; Sat, 19 Dec 2026 11:29:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AJpH3gwN2XOk
Date: Sat, 19 Dec 2026 11:29:17 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Donald Hunter" <donald.hunter@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "Sabrina Dubroca" <sd@queasysnail.net>, "Keith Busch" <kbusch@kernel.org>,
 "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni" <kch@nvidia.com>,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, "Eric Dumazet" <edumazet@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org,
 linux-security-module@vger.kernel.org, "Paul Moore" <paul@paul-moore.com>,
 "Hannes Reinecke" <hare@kernel.org>
Message-Id: <a16d3966-9329-4b87-bfa9-300f8a9f2b31@app.fastmail.com>
In-Reply-To: <20261219082257.1864d693@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261219082257.1864d693@kernel.org>
Subject: Re: [PATCH net-next v4 00/10] Deliver TLS session tags to upper-layer
 consumers (NFSD)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, Dec 19, 2026, at 11:22 AM, Jakub Kicinski wrote:
> On Fri, 11 Dec 2026 09:48:01 -0500 Chuck Lever wrote:
>> NFSD controls remote access to its exports today by IP address and
>> hostname. Neither of these are cryptographically secure. For
>> instance, a MitM can replace the response to a server's plaintext
>> DNS query. As a result, a malicious NFS client can pretend to be a
>> client whose hostname matches one that has access to exports it
>> would otherwise be denied access to.
>
> Hi! Sorry for the delay, I went on a long vacation shortly after
> responding to v1. Came back this week and didn't get to this in
> time. Now it's a bit late, Linus may be displeased to see extra 
> lib/ code and uAPI that never hit linux-next.
>
> I kicked off the AI review (was gated by YNL bug):
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org
> We fixed the YNL problem so hopefully next time it will just run.
>
> Let's revisit / repost after new year, please

No worries! But do let me know if you'd like some of the other
suggested improvements like specifying the exact character set
for the tags, or the tlshd documentation changes.

-- 
Chuck Lever

