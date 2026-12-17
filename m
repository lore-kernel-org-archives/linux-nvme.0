Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EDC606A331
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z6tndvfH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btBZFZ2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=; b=z6tndvfH+S20+aFbaK11v9Xlr1
	dKP58lOOkYz12tXhw1Ahc9JjfprstrO5lvp2BwigOjkpb46oOa5RbI7q7QZ8dXG4+6OnLHLoGTbXl
	QoCJbDIqAYeFwLFBgwGRHZykiZIE3jF7TyS0/HXeSe86t+iXbARd0+A4F+zrzUQXWISCB3Fzw7Kqu
	jmkRbM5jwLD58IcG85GywzOEM8+HIO/F67CSbliMZImxXjPD9UEfWYAVQP/POWU4Wyw6SOxrmxkKJ
	V4CarzeAK0rxnOSU6cXagGDBUvDoZL/AwICsPhsdRzWWzu+EBZBkgVIMXKBc2BgEfOJXzoOWGCxjp
	uBaCNw8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDv1-0000000HGtY-22wh;
	Thu, 17 Dec 2026 16:01:23 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8PJ-0000000GNgn-06GQ
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 10:08:26 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e09aa5264so337756f8f.2
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=btBZFZ2ApEc/0xa6dUruWtv7gIcMJrcM/TR6mB5mGShjeG3725RgKOViytHJVMSqWk
         t47SPJs/GUEbrJ1E+u+FSClQq/1wd4/4m7O7l7me5HwR/Pcyb9twloLO2MRvjxdl1V8Y
         xDjz79MHFkI58eOB6HrITMpbqvfo20K+piFc/HTHc4acPIjaHCEZDFz8WrNS0dfTlP53
         /9AhpfjU3s/frfqXGnMCwSPPCRSTGWGu5Yt1NvfPK6B94w9muI9jYqhAjJD2tyvF1Qpy
         cyULqE9DQ4n77++8HEI5kHPtq14sTCKgytAikEOm0gO4GQsGmgwx6y+QGTQMABJjbyaU
         qIJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=ZFVfDtUfvLWWUGMZJFbFs7WAfJA0SSG/h+FDlTfrld5jhNUp7awax1tLF9fbBluq68
         +ULhUWBcYMfILJGCPsEcSfF+jw39XGKhbHd3AypD1cpeorF+QihNCxAyyno+rkuUb024
         b/ArckzhEn24WTRYuFDirY48ftdOVLMqB2/Kj9SNPDXiaPTsjFZSvVfyjOrBvKOkQwcK
         bW83Xpysy/kRMN4i/56sgVymANplE4RXclPujTsqrENQlJmi0Cpk/8LQDSvJrG+igHIF
         qdEARZYGQdhE35LapYOaIifPis0BbeCFp9kIDRCnyGeEibcyUkl8ch7WgH8jNISjMdWp
         eStw==
X-Forwarded-Encrypted: i=1; AL+hErEswtm1QpnHspCbzNYqGLo5Dh5W2mEPdlwe08xilLMJKtZhHhrUukGLcGslM3J21RKm+mMJk29Vnrk6@lists.infradead.org
X-Gm-Message-State: AB4q+uGABEde6zl7pSkY0Cmq7hPL/prTIrO0zE0r2VjbSG5gApkml10r
	NQwmaUDvuRZDQTESB6gTL6BBuF4gKO3r3Jcr7Fn8Wapz+bB73aB2uXdQ
X-Gm-Gg: AZFdTZe6vMoG4H0mIJtTd45AfOl0KqT/8DhU+R7qs2r5sp0RB02u2NVX0ybRyqDTO+f
	mPh0sbp4MTyDXpBpOOV44x8UvLuib3XC+3qGzSakY9RhEFxqld1F9eL/9qF4H52y8dU73qQBN+w
	7pWSUhI1/Izx/i+NWc0kqKxL8CV2QgsBR17e4YONbhIjvuvYNdFwIToiBllpKW/tprw2sBCDTt9
	eQq3SLz5BLsXFX0LOf4jTop2GdnmcZFpsrbAPqdz9nteWzzxYQIx6fHPZztzzozIYPaY2cXtF29
	OjxRPpwq03A5uV/it+dQ9RRL+GbHHZdZZvQo12dFK6q3LZ9wSbCkXaIQApY4sLhtvz8/BbgHFU0
	k/2KvCRgGZWnh4bZHqMSLnksXgtjnIC0Pw+upkmV3SY/wblt023OMmGn1uQQDZkok4rrtwq+H+2
	GnsMStXvZ0m/EV8aKkWNKnUNCAZbVq4hOaEbdAwvUomqceP2Svvh974V6fyi5XmCwNWMVk9E0Hq
	Gtzwve9fuaM6e82M1aZrLJIbZHoN7RWv6kTgI+8APvCbpIchT7rSF6zqshif5SFYTdVN/1GEK8/
	Fxei6+chXEdu7BP9+HqbXIbgUBwk7on0uGf3wGIm0SdR6/LwTa1oqMzPcDwjlwJSt0tSFPO9mop
	KUcL9ahwBzM4wl0c4+WfS0Ai0b9is1Zx/b0/y7A0jzarADclEmkHW9Ye9j/rZKVdeRzgHJ65C7n
	ewKrwXvNhqv85Z6w==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020818_157777_49A32729 
X-CRM114-Status: GOOD (  11.34  )
X-Spam-Score: -0.8 (/)
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:01:19 -0800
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter


