Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7887606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 21:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AYCBdoXJ;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=by+5eXTf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=; b=AYCBdoXJyDE9QA
	/uorjetB8XCBNLKnP1akr8+3IvhOfwmHgq0TI+fi4Uf881oIgdZOtlp2gvOjKB5md9qMftnjLeQcO
	xHi91U3eQWNIAs0EZtSTJGaukl2wMtdqbOD2YehMZ5w1HeyaFFLE1J6HO/mKsrLMJKKp4K5N/parD
	AbkrjMSqUehcaR54hZF/+qUU6kf5Lm2LiN+OZ7Xb2uAiFd6uibWV+TbQdMdWCmvhZPGvXuAyw5wet
	zyu1ll0Ns7HgrpJkIM3Xnl3GTAZmq+h6j4ydat/qbWsriX9io2OD9EfwLogktZtg2ENO/ihQAWwOb
	Kd+QYI2S7gg68Gqzi0dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9A3-00000005uBm-3uoZ;
	Mon, 30 Nov 2026 21:43:47 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY99z-00000005uAg-1Rtk
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 21:43:47 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5281841a12.0
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 13:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075022; x=1796679822; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=by+5eXTfS4FJLZQZyEXV9tpKUOavdDn3cFX4gC/GVyKmy2CwFP8UlWmr9dFxRXNm4G
         gewsNZ9KGDB970x/TetHI7DtEWpAjHbsIvTvoRk2cvpAoDBNlt4N04/oCFYJjLtp5No0
         rr/uj0IXAmPpeiwJCmljLNWAwdy3/qCqDLo5ZFW5FHYak1rjlikTTrCTPY0KfQhZpPjJ
         YXOt46g4iTrsSsPbadj7pjSCuIoVFShAmo/MJm0tpzHWU1SYISafZrdz81kq0UsH39Kw
         8Efw03RttAyh9berVWT8+IXiLwc9L6/NIsyKHGK5ODLEbOHX6TIBiS46v4ki3UVEwdix
         CXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075022; x=1796679822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5gn4D6mDrf4McCVbRLt49cvFs7JF0OHG0ScCgrnotA=;
        b=slU3aFX1nAN+BtGH8uoxwzRp4R5OtNGjT1DdC3TcvDl57Wt762RWSW8ReBRWS4sDX0
         ofN2k5xm1ELAjr2M4byDP95ursKNKsu3yhwlR6HfvDlka9szNJ6vGueAlJRGFZHIBvkb
         g1U00Zit2kwVIcwOdqDNTvU21QmvjJI37gqEa7qHp2WQdIZIaZFOfyUvg9Wy0WDs8pzz
         LZXMiDJZiXMUAQvgP8k+MawEH09aGKfAzOmZEaa5EqYKmW/kckmoQha8r6yCLgpNj9u7
         w9f1XExsMYB0t+LTmqSQOtIp8lPZ+47LOWwmdGsSwQTSQ+2xcgZmapSphOSPdKqkwI+c
         t8FA==
X-Forwarded-Encrypted: i=1; AL+hErFFqwzXvTpTNmy2/jpLC7TKT+Uhjo8eiC7vMlzfaxqTMkIx91o+c5V4XbMXVqPmTE80cv9sr0hvy12B@lists.infradead.org
X-Gm-Message-State: APuU4Z8rOIu/xKy5MjgsAWEhECDsR/K9jvyEHylR+BxF1QdojfrlBprL
	B6VKcJsOZzgSBc0qeIqV1bGUQ2XIU6/SsPRms3EkszzDglypr+QInYvJMhkdCuY6npA=
X-Gm-Gg: AZFdTZfHHaf+3W1LOalsYFwUqfyWsIEMCP6TKbsE8UnraDekKzRhnKirDqzEZe9Jxv7
	Azm7agiUEwl8pvnkhXYQsFvLkLML9qfBCiEh2A/+RcURPbX2B+Pa0I/eS9VpFTlpjrPf89pvRnj
	TJpvq08jgzlOXTJvD374QAMiirw5kSDWV/2DNOYQUNn1/CajOsmsuiZOVEh4v+ZMpimbQSNMmnX
	s0Yg6Sjcp+MEMvwsRpK5jSbq4B9nGBuwbEMEdjnjjkFw303e12Rx5b6BdCUJGiju8uS+mT7VtLa
	nQJYXMTQF5F8s9MC8QBzeaZOS2pO7/4Pdr+CfkceQhxctgGX7vs5y0DM42DK/lCUILhEPDfXfQb
	vmPukK2cbf11x7s8S95i/edJBtyA0jeMEHd3tQpKEm1oJ1pjASUIeYLFbfkDLOiFiiBNYwk1+/X
	ErdjPwi+e+IfJSwZizzV/Ti0xo5ZC92656RhLhDoC5hWgxwDW72/TFmHLPk4Dvo1m8aBSpnO8Hb
	hlNZVIp0rHmpbpD7h1G33WJoGfQN4zSVcD3qdLROi6lcF46zMUj3Ue9QDRo0xOTQDgBl0GeCozu
	+7LA1WPv//WKIZMuhwO+Jkpz2zsz3HNhb4fmXsLtB2u+QjX9dJ8j3GXv7/+U+yX5CTJh45bsSkI
	r0uKS5aNxKJJfLWYevj0QxVfZG0BDPmtnNEOfIFeMec21mfUU
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr30300853a91.34.1796075022474;
        Mon, 30 Nov 2026 13:43:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm57072626a91.12.2026.11.30.13.43.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:43:41 -0800 (PST)
Message-ID: <d6218363-8e67-4c85-8572-c86c381a005e@kernel.dk>
Date: Mon, 30 Nov 2026 14:43:40 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
To: Keith Busch <kbusch@kernel.org>, Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Daniel Wagner <dwagner@suse.de>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Ming Lei <ming.lei@redhat.com>,
 Surabhi Gogte <sgogte@purestorage.com>, Hannes Reinecke <hare@kernel.org>,
 Nilay Shroff <nilay@linux.ibm.com>, Frederic Weisbecker
 <frederic@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Maurizio Lombardi <mlombard@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
 <a979c78b-40f9-4777-b76f-fb257120a93c@flourine.local>
 <DMZZ2434KSYI.25CV1W4LPLQ6@arkamax.eu>
 <DN8TOFOLBW82.259HLJERIO93K@arkamax.eu> <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw3tBbU0s7e65Jpr@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_134343_396931_90C88A29 
X-CRM114-Status: GOOD (  11.92  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 2:39 PM, Keith Busch wrote:
> On Mon, Nov 30, 2026 at 09:20:00PM +0100, Maurizio Lombardi wrote:
>> On Fri Nov 20, 2026 at 11:38 AM CET, Maurizio Lombardi wrote:
>>> On Thu Nov 12, 2026 at 10:09 AM CET, Daniel Wagner wrote:
>>>>
>>>> Keith, Jens: any chance to get this one picked up?
>>>
>>> Hello, gentle ping: any reason why this has not been picked up yet?
>>
>> Keith? Could you pick up this patch please?
> 
> This is a block patch, so that's Jens' territory.

I picked it up just now.

-- 
Jens Axboe


