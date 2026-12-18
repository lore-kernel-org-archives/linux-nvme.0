Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF053606A338
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xZj6ERSW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Pa/aJiB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=; b=xZj6ERSWAHv486
	BzccMpprEvn0T7GxbDyZCIbtzpEAyhYggPOpedlXraMh69UkP4pyzxrqZMtH4/FKtLnkbw0dxelkc
	Sd0wiKE2S2kfgIZTBOLP0S3/Jk9by4vLnw6Mps6g+y8BHz9xnVgU1y6/UIJESvQ2yMRkDhvHlLIeT
	oQMtwUUa6mVdtnKMiKmrSZJVSWH/SLLlJt7ZBFpkLWO+qT8GWu6Dw4vbLBq6n+XvkcNk2SwmPufXX
	WYVrvCQd2L9NMxlcJ54F0pNAvqBDl5XU9zfmQvjTtHU/IotPOPOCG5V5+27uJ+Qs8jX3VBvJFVBKh
	CvRepm+scoM4gZxVKLEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWP0-00000002El5-10kM;
	Fri, 18 Dec 2026 11:45:34 +0000
Received: from mail-yx2-x0b.google.com ([2607:f8b0:4864:41::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWOx-00000002EkE-2pGf
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:45:33 +0000
Received: by mail-yx2-x0b.google.com with SMTP id 00721157ae682-8b7aeda37d0so7054217b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594330; x=1798199130; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=;
        b=0Pa/aJiBL1F49xwvoZ7jQ+hLcTaD2LK/AEni5veJT6SitPK9V8TGIe5Cmt2dV8wUAZ
         7ygyzTB02PrskBZnv9DsSJTS5pGOenUfO2VyFswD2cFlECCZMgT+7HrhoCiuR2QGbMnq
         5T7HQFhiSNQU8b7pTBx6XEMx7uQg4bhxY+mgofI0ztj3dOUNwu4MuOHMaK9igOeoqsyD
         vYUHrP5cldFjLsGuxrKUMICcsYP4U9B2Qu9SQfuODtkxdBPwEEMqL3PGQ0GpX9WH/k+3
         3sdeKXBYVSVPkltievyO3lQNGDLYOQIqJyZ7K8C7Jz48noANOf91wAIW3/kHAdF9sYHl
         xKyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594330; x=1798199130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=;
        b=0FHJ7mi53gv9C8db0aR8q3z65ykGKeaUnajtxXJq98bG2B82GclMNX38vo5BF3uDEI
         VYrlZYydSVr34DEz0XIdzhRJOFVwY5ZXXtRAhbppYGz8jnfUBCIfYfLMgY/vvaZ7/hS/
         K5NK5W2DSjT02ke1FrPm9s1UiLNouJqHK4ChSlSt+PglSrZkEjWa0IBcnqlyvQXSAmR1
         uhzJUuVCIY5dnXL8XbOzCbMCOA9DEF/V9G0e47ff2AmU/WIu3lsQRBNtZtudiY17SYkd
         fe3+g2fZusdWry7ORDEi0TLZtgN4z9v3jsyiJXFFJPRAWSklnQ46xDH25LZ1cfpXAltw
         1Gfw==
X-Gm-Message-State: AB4q+uFI60gtyePkZ5xnnIk9LIxkNrrlZIyteyfilOe2o5B897WlCB+B
	mgPHsk0iq+2gQr1gsmOHq+a9ndNE3ACi2WEEx8cv7rfl7iEZTzRdY+r+
X-Gm-Gg: AZFdTZc4EOW2qTnQuxufYsZdxTExWlJFpOSh9br0Z03DF/mQOTIZMU+n4SHtgt/PSh+
	BXxIi7owmsNALDvL0dJDsvAbyT29JTe4UAEuxV4aqsU18FwEGzGmAD5BOYJu3OBP/tyGQkezabr
	5TZGFNS5si6JqXPIhoczD38dxGFcyhZ1kxii+bbAPCZ2uXOtAX/vI/I5RTSE+mvkFaD0OjS7Bon
	SySlpJGZVuoiEs7kqIvMqiknOXygvcFAicyWJrHSXU2BuoVuOC2T1nsqqRUPHCMnczkzOizCKUv
	ln+FhhaSqy0xwkwerdtig0zbq9k/NpmFyLrXLXwAEkoXpGbuHxTZoItbQ92pvH/qtjqftjYpe5W
	kknyjbmLLQz1vAzGTIxQR4a+639x+ry6q8sgrongGzB+CYCeG7zx3A5O2r69FiGTIng+hy6mkoz
	bwKitrl219ZdD5lHtaJFMlUvAy2A6LNN3f8ecQ3BpVI61qb8YfnlLuZ1AlLjPVz/+nIfIx2hyuZ
	dKjYUJ8qo9GtkCn18XFzrCNM9DC12FWiC87y4CBxW32YnGglzR/Ipp44vsiqQp8WPXxteN+wrxg
	vMGB3mAKqoQtL/JkyE3SKVmN0hYOtuCmwM/Tdfa8zPg4YcslqVfDoj0k
X-Received: by 2002:a05:690c:7007:b0:8b4:f326:c4e3 with SMTP id 00721157ae682-8b7d89f6af1mr21474207b3.39.1797594329931;
        Fri, 18 Dec 2026 03:45:29 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482551sm52708187b3.38.2026.12.18.03.45.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:29 -0800 (PST)
Message-ID: <955ca69e-c994-43de-ba83-a1f2b23489fc@gmail.com>
Date: Fri, 18 Dec 2026 06:45:28 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 01/11] nvme-auth: modify nvme_auth_transform_key() to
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
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-1-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-1-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034531_788958_0DE9B552 
X-CRM114-Status: GOOD (  28.53  )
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
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as function argument as raw data.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> Reviewed-by: Martin Belanger <martin.belanger@dell.com>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/auth.c | 60 +++++++++++++++++++++++++++++++++-------------
>  drivers/nvme/host/auth.c   | 44 ++++++++++++++++++----------------
>  drivers/nvme/target/auth.c | 37 +++++++++++++++-------------
>  include/linux/nvme-auth.h  |  4 ++--
>  4 files changed, 89 insertions(+), 56 deletions(-)
> 
> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 1fdc4e4ed0b94d8a36aade033f19e17463f15632..02ce7b577ef6442bfe2babcf4a5b4de2d8bc9a1e 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c
> @@ -317,37 +317,63 @@ static int nvme_auth_hash(u8 hmac_id, const u8 *data, size_t data_len, u8 *out)
>  	return -EINVAL;
>  }
>  
> -struct nvme_dhchap_key *nvme_auth_transform_key(
> -		const struct nvme_dhchap_key *key, const char *nqn)
> +/**
> + * nvme_auth_transform_key - Transform DH-HMAC-CHAP secret
> + * @key: key holding the adminstratively configured secret
> + * @nqn: NQN to be used for the transformation
> + * @transformed_secret: transformed secret
> + *
> + * NVMe Base specification 8.3.4.5.7: The KX-HMAC-CHAP key is derived
> + * from an administratively configured secret. Each host and NVM subsystem
> + * shall support:
> + * - transforming the provided secret into a key applying the HMAC function
> + *   using the hash function specified in the secret representation with the
> + *   secret as HMAC key to the concatenation of its own NQN not including the
> + *   null terminator and the seventeen ASCII characters “NVMe-over-Fabrics”
> + *   (i.e., key = HMAC(secret, NQN || ”NVMe-over-Fabrics”)). This transformation
> + *   ensures the resulting key is uniquely associated with the entity identified
> + *   by the NQN; and
> + * - using the provided secret as a key.
> + * This is intended for use with key management solutions able to ensure that
> + * key is uniquely associated with the entity identified by the NQN.
> + *
> + * Returns: length of @transformed_secret on success, a negative error code
> + * otherwise.
> + */
> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
> +			    u8 **transformed_secret)
>  {
>  	struct nvme_auth_hmac_ctx hmac;
> -	struct nvme_dhchap_key *transformed_key;
> -	int ret, key_len;
> +	u8 *key_data;
> +	size_t transformed_len;
> +	int ret;
>  
>  	if (!key) {
>  		pr_warn("No key specified\n");
> -		return ERR_PTR(-ENOKEY);
> +		return -ENOKEY;
>  	}
>  	if (key->hash == 0) {
> -		key_len = nvme_auth_key_struct_size(key->len);
> -		transformed_key = kmemdup(key, key_len, GFP_KERNEL);
> -		if (!transformed_key)
> -			return ERR_PTR(-ENOMEM);
> -		return transformed_key;
> +		key_data = kzalloc(key->len, GFP_KERNEL);
> +		if (!key_data)
> +			return -ENOMEM;
> +		memcpy(key_data, key->key, key->len);
> +		*transformed_secret = key_data;
> +		return key->len;
>  	}
>  	ret = nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
>  	if (ret)
> -		return ERR_PTR(ret);
> -	key_len = nvme_auth_hmac_hash_len(key->hash);
> -	transformed_key = nvme_auth_alloc_key(key_len, key->hash);
> -	if (!transformed_key) {
> +		return ret;
> +	transformed_len = nvme_auth_hmac_hash_len(key->hash);
> +	key_data = kzalloc(transformed_len, GFP_KERNEL);
> +	if (!key_data) {
>  		memzero_explicit(&hmac, sizeof(hmac));
> -		return ERR_PTR(-ENOMEM);
> +		return -ENOMEM;
>  	}
>  	nvme_auth_hmac_update(&hmac, nqn, strlen(nqn));
>  	nvme_auth_hmac_update(&hmac, "NVMe-over-Fabrics", 17);
> -	nvme_auth_hmac_final(&hmac, transformed_key->key);
> -	return transformed_key;
> +	nvme_auth_hmac_final(&hmac, key_data);
> +	*transformed_secret = key_data;
> +	return transformed_len;
>  }
>  EXPORT_SYMBOL_GPL(nvme_auth_transform_key);
>  
> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 9a3da74dec5aa818538dfbc36fd27f7f756cc059..295e0a9533c8995c32781324650d73b6bfedbf13 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -22,7 +22,8 @@ struct nvme_dhchap_queue_context {
>  	struct work_struct auth_work;
>  	struct nvme_ctrl *ctrl;
>  	struct crypto_kpp *dh_tfm;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	void *buf;
>  	int qid;
>  	int error;
> @@ -436,22 +437,21 @@ static int nvme_auth_dhchap_setup_host_response(struct nvme_ctrl *ctrl,
>  	dev_dbg(ctrl->device, "%s: qid %d host response seq %u transaction %d\n",
>  		__func__, chap->qid, chap->s1, chap->transaction);
>  
> -	if (!chap->transformed_key) {
> -		chap->transformed_key = nvme_auth_transform_key(ctrl->host_key,
> -						ctrl->opts->host->nqn);
> -		if (IS_ERR(chap->transformed_key)) {
> -			ret = PTR_ERR(chap->transformed_key);
> -			chap->transformed_key = NULL;
> +	if (!chap->transformed_secret) {
> +		ret = nvme_auth_transform_key(ctrl->host_key,
> +					      ctrl->opts->host->nqn,
> +					      &chap->transformed_secret);
> +		if (ret < 0)
>  			return ret;
> -		}
> +		chap->transformed_len = ret;
>  	} else {
>  		dev_dbg(ctrl->device, "%s: qid %d re-using host response\n",
>  			__func__, chap->qid);
>  	}
>  
>  	ret = nvme_auth_hmac_init(&hmac, chap->hash_id,
> -				  chap->transformed_key->key,
> -				  chap->transformed_key->len);
> +				  chap->transformed_secret,
> +				  chap->transformed_len);
>  	if (ret)
>  		goto out;
>  
> @@ -500,19 +500,20 @@ static int nvme_auth_dhchap_setup_ctrl_response(struct nvme_ctrl *ctrl,
>  		struct nvme_dhchap_queue_context *chap)
>  {
>  	struct nvme_auth_hmac_ctx hmac;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4], *challenge = chap->c2;
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->ctrl_key,
> -				ctrl->opts->subsysnqn);
> -	if (IS_ERR(transformed_key)) {
> -		ret = PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->ctrl_key,
> +				      ctrl->opts->subsysnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
>  		return ret;
> -	}
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, chap->hash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, chap->hash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret) {
>  		dev_warn(ctrl->device, "qid %d: failed to init hmac, error %d\n",
>  			 chap->qid, ret);
> @@ -565,7 +566,7 @@ static int nvme_auth_dhchap_setup_ctrl_response(struct nvme_ctrl *ctrl,
>  	if (challenge != chap->c2)
>  		kfree(challenge);
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> @@ -628,8 +629,9 @@ static int nvme_auth_dhchap_exponential(struct nvme_ctrl *ctrl,
>  
>  static void nvme_auth_reset_dhchap(struct nvme_dhchap_queue_context *chap)
>  {
> -	nvme_auth_free_key(chap->transformed_key);
> -	chap->transformed_key = NULL;
> +	kfree_sensitive(chap->transformed_secret);
> +	chap->transformed_secret = NULL;
> +	chap->transformed_len = 0;
>  	kfree_sensitive(chap->host_key);
>  	chap->host_key = NULL;
>  	chap->host_key_len = 0;
> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index a4a2a5cfd823f921a9e9503f41de51b846c43296..150818d7009d8c2fca96e12fd54fdc1cb6b68882 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -295,17 +295,19 @@ int nvmet_auth_host_hash(struct nvmet_req *req, u8 *response,
>  	struct nvme_auth_hmac_ctx hmac;
>  	struct nvmet_ctrl *ctrl = req->sq->ctrl;
>  	u8 *challenge = req->sq->dhchap_c1;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4];
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->host_key,
> -						  ctrl->hostnqn);
> -	if (IS_ERR(transformed_key))
> -		return PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->host_key, ctrl->hostnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
> +		return ret;
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret)
>  		goto out_free_response;
>  
> @@ -357,7 +359,7 @@ int nvmet_auth_host_hash(struct nvmet_req *req, u8 *response,
>  		kfree(challenge);
>  out_free_response:
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> @@ -367,17 +369,20 @@ int nvmet_auth_ctrl_hash(struct nvmet_req *req, u8 *response,
>  	struct nvme_auth_hmac_ctx hmac;
>  	struct nvmet_ctrl *ctrl = req->sq->ctrl;
>  	u8 *challenge = req->sq->dhchap_c2;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4];
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->ctrl_key,
> -						ctrl->subsys->subsysnqn);
> -	if (IS_ERR(transformed_key))
> -		return PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->ctrl_key,
> +				      ctrl->subsys->subsysnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
> +		return ret;
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret)
>  		goto out_free_response;
>  
> @@ -426,7 +431,7 @@ int nvmet_auth_ctrl_hash(struct nvmet_req *req, u8 *response,
>  		kfree(challenge);
>  out_free_response:
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
> index d674d8ab26e6b3b4b297ebaefa3f33b8ec97bc0a..1c5ce635b169dd0747c1344e9adcc14839776cd1 100644
> --- a/include/linux/nvme-auth.h
> +++ b/include/linux/nvme-auth.h
> @@ -41,8 +41,8 @@ u32 nvme_auth_key_struct_size(u32 key_len);
>  struct nvme_dhchap_key *nvme_auth_extract_key(const char *secret, u8 key_hash);
>  void nvme_auth_free_key(struct nvme_dhchap_key *key);
>  struct nvme_dhchap_key *nvme_auth_alloc_key(u32 len, u8 hash);
> -struct nvme_dhchap_key *nvme_auth_transform_key(
> -		const struct nvme_dhchap_key *key, const char *nqn);
> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key,
> +			    const char *nqn, u8 **transformed_secret);
>  int nvme_auth_parse_key(const char *secret, struct nvme_dhchap_key **ret_key);
>  int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,
>  				  const u8 *challenge, u8 *aug, size_t hlen);
> 


