Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35085606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 14:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yc9TuH8z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qf4w4spg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=; b=yc9TuH8ztIUub+
	RNyKTCIvi7nt28Vi0Yvg/jb3yGHoiv3pGmUNKxBgvB05414zmWo4GcxJzdEn45EDOKuowMlGZjesr
	jfPy5CjvIzvnDOXs+9K59PUj3o6CA7dnV2nGbILCqBXz0PrfVWHApu4wL/UVuxqcJ+bnBMTdNfTGq
	GqjMijcvg88b18VwErpAPjELOAra93L2GvdKX6S9CMOjm1Gywp0rxUHC2ZenX8DFcrCGx/KV0JkZ+
	OvYRPx/5thp5ITQJOuaVlOi1sdVcepzBs9eNz+NsCC+D2Bhjfhkmfpgr/1JYAnSngSIU8cLAbfyGR
	eBud0yyIye7fVmwSpOyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqM2-0000000E67D-3aFB;
	Wed, 16 Dec 2026 14:51:42 +0000
Received: from mail-qv2-x0b.google.com ([2607:f8b0:4864:33::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqLy-0000000E65p-2uU1
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 14:51:41 +0000
Received: by mail-qv2-x0b.google.com with SMTP id 6a1803df08f44-91f125eff63so8322766d6.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 06:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432697; x=1798037497; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=Qf4w4spgQ1hCZdA3gM/+6Z5ctE6e5rKOTQoAvGJtYkIktl0dAEVlKP6L3iyvAduEuO
         dTxS0smbmWsKBwg/XahaWNrOkIMLUlP4QwX2+9EiqXMz2m7bCRBewskyDlfCnnxailnn
         O9U/8oKkjIp6TH2OPnlpaGOMpKpEQgBwtft2ouiD8teNp6jA6VUpQp660wESUOl7ZeGy
         8oeC3WxUsPhcpcOn211sJwzcBSiOmX+1ujPmJachiZtEwM4PvJ8V0/IxAR7ETF8SOvME
         z3UpdTqvwZ1yHDFP1oJtmAWPZ9wa728Zvf4LIwCzwvyrL9ZCRoGVVbMqts8ySKJugYuM
         eHPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432697; x=1798037497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=ePSi8aWvUgC9qaA5AZJiebkiwiBaDIHmIICUfdtedG+xAP9//L+VS+SB+lY7O9k0rg
         KC18yYmw/mET3zG1HZ4rXdQgJ/IU+Bc7nTAAM30cmPkxQTRtQGpa29TzSuIcLrxV/VKT
         dZpSk+z42rb8jDoJYQjRtWJTZjc23UoqzRf7JDAVhes459MOeCJDHnR855HYoyY4qP+c
         ehBYUF0Dca9So+IcJQCcDCJcGNTVIx4i4bh1+qRojOUzT7umCAjebJzR+LARyhyPcn90
         PjMrAD36mwZOq9M69+4BpfKZfeHAztlcDrWlfP7BhJjOKERSN+scGTwGPoyt1wx3P1ug
         zelQ==
X-Gm-Message-State: AB4q+uEpcL/3xVbybnAo52a3hDpoDkslrlt1YlT/NRKsVFE0LQLrrKVZ
	P07+a6SVz3blHkugEGDXdGbz+m1Cxa+dxWnc0c/MGCsgUsfXcN2kNmHI
X-Gm-Gg: AZFdTZdC/pFcch0VWSnkzmuqrHYrK9PIoXBrkttH2hhZ8r/t2H3Pk57FBpwxys25Xxb
	qrlGvxg4MEc2gdpUJDQdhrtr5h0V6DB+2YjbfvrfDf6JVULMY+2ihyXsuoZBGOx7Ybht810gwJC
	5aCLsg6ciu8NNWXj/DVqx13mxNKclVouo2bv/NT784YRQuL8BqaqVzG5FtT5k7UDQsRsJA6XJpo
	LmNfdolLzOO0DJNAExoGUgt54FpWCLfOL6sborR0WiTLu/rIVY/Xu/98yDZL/dnXpGyUcjjsDjz
	2jYngvjARxyKwibHfugecHdet4nOXEXHC9tGX0TIWJ74Cm07Qcf57UYtCR5mzUdFWcbA6Def6Wr
	fJm5Sab3Bg4lKt73wYZcQQTqf6mFr8t1+S4XTRD4QZcDpRluTjU/i7xX10segf2fRM0bHgoE1q3
	+7sg2goKzigp+UR0+ZMgy3KRXJA3Bnzzwa7vya07CplnkACcrEjIGba9gLUFyznBb8eC2cYbsOq
	HzPXkt9KLlUNYPzdY/NV61tCyx4ub0pGk6fS30uSZQg+DDED9CBij2tsxbx/YUqYhhYNsfcreYV
	fuUJar0T2KEp/mW0vGrZds79rWi0aXBFPZqusEQadD7QgaqXv91yoaIHAxTDUvxdaj/KLY67r/i
	ZPtA=
X-Received: by 2002:a05:620a:28c7:b0:94c:96cb:96e1 with SMTP id af79cd13be357-94d45a26bb2mr526565585a.10.1797432697459;
        Wed, 16 Dec 2026 06:51:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm195324785a.22.2026.12.16.06.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:51:36 -0800 (PST)
Message-ID: <828e1a80-ef34-4575-9649-8527101c683f@gmail.com>
Date: Wed, 16 Dec 2026 09:51:35 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065139_337191_A8F81A48 
X-CRM114-Status: UNSURE (   7.12  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 07:04, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.

Looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

