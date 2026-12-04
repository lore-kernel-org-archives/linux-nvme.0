Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B27606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 17:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pg81vMOF;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=JkjmGO1N;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sOTb6N+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwPIWEAtjQA=; b=Pg81vMOF04kFpt8EY5BbamFgSS
	q38p+FfwiMeRYPL45OMYmDhbVAOtLjXpODXaXckVcUDW9rSPDM9FXmbq4g3tQ8BtqX5D5bXSSPVhP
	NYpkTYNNG4nlKJ3P5FT0UUd/sHsZD2sr68gg2Q7wGwuZcHADdHW9Tj7ueO9frVwweySDDkOROo70r
	bQBu7mxOsT2uyxjWy5SYtugAnNs0m6Hz6eKdRG20c/zuAapl02pXdFuW9EXVKFIBmSWib4UHZOJ5Z
	LgnSSx0gmgpGiBUaph+1I5W4Meumc3uU1/Nux08dCIfZItr4eGUemtHEzlr5kNWEY7nbRNT9YrGqM
	jFznA9gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWwY-000000012p7-41sF;
	Fri, 04 Dec 2026 17:19:34 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWwL-000000012lV-24Vi
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 17:19:33 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.phl.internal (Postfix) with ESMTP id 5738E13801BC
	for <linux-nvme@lists.infradead.org>; Fri,  4 Dec 2026 12:19:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 12:19:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796404753; x=
	1796411953; bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwPIWEAtjQA=; b=J
	kjmGO1NkXzDs7Dajlrv3ZKSGWiWHKB0Dt9BJD8kft73POgbagW3ufuQxmg95DuqA
	t1Wo/xhdxlke1IrYxkcdEAQWF1BQ1DhO8mVgwJQkbt5eMvCoMXRrEaxDFxQx27ge
	uNlSMwoh2c9dIgpcJSeConTZ/RxvoRQDNeothbDbCfQLYBPcCNEM1aaDxqaMAWfl
	zrTcKA0xo1ogWNJpjXIl/sBhDVckF487L0NE5fEa+jEiiwuMKcx3si2Ps8LXQrjs
	lUJqCGjdl3sG9SL8hR/St4h5Oe6RnMR7g8+CvGl2P1+o3M5LFk32nZsNxFqXLIsM
	aOgRMeVYB3GWkt/yonpWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796404753; x=1796411953; bh=JzfNV91ALuuVStAIoRd+BaBwUbslBxOJgwP
	IWEAtjQA=; b=sOTb6N+WqeewS0gIfaLKa+50/LRi3cqBS7Slfp4C+pL/d1L1/V0
	SJ1e9EYGJA17DUk7rr2dlbZ8qsjKYWjytKR/SVGi0/CqYkU2I8p7SXJz2ZOMYdGC
	iHoIN0PS6NHVTspH0idVvxo63eK5CkNXbOSgt3EVDguLtjsl8Kjs8pUkhShh8Fir
	oLW+ozO5kw7WHgcuz9a07oGWCBOuL1p8oL6/z7Aszx5SXFfi4udvtn9oAC0gr/dw
	FhOR0/OdKls9ia/OV7XOhFxJK1B0diPFFIQSRPVIfmnzxFTkonth67QzUi0qAZ3J
	/wosaFaMUBlTFYSKlmzc7dMuSHRj8uxwU9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404753; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm2:rsa-sha256:wJegiXZVCrAI1QXXc8OJYcg4RyFdQJ01ch4N86JCIDUjuWK
	N1foIyf0w1VELKD5m50b5qmOYPz068zGVL0A7agl48cTqfzwuPPN8FfliTtIWjKb
	XgTjkwqmh0C35k5ddW98d4L0KSQAWyad1EbwB3+I1+4QemMxCtmuJGMDYRoyxQwp
	jVnhhlQ7SFi44/AxUU1f93d1MIFnq1AGEYMXo+tvF+P/QkuPzbNvYk1mbUZ7210A
	Ue+bxHbc+fKjpaH/2M/TxAY8fzTTKc2VkuDGdXpxbCUPjVbL38fAdQVAM7z0H5mo
	qJA8lMQqFmITUTzu8upkCgVR7IJEO6S5f0u/oJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fnwxAIGxlspIdO/jpzGC3X0DH/aL7bbLHKmeIcoiL0A=:tK7APolDXrt/Nfs0X63mhdvGO7UADvlliXyvqBLa9ZY=;
X-ME-Sender: <xms:EPYSa1cYKhkfLF2P6HYDYRv9cUi8E3emzpQ3LllQt7Sm9Igv_DllKA>
    <xme:EPYSa02Ox4DFxJP266PqFUXGOb1APGP5UGAV_j82TbbhMJCF7PBzcLHuWQncYd_Q2
    0DpxZPN0uA_A8v5sSHRnjWEM08u-H6qm9Jz45j8SEFUA0d5z1edrAbB>
