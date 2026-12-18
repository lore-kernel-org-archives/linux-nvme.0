Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA25606A687
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=339X8J1P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnmBF9uB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=; b=339X8J1Pm3kXlr
	KFtNsa58Hp8IUVzFTLYL2gjSERChb0z5pSTkuzjkwHuJRsotg7x6e1986K3SYYLRseiRsaNm8N+uR
	ODV1fY8FPX4tawIF5dDSpgFDGxRDBOkjhnmUoniEMpFSWOckw1Gc6Mm86BwV9WMqCQYHmY4oW/mGA
	ZxLZ2GWLpQ9P9wclC95lndkqgaobsabWqI9WCd1BoZ/gH+pl7S/ewLlOLR+1zOH/r2KBgB7jCxFpy
	l9wB2ov3o0eg5p+avpeit0IfhFB2Dp8OiSDb5vJ0nWJEopQtAj6YAMFI41Ji0h+ZE+m0Dm/MTKPpd
	jYatfQ0pbmyCKCI36guA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWQ2-00000002F2g-0E7u;
	Fri, 18 Dec 2026 11:46:38 +0000
Received: from mail-yx2-x0b.google.com ([2607:f8b0:4864:41::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWPz-00000002F1x-26nJ
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:46:36 +0000
Received: by mail-yx2-x0b.google.com with SMTP id 00721157ae682-8b7aeda37d0so7055617b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594394; x=1798199194; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=AnmBF9uBkH3pcXLRed1gdz/I347d4S2NkVKFOccBZF46/mx7SLfeLIGlXHwC+ycWYu
         WHMHhCmE5NYObUtQpa75pVdcJGEosMdZMT8vdrMI37P6+MHtIQZxfLUd6RncXSpg2iGP
         XPW/bornA3gRS/iNRBIVBmq76greuhixLqZT2wStmSSAA+tqiFiT/gDkkFOSv6fC3ZJM
         h2AnQYeWsmEsi4CgPfy25RH3adm7MWcTKHqmh1wqhT7QFFOspjfY9VkfNrZNV+3P0FZK
         SgbHab0tv83Y/5XVyLrhJQhov/V08QGONE2QNjYFYu+ZMtytRv+3wvmFCuUb2aa8D6fU
         xXTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594394; x=1798199194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=ZQ9EXZqPMbj97X23vFoE/3YmiT7IcYVOSF8DZoKqWQzXhNa8thWWBOltVKemNx4ZNG
         iR3kMsRepuLoyiyUXhukeGeWSOG+6dVP7yYqnblBVmdEgf2BLz8KWGVyietyx16EXOiW
         93l2lZofA2YKehz/oQ/XThY4DSLeuYCppp6nWvi6tW0SzulZWiU3odlGOS9OkiN6RM4z
         iLm3g9WpxP33BiDZmqBSjSoLzX6Ogpu1c0hkuOrfba734x+ufvYcsyhgfoP2V6/AHhZt
         7L0RgL8SYDGTzJFb2PdIwcbv//Df5OBuIfbAxi3JDik0z0PAE4jpweN1rKO5IMEosFab
         ODeQ==
X-Gm-Message-State: AB4q+uFi9IMvbuGghaOcvAWmF4eiQCtKN86zdLFEMQzM5Te2G2drr3jl
	aBhBIFhXVpWotzQNC/K86vKqbsNpb0m5AfSQC9e4T1oLd6apdgvJwp/q
X-Gm-Gg: AZFdTZdgusPMYCxvZ41tFJlLSjmKMn7TdEHKRXWsnECLrgT3oyBNN00s2y/+nlb3Y2W
	kamo/8C0co7ISb5bnzOsqirSrCC6VOslqauufOamk6/WbmxpoaV/YW468qgcYHCGm6Nuqh10c6F
	X9Zee/FfaNGuzbm5/WSPx0eYHgS6xgd/+5trjfH49BSLlv2Mdot5PHzcagHuqXs0ReybTQUwj2G
	fMWq11UuYjBvE9sLIsB6tuEaa2IFNRyPXey0/bkGKWotA7gzE6gXfKdo5541YfdyspokB/lA9bv
	0NkYf36ZhAjmTK6bdRc8+dgdfVvcetcT8HUCMspx0IEXkQWRSh192dztlBODJo0UxKm7yGBsNr5
	kt9mPfjsgv9ZObPE+J9G2yyn8DAN5PWFVWcym8LuW2sbNOpUXEz0KAWmqV2eEowxEVmcbnr8QAb
	E+rx7m6J21ohJngji4N3O86TppBixy/fKnq/lFX1d0i5dgFbDgIhOyE/LZv0XDPBIH54GbFc/Iu
	qAcwny6jx3ZRptBeYtKshe1iFz5bK+z4uKEUjX3HAyOyKtmhT9t9pRwUrRNbK5UV560ZgP9z25p
	UN9oyZKdr7cpePrY0I6QwdcgPXlA565VzBL8grO1fo6efbM1ivnz9bPZ
X-Received: by 2002:a05:690c:6893:b0:8b7:cc38:d3c9 with SMTP id 00721157ae682-8b7d8a3e031mr21053677b3.66.1797594394305;
        Fri, 18 Dec 2026 03:46:34 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462cf4sm53180827b3.26.2026.12.18.03.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:33 -0800 (PST)
Message-ID: <e3a7e0f0-f5b6-4783-b055-5be4a05d37bb@gmail.com>
Date: Fri, 18 Dec 2026 06:46:32 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034635_572581_52688951 
X-CRM114-Status: GOOD (  16.76  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 04:30, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 


