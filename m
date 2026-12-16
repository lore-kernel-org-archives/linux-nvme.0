Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0B8606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eD5VtGQY;
	dkim=pass (2048-bit key, unprotected) header.d=benboeckel.net header.i=@benboeckel.net header.a=rsa-sha256 header.s=fm3 header.b=JEx6atHQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ypBVza2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T6m794GeqzMRPfTXHzyRYHAddEq3byD6/ajoeOzMPWo=; b=eD5VtGQYAlCVJ0YNZG7FYdVAyB
	slLYXwgFEfUOaJRbjTiRb/iciCyMX6Ya1vaZ244pvKkg7YdkvV+SxxSaO7ea5ZF5+OFo7F85stnOT
	t2xbwxJrgZzHaFd2z4FOnACs7rXrcARU7u6WO1YUy1mCnhUb+qGIDwPmATOljAXHXXkXLp1imWVtl
	dMhdk2lcD/T6yNQAdaGuuOuaysCQpCQ0N+wTDaVkY7wMFoHcRCyLzPc8S2XjjL42a+e6HmVyQvKDN
	u11qaCJXcXjLaKuHi2Fw8Ru+Rx8ZK8JeW9k9R+ZLVZNl1f0ZQG2DVhVJYOrbAheItz5DzO49iXiZ5
	XoIYrrbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpBw-0000000DtN0-20kL;
	Wed, 16 Dec 2026 13:37:12 +0000
Received: from fhigh-a4-smtp.messagingengine.com ([103.168.172.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpBs-0000000DtLo-2ssM
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:37:10 +0000
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6C7DC14001EA
	for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 08:37:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 16 Dec 2026 08:37:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=benboeckel.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1797428224;
	 x=1797514624; bh=T6m794GeqzMRPfTXHzyRYHAddEq3byD6/ajoeOzMPWo=; b=
	JEx6atHQINEJdUQqiImuUXirWYI+T6A4UZEGcON8XvN6INSligvm3mUB5J8HZzEM
	I45SnfMqqTQJQa7nyXPlv1jSKK26NVQ9vVYMhVsljU/rviC+4L+3MLd2n4X9hGqO
	foLzPL9AOEbviNa+t72y5w4tCrUhQoD2PWbEnifXOZqFpNOHLPxxq9Wn0T8IA8er
	vFm+8O+QSBzD3X3h8i0+nJh40fIt20Ix7qL2l7R4T7Vm+Icdqm+GRmifoy+Nf+lU
	0aRIMu/IcA1oIB2/2xRQrIiDf9jJbEaBfyglQtQ6FU5XcElgu7wr6X/iAjDiPrPv
	xUzNh6Y5PAy59gdFkkxqaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797428224; x=1797514624; bh=T6m794GeqzMRPfTXHzyRYHAddEq3
	byD6/ajoeOzMPWo=; b=ypBVza2z1ePNdkc0OfxsUe8fcAapIECkWrTR6LWMGD1s
	TlUELFUAwOIFPdoYVufGAIjYZP1HZySZXROaxr8J2cUBAep9beRqNdlnEMT21n/3
	wMYoRa2HbL8IB3okpr5crpBwb+3AtO31x689Er3uemQQp3wODQdyMW7L4TJ0Aw2s
	1uBpCUEBG0aNRp0Uug5eyv32TVrg0CtuWNWMlqynoObCd662SACHwqEpHLJBPQC6
	bYp02sY99J6nS+Q78jy5mdawFiceryaz83XZ2RcRGF1dfjkgayn12vImNyGVf3E8
	Nb8JmyI5p81qCIGCx+jikqCl+GYn3eDD+0YOma/Z5w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=benboeckel.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428224; d=benboeckel.net;
	mf=PG1lQGJlbmJvZWNrZWwubmV0Pg==;
	rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:ZZQBqUTeJ//byClVxRDWQCEXGzzveIb1Dcnz/6AFuNW3003
	7lJ8e+6CPByrNajzK1npOuQcCW55K/LgqWLXBKtaw3kXndRabx+xdJPj+eac6qZU
	9dPOSsmRkGNK3yHQZnZgWTozpdekI8YhzIeViPOTrvX+gqgCGWITgmvm3Rs7xWxI
	ZdxQlq0oHDXW3wsshJge+sgaGj0PZ0vcX9jIUvxMCY+bcBGaZnIEkS2eXU6tGwQF
	JCdLWjH/tW1L76l1eQDdEyegA5Yvxigk+keEHmegKJUIMyLlddI6OqQ0Qr9A6ecn
	ol9rRdmt7tSixbetvJ2jkCN1b1A2qQS/ANXXIcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to,user-agent;
Message-Instance: m=1; h=sha256:Wn8E7FDCexQ4azqmn3i4Qr15ytU+p9SGYWqMZHQQugw=:CPCb9MF01VXYGICllHY7vk9ExmENf6M/W9jQg1fTKpI=;
X-ME-Sender: <xms:_5MiayvBg_fh6Jo-42krBtyidgSa5ipGF-UVgb4J3gyKmZwFO_FD1g>
    <xme:_5Mia13LvHN2OSTBgzJ1ry99psnlngaQx-7O7YeMZxJGGiF_pk5NmTAz-HEyDHm7-
    EE15DltrWYbfgNzEf1VZwy8hievinPPi_1HA_3re_bOCvnRXBtowTtgKg>
X-ME-Received: <xmr:_5Mia5zdP4HA45eXoV3XRirEvAiQOoO-O_78Oge5pbsdcifcrtnX3Ia4_w>
X-ME-Proxy-Cause: dmFkZTEvELWZDRx8sweyYU0ItI2DTDK6z/qgop1Fmt/zb1RZkVX+qt5S5hYzzYtVbGLVS6
    f405KkX9PliHnIHxbjMqrMEhWhBc+PlSlBRLsELCDgGcOUSmdM7YbKGd7fdZE47z3HKCF7
    VGbNNcvZUcKZyvnByJgz+j2+ObEKkKFXun+4FhE41JSZmYr8XB4NrfwewlPKdrQrQJNuLK
    Xb+dbJZnm/Io21rwjgFOFBAb8j09SvJ+iWjyxXP4iBwlj7wGxGVRjVv26Qm8QFBJIcle7y
    hY+qqlhsk3Mm9CJbI2aWIoAk7Oa6b22aX3sJejI4yZzxwSB93s+7nEYIWBzQiahpVX5jav
    ruAVGO61H+RRMgBeALIcahSRWUnxBGede91Zoxo1A0UD5KEdng8eY33B7BplyugEh+V5Nx
    gA2K1i/0rblGRcNN3jfXZG8reTOO3sBV26izrYbe6HurCy7RBuLb7KUsPFylt8UY3F0rtj
    HePtuADLilT6xzdmbhgDA9F2cqKAS2BWNP2+KZY3vZ3Q6ujllge1yFUMiZ+kPBgh2f8Y6C
    isFtG83EpH7CZW5fZdIcEFbKQH2vh7mKSsecyuFhiC/sRJEcMg3HHjWII9s7QwVuxToeko
    VIMYsFl9Vo0ayQneeQOoirN9zme2k3RAIF+qhxIgVgbXhAikpu9SNi0yIdIg
X-ME-Proxy: <xmx:_5MiawUad72KEJMXGw14-O2jaS9CtpDoDB1HWtNd2-kObKHNVElTTg>
    <xmx:_5Mia7CzfAlcwtRUmFD3aLqBEGZuDOzfpSGbImmdGvpHfcmzo_PJRQ>
    <xmx:_5Miax5W1yPHkGQnI2gn9Yfe6b9457dWNB8wcNdAuQ4yhm4Djy8gPA>
    <xmx:_5Mia3uscKAFNKGXO6ZRmnsmUe4NXb6d4OXBUJWLNC_3SlEEOsKJng>
    <xmx:AJQia_7fxTfxkXfqOqeMo3nt2EvbMTc7hRl8knUuTeorYI_BeNRwFfE9>
Feedback-ID: iffc1478b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 08:37:03 -0500 (EST)
Date: Wed, 16 Dec 2026 08:37:00 -0500
From: Ben Boeckel <me@benboeckel.net>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
Message-ID: <ayKT_NCVXxqha0_5@rotor.lan>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053708_974981_223A863E 
X-CRM114-Status: GOOD (  17.34  )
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
Reply-To: list.lkml.keyrings@me.benboeckel.net
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 13:04:04 +0100, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  Documentation/security/keys/core.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -1306,7 +1306,7 @@ payload contents" for more information.
>  
>   *  To check the validity of a key, this function can be called::
>  
> -	int validate_key(struct key *key);
> +	int key_validate(struct key *key);
>  
>      This checks that the key in question hasn't expired or and hasn't been
>      revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will

It seems my prior review tag was dropped or missed:

Reviewed-by: Ben Boeckel <mathstuf@gmail.com>

--Ben