X-ME-Received: <xmr:EPYSaymqjnpzT48S9abunIKMDgLKP7x7Buoc-TATBLgeT0hjliKdJ2u4HVw>
X-ME-Proxy-Cause: dmFkZTFTVyNDa4yyRSewiFE2SdZx8ag7hF/uIVmQQ/6MgN50kpFYUPusgo9veGn2F2ECjF
    QaGl80kV5vYY8qNLtFNcOWxIWfb56XwFbJ9zIKXwdkuWks2M5nTSUVbkNtCMXzKDs5qBWn
    ToItBKCSVOmSOZBPp2/OLLqFydZ2OGu0F7WHwj4eQrmUNrNuhy2bjYvzr5C1XtKIVbOF2Y
    0Xs3ixIA5RLHGWZe3UmpSV2ypitdnx3aDnClP2D6jgOvoeLKcpdXfybpnEToom229HkjDi
    zHsno4rsQBsgzKv1BTx+3ER/mt/h7IImpMN+wUc7oH3bpb1UwqaGssEiVylVjXamGz9RMQ
    P6D0DDg3uIgWfvcXoo1RnwGKsJClfesAT8sJ1rAE0SDnkA1S6RdtuRLUkC0iuaK2ggxhGd
    36Cqs41iCC5g2wR6M5c3QJmen4W1G7jik7p7w8E/hUPyLmu1qwaUz1p6KffQg+0bxkBpKJ
    pwD+J/xeSAfipKZCO34gxbAC6lMx43xE7raI51E9C1XGN7JgS7qn6RdZeKeUuErCW3gxsw
    tXQPhXYFs2wyYeETI3eJHOix9CEAutG+X8765TSZMzghhNK52asZLXTTJHnxkw64oN9uy2
    OwSwhhE8sbLeUHeJlX8uUhVkfkL8PoJzx33jswGqBhPUZ9+MalpYIpATHJAA
X-ME-Proxy: <xmx:EPYSa1bwfI2wp5Ir2EdgOfFoxv5ma7J2UIGCMEiQw61SDCz5mQiaNQ>
    <xmx:EPYSawo1Ym_2oFVDytxG6c5rdkpoP9HxCdiTCLXSkMSh4ia6d21h2g>
    <xmx:EPYSa7iEADziemUVF5O0zhplMU6qyTpQcmaQ63b4gG0hGZ-dWCL0gw>
    <xmx:EPYSayzjQUXZG3unSfLWToE6AngpRIkv7lYmt1thDeAvn1bB1nYhPw>
    <xmx:EfYSa7p5YtRv92qDZa5Zvfmpf7t9QipISEuvQlV6ysxNuj4tHDN3732g>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:19:11 -0500 (EST)
Date: Fri, 4 Dec 2026 18:19:09 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	linux-nvme@lists.infradead.org,
	Alistair Francis <alistair.francis@wdc.com>,
	Martin Belanger <martin.belanger@dell.com>,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
Message-ID: <axL2DV43klkpbqiY@krikkit>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit>
 <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit>
 <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091927_081399_92FC9D89 
X-CRM114-Status: GOOD (  15.02  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026-12-02, 10:37:16 -0500, Martin Belanger wrote:
[...]
> kTLS gives three record layer services to net/handshake.
> net/handshake registers for them on the socket when the handshake
> completes:
> 
> 1. kTLS shows each received handshake record to net/handshake.
>    net/handshake consumes a KeyUpdate. Any other handshake message
>    goes to the consumer as today.
> 2. Before the next data record, kTLS sends a KeyUpdate from
>    net/handshake, with the current key. kTLS does this when a reply is
>    pending (net/handshake set this flag when it processed the received
>    KeyUpdate) or when rec_seq reaches a limit that net/handshake set.
>    Both are plain checks in kTLS: there is no call into net/handshake
>    for each record.
> 3. At a record boundary, kTLS installs the next key that net/handshake
>    derives, through tls_set_sw_offload(), the same path as your
>    rekey. The sequence number restarts at 0.

I'm struggling to parse this and see what hooks into what.

> kTLS has no secrets, no HKDF and no KeyUpdate logic. As in v6, this is
> for the software path only.
> 
> I have a working prototype. kTLS gets about 210 lines of code, instead
> of about 400 in v6. net/handshake gets about 230.

I wonder how you still get 200 lines in net/tls, since socket options
and key computation were a very large chunk of those 400 lines.

-- 
Sabrina

