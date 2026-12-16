Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485A7606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 14:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GDJGEVWq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPunW76v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=; b=GDJGEVWqDFPbw6
	5uHjaZ+PVXNARdvAglkAmUY8J62oKvrRNVVnfTlqhgjKfxeRVurY1ukYqxxcFqgDSQfF5cYBxz2Tp
	2N4fjZSm0UjkxvEP/CkXuf0vcKwYdKbFqkyUBjQSZ35MT+TX2H3LGwfSk8lZ107uirqdwRpNtihVn
	QLhG9r0TdBCBsNQ+bhEtt6ZJ94aOLCukukFVboftwN/jK6dJKeW206Q3sBg3wxRi1ApccKpWXy8+L
	mZZXpojr3cw1vAnhSd/OOvX06/uu5b7GtzFVHtjqtG+4Qu0IqikzFNgMSkwkPIEZkPf+g9x+wk5l8
	LDc2Hsg51dBd6iv9go0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqK8-0000000E5FK-1UVw;
	Wed, 16 Dec 2026 14:49:44 +0000
Received: from mail-qk2-x02.google.com ([2607:f8b0:4864:34::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqK2-0000000E5AG-2EcG
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 14:49:41 +0000
Received: by mail-qk2-x02.google.com with SMTP id d75a77b69052e-55dca649a63so10698091cf.1
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 06:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432577; x=1798037377; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=VPunW76vRPP1BV00mLugj7SLiWMsteEP8B19UWos+cb1l9QpRF+IT7ZXIBJZa7bcUj
         paixP2rtemo6w9aVgm4DXIiugCk5Qy1YxcOFTuDIcRqbA0w1VozhlzbmLfkUSZfEnPex
         H+Ae9w3S/jGHZL78UhVWy/CQiQ6wday0nalLtGUoKL2/QRqOQpQuvNLI2QgunARjHLKV
         53ZcXfospEbZ7ABsS/si8+RtZD5cavHN11zZtyBBJNNtg4t5M92r6Y0Yl/vYHNeG5dAh
         66VN0FL0NMCirQg0BoaQWELKN/KiZ6Nm90J+00B6fh/ulbv+OE/6h7KgzgM/xc3/N6vR
         CFNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432577; x=1798037377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=scd5+tb7XLK7nFi7rlZCL+Xiby38v7eqvpuUIsIr87EcPP+PR40MD8St+QNWH8D5yM
         rALn5+T8qugOej2p5HQxRj+370W+MOw5xHBTXN59FZf8MQpmboCszEbQgsyZrrT86W3m
         3HdDL1ZY4uLHMP3y0ABVYM4R4pHxma80K3eKtY7gIBAnGEBU9popNcxwL6jwcT0Ce3Sf
         mw2LgGY1oEN1jankw3I5Or1cerBh5bUnmCIDF9q1qCjtdyBpHrvbA0n8uJdYKFMtD6qa
         O2j21WwGpk5bZghL6c+tAtv4Z6O0m3JdGii1cTsWE/7zPNjV5kZL3WFH6uJWBoEsC37u
         Jyng==
X-Gm-Message-State: AB4q+uFYjKHHOprfkMGSk7yMvTD3lkI43we3ulo4VokZOreryo/pflZq
	iLAydqqulT0Smz80eEuX9hkYLjTDcDTBATFGtqbCtCa/1WXJNqilxVRw
X-Gm-Gg: AZFdTZdDnB8B7LIzOMgySEHqyNoThDtY1NXBkVca1twkcXNXD/3LVExEZFjtDXJcLsf
	Dyly/zh+udHJcVdSdSaoLoZBUKhrjRR84S+a/dCE/w2Ihp4wmd6AS1rGTO9fxDFusl6sgJ3g4ox
	eJwEqX6cYubMOqprd7h55146Bcu09n1F2t66E0yVJ/PeZfWQ+FRh/YKzf6IGuiakCzqd6TbhayW
	ud0ZMh3cW5VqtWmFWgtN2W7SY88CshvXj4wcg7y/ziTrWqvTLXOaAF0Z+DoEDI48I6NIshuqMTD
	agt8n8MmYFRVxQgwvU2p/nS7jYXZga3+ucbDW/CfZv/NtAvJ4Rn7IFCfkJHkgcCZknL+f8u5VNu
	zjl0Owf6rN69Lrr5WRI+77CO8WJU6PO3R5r2ujSxk3QDPkBtnPjsc6Xm8+hO+IUSGSzh/bd6EWZ
	iQlhnUYUCbozABg0eYpghSBYrj72msw4Hd7Xw6k/agyVtmotYu4ep/0S31wJmyDnUlSSE12+6SS
	A2I261gaunQNSAJpC9Kw0IxgdTNz/9xTeSd9sEYL/6YAcROpENPQqFfwM4ASINPmSztvreNjXqV
	moFXDhS3YWgS3mMFAYvw3LrfZ8SX1GmXunJMqqg9/ZsrQSG3N8NrzILx4w==
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr54118761cf.28.1797432577022;
        Wed, 16 Dec 2026 06:49:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm20550361cf.5.2026.12.16.06.49.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:49:36 -0800 (PST)
Message-ID: <88fbfe02-9089-4bc4-a811-cb62c9cdcbc4@gmail.com>
Date: Wed, 16 Dec 2026 09:49:35 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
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
 <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064938_687415_684A26EF 
X-CRM114-Status: UNSURE (   9.65  )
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
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as argument on the command line as
> raw data.

Nit: this is a function argument, not the command line.

Otherwise looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

