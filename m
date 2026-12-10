Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA24606A32D
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 16:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bAUimZAL;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ch+y5yzm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UcF7s95DjJ4f+5jwe8XxwDfgT+m+Id3Ibo+zxemqYGc=; b=bAUimZALHP6XVS
	AsHb5K8d8kMPIchcVrPUep1HTz2c0qDn+CV+ttMTMCj+TDKM3FRQ397kIuSaUagg3pvuCpdFO+ah8
	nLibrRBwEW64SptnJHt/sbtZ4i9phKQ0fe3CW90QB12OGeE0JNchHDWS6ht5lijzOtP20n05VQpnA
	6C1bZzSiFOYyoWjFiuSPTHZY58NxF4QLtKTZMAo7p4NGimoVraAIO1N3vE+FLkYwyBtkC8n/QY09M
	muO4NzNV8X4gDALBFsHEjpt2NRXK0gM183JvxonQem/SkrRQRbduxzlyUF/nDFwi6cZyJ9uFhRyyC
	7MQsKkuA0ZJUdYJel0HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbguG-0000000Fw7Y-1SfL;
	Thu, 10 Dec 2026 16:22:08 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbguB-0000000Fw5C-0Xvb
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 16:22:06 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so62223c88.1
        for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 08:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796919721; x=1797524521; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcF7s95DjJ4f+5jwe8XxwDfgT+m+Id3Ibo+zxemqYGc=;
        b=Ch+y5yzmDr+u69suvQzOYZvlMK2ugdoJbEGECUUQOPs42OjWnap+uTTEXrF1hXxPxO
         RVyoTlBaql1HMLF7yxpm2XHFEgZHm97Am1/mSF8rTUMztuIy+F2llJdLQM98s4v+ZpTT
         m6gp080xcQ51X2TqakqTQqRtNEpl/TveZJ41q2oQv9OboUrsTxUXO371JQeBu+AF7XYf
         jqlQUX9yRkCIWK2xfcEmQAv97LYxUH8IhtS0KR2MOKvxDgET/5x7YyIJu9oNQoyHB/MB
         d3476kFQccj26G7dts21LVc2T9Z0suF9e3OXTVEMgZT/fo/0d5/o9Te0xnF6qysgxy7l
         L93g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919721; x=1797524521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcF7s95DjJ4f+5jwe8XxwDfgT+m+Id3Ibo+zxemqYGc=;
        b=dVO7/KxIlD/NmmzjWB2AmMqEiet1Uwrq4Rv1faRDON5NquucXsyTxXoPjz90BNsS22
         Z64a6HHCnErsBi5ddIVnZTlyKtxKaowfA1BY/3Hhrj6xJaio/U+3GTspAybTNyU/JB3h
         qJKfElW3Z0PeCr86mWFHCyJBQh+7UCHI/LPfFdkc4jD63Udsq45JNuH8595+QtRA/vJn
         E/NyLhLWQW2OOI30u1G4IKIOJumytv+kpS3vn0EuMgFzNuUrhMe97Z4+Das7sCh9kTpm
         /Em6YKUN/hF2DHNHfUtmmZYtSfjVg9LpJwVNGrmSzdbSwIEcEMhho7tb2j0zP5ylUMaU
         vnEg==
X-Gm-Message-State: APuU4Z+vEu4f2eAw/YXgOiS2dFDh97WVgK3rfsyPKnhPIWzOlL63al32
	aWfvxq+o966uLsQJuyV0yBs3BOIPjccXOgCMKoQdwt7DhxH7jaZA4zLCuju2LpXlSKc6znzP8jy
	VRRhO4lo=
X-Gm-Gg: AZFdTZewm2dJBQ5UYEGNTqC2+ZWYNvXDCO97x4G/oAujiXgyvG19b7NXnHgbzGNMcLe
	m0P6+iFX+09u/uNBZ4AfHQJn5HmK3lDNK+vdklLy0RoBKVOtKlE7ehfp/47RfAWgjCIZEP432GA
	84TjHm/9K+tO/ERwAa43vHm9nbvzAl/bfmVSlvKCfWaFbsa/CEUXERJb/AJtnGO77TO2WotStnm
	fjF6BEjeUIWsojyqKIq8dn0SGQpmOFXHAz2NZwsn5zx2AieKB2hMROHF9vkL+CiBRl+uZTPCVCz
	t2wkj7TPuCEnf7vv5FI56BXcIDXnlX9dIQSHenAgk3F2DtYdT+J9y9A4OwHIRG7Gk9O7Mye4mRA
	vL4X/E+8qIcCwXpP+xkKvgOtQU2by+zh0VVOCkbQWDIRpAS7O2tuVUBSG0EzsTRTAR2V7cXkdQz
	JSVT4aMf0otfBjBZeWu/Mb8ao/QZmgt18JB/rwzluQmdGZ7m0weJi4PrqbYLuKUxjGl1+FrSzwI
	YF00M2xdfYGbSTqC5975LYkxfm/bozB/huEdu9tx+q0w5kyxDkc88TmWnAIzlElz5r37tc4bGfM
	xeMbFaJWsE//aYY11oTUPy684Iv91sluj4YnuWwFYxFQhU3YZ1T8Ou1DMYSyTwXk42v1y5yXzJQ
	A2G0KVpukVXzmWmfkHM071IW8MANK7SioXWjBvmBnwtEPVuoJ
X-Received: by 2002:a05:701a:cc84:20b0:1b0:c224:5bdc with SMTP id a92af1059eb24-1b614daed1bmr78835c88.14.1796919720654;
        Thu, 10 Dec 2026 08:22:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe4b3f9csm19105508c88.0.2026.12.10.08.21.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:22:00 -0800 (PST)
Message-ID: <ce839bd5-8878-4659-b1cf-c82075fd795b@kernel.dk>
Date: Thu, 10 Dec 2026 09:21:59 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] nvme fixes for Linux 7.4
To: Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, hch@lst.de
References: <axrQajSMMNCcTFl1@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axrQajSMMNCcTFl1@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082203_175615_8032CC4D 
X-CRM114-Status: UNSURE (   9.07  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:16 AM, Keith Busch wrote:
> The following changes since commit 9125f5e11f5f22500bda18311a09df4a6b13665d:
> 
>   Merge tag 'nvme-7.4-2026-12-03' of git://git.infradead.org/nvme into block-7.4 (2026-12-03 17:11:19 -0700)
> 
> are available in the Git repository at:
> 
>   git://git.infradead.org/nvme.git tags/nvme-7.4-2026-12-10
> 
> for you to fetch changes up to 8a2245e89bc0a3178e90e7aee8b7b2816bf042b1:
> 
>   MAINTAINERS: remove bounced email from nvme-fc (2026-12-09 11:26:31 -0800)
> 
> ----------------------------------------------------------------
> nvme fixes for Linux 7.4
> 
>  - Remove inaccessible entry from nvme MAINTAINERS
>  - Quirk to address a data corruption

Pulled, thanks.

-- 
Jens Axboe


