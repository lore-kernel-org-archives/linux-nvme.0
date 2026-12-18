Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EB4606A33F
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmuVSSQc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO6ZftjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N1vb7VU7MSeeS/zUCgOs5QFhalCNEFSL5yQBjnywsts=; b=LmuVSSQc+jMZxLSt+1xXvozVQb
	mygAMuBkeuNT734OWe2s1cmNttgRpoFADULMjs4KIKpDYYzNmipT9QCqJC1TVTglRf6TSlyVwpEp7
	c1VCQkc55gSMGEMEt3ko5EKYKoJLRnrJE/NW3vDk/5yup/kI5myIJNF7T+MwzC9cbJaKkWr5gL/CK
	U6L+8erb3JwIB7E/En9CgaDjmnP50CyyjooCOu9aMzHVYOcfVFD2mmzWa75oj60x19I8cLMEL+1cu
	c1c533+L43AJDZDrr7kGPceBPZHD1C9QnYgOqLig5++Jb8AhRVHi2bK5K4raudwMnFRAYym+nUeMr
	yZVQHl0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXhw-00000002X9y-0NrI;
	Fri, 18 Dec 2026 13:09:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXho-00000002X5N-0riR
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 9034C62844;
	Fri, 18 Dec 2026 13:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BEAAC1F000DB;
	Fri, 18 Dec 2026 13:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599343;
	bh=N1vb7VU7MSeeS/zUCgOs5QFhalCNEFSL5yQBjnywsts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QO6ZftjPmpx/lcZzsqJTAF6/qewAivtKv304iZhFnafOwHx8zQS8gMIAFxer/iHja
	 Uqcz5vlyXWG87jbMaNJ24p5a+CBz16e6OCZKTygwZN1J0b68dLyQiji7erVaXMMPB8
	 tk11hVUnSLqKvfp5ivtcqNVxpBR5+OwlQDnMVikh0a8QtE5WNomfXVSh82/X4LC7gg
	 2gz+POxiVtgqk7OdUYh6rAOH8cDDnxj9WBo4YOJGV0D+1JRz4zRBqpfb1ijNZVX2OA
	 4WPmSXdpdZr0MEoQpMIT7chWo+PnS3C0xZMFhK/TH745TWOZEACs9RZOLpaF/t9UP2
	 0g87KXy9gT+sQ==
Date: Fri, 18 Dec 2026 15:08:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v11 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
Message-ID: <ayUwa-6vXpsE_R3G@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-3-4f55c49de35a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-dhchap-keyring-v4-v11-3-4f55c49de35a@kernel.org>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:58:32PM +0100, Hannes Reinecke wrote:
> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
> and implement nvme_tls_psk_validate_key() to separate lookup from
> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
> function can be dropped, and callers should use key_lookup() followed by
> nvme_tls_psk_validate_key(). It also adds a check to the correct key type
> to nvme_tls_psk_validate_key(), so it also adds a new function
> nvme_keyring_validate() to correctly validate a keyring.
> It changes the return values of ->tls_err to carry the actual error
> codes from key validation instead of the generic -ENOKEY.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  drivers/nvme/common/keyring.c | 61 +++++++++++++++++++++++++++----------------
>  drivers/nvme/host/fabrics.c   | 47 ++++++++++++++++++++++++++++-----
>  drivers/nvme/host/tcp.c       | 23 +++++++++++-----
>  drivers/nvme/target/tcp.c     | 13 +++++++--
>  include/linux/nvme-keyring.h  | 11 +++++---
>  5 files changed, 114 insertions(+), 41 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 04dc2f6007f2576519d6c7eec112fc37137cbbd0..b546f7c91f239ef5cc5c45d265385258c526b36e 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -18,29 +18,6 @@ key_serial_t nvme_keyring_id(void)
>  }
>  EXPORT_SYMBOL_GPL(nvme_keyring_id);
>  
> -static bool nvme_tls_psk_revoked(struct key *psk)
> -{
> -	return test_bit(KEY_FLAG_REVOKED, &psk->flags) ||
> -		test_bit(KEY_FLAG_INVALIDATED, &psk->flags);
> -}
> -
> -struct key *nvme_tls_key_lookup(key_serial_t key_id)
> -{
> -	struct key *key = key_lookup(key_id);
> -
> -	if (IS_ERR(key)) {
> -		pr_err("key id %08x not found\n", key_id);
> -		return key;
> -	}
> -	if (nvme_tls_psk_revoked(key)) {
> -		pr_err("key id %08x revoked\n", key_id);
> -		key_put(key);
> -		return ERR_PTR(-EKEYREVOKED);
> -	}
> -	return key;
> -}
> -EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -117,6 +94,28 @@ static struct key *nvme_tls_psk_lookup(struct key *keyring,
>  	return key_ref_to_ptr(keyref);
>  }
>  
> +int nvme_tls_psk_validate_key(struct key *key)
> +{
> +	int ret = -ENOKEY;
> +
> +	if (IS_ERR_OR_NULL(key))
> +		return -ENOKEY;
> +	down_read(&key->sem);
> +	if (key_is_positive(key))
> +		ret = key_validate(key);
> +	/*
> +	 * Map EKEYEXPIRED to ENOKEY so as not
> +	 * to break TLS rekeying.
> +	 */
> +	if (ret == -EKEYEXPIRED)
> +		ret = -ENOKEY;
> +	if (!ret && key->type != &nvme_tls_psk_key_type)
> +		ret = -EKEYREJECTED;
> +	up_read(&key->sem);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nvme_tls_psk_validate_key);
> +
>  /**
>   * nvme_tls_psk_refresh - Refresh TLS PSK
>   * @keyring: Keyring holding the TLS PSK
> @@ -246,6 +245,22 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
>  
> +int nvme_keyring_validate(struct key *keyring)
> +{
> +	int ret = -ENOKEY;
> +
> +	if (IS_ERR_OR_NULL(keyring))
> +		return -ENOKEY;
> +	down_read(&keyring->sem);
> +	if (key_is_positive(keyring))
> +		ret = key_validate(keyring);
> +	if (!ret && keyring->type != &key_type_keyring)
> +		ret = -EKEYREJECTED;
> +	up_read(&keyring->sem);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nvme_keyring_validate);
> +
>  static int __init nvme_keyring_init(void)
>  {
>  	int err;
> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 5ed91557f07065a284e664950a9c71d771614ec2..54c52043663d346e112c582f329dd7d221f86fe2 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -592,7 +592,9 @@ bool nvmf_should_reconnect(struct nvme_ctrl *ctrl, int status)
>  	if (status > 0 && (status & NVME_STATUS_DNR))
>  		return false;
>  
> -	if (status == -EKEYREJECTED || status == -ENOKEY)
> +	if (status == -EKEYREJECTED ||
> +	    status == -EKEYREVOKED ||
> +	    status == -ENOKEY)
>  		return false;
>  
>  	if (ctrl->opts->max_reconnects == -1 ||
> @@ -657,20 +659,53 @@ static struct nvmf_transport_ops *nvmf_lookup_transport(
>  	return NULL;
>  }
>  
> +static struct key *nvmf_parse_keyring(int key_id)
> +{
> +	struct key *key;
> +	int ret;
> +
> +	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
> +		pr_err("TLS is not supported\n");
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	key = key_lookup(key_id);
> +	if (IS_ERR(key)) {
> +		pr_err("keyring id %08x not found\n", key_id);
> +		return ERR_CAST(key);
> +	}
> +	ret = nvme_keyring_validate(key);
> +	if (ret < 0) {
> +		pr_err("keyring id %08x invalid\n", key_id);
> +		key_put(key);
> +		return ERR_PTR(ret);
> +	}
> +	pr_debug("Using keyring id %08x\n", key_serial(key));
> +	return key;
> +}
> +
>  static struct key *nvmf_parse_key(int key_id)
>  {
>  	struct key *key;
> +	int ret;
>  
>  	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
>  		pr_err("TLS is not supported\n");
>  		return ERR_PTR(-EINVAL);
>  	}
>  
> -	key = nvme_tls_key_lookup(key_id);
> -	if (IS_ERR(key))
> +	key = key_lookup(key_id);
> +	if (IS_ERR(key)) {
>  		pr_err("key id %08x not found\n", key_id);
> -	else
> -		pr_debug("Using key id %08x\n", key_id);
> +		return ERR_CAST(key);
> +	}
> +	ret = nvme_tls_psk_validate_key(key);
> +	if (ret < 0) {
> +		pr_err("key id %08x invalid\n", key_id);
> +		key_put(key);
> +		return ERR_PTR(ret);
> +	}
> +	pr_debug("Using key id %08x\n", key_serial(key));
>  	return key;
>  }
>  
> @@ -990,7 +1025,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  				ret = -EINVAL;
>  				goto out;
>  			}
> -			key = nvmf_parse_key(key_id);
> +			key = nvmf_parse_keyring(key_id);
>  			if (IS_ERR(key)) {
>  				ret = PTR_ERR(key);
>  				goto out;
> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 62a594b8ab9bfa51a6f47b10ef2400839f9dd18e..55710558b4ea74da3a7ec7f96ccf83f30cfe2ca3 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -2028,6 +2028,7 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
>  	struct nvme_tcp_ctrl *ctrl = queue->ctrl;
>  	int qid = nvme_tcp_queue_id(queue);
>  	struct key *tls_key;
> +	int ret;
>  
>  	dev_dbg(ctrl->ctrl.device, "queue %d: TLS handshake done, key %x, status %d\n",
>  		qid, pskid, status);
> @@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
>  		goto out_complete;
>  	}
>  
> -	tls_key = nvme_tls_key_lookup(pskid);
> +	tls_key = key_lookup(pskid);
>  	if (IS_ERR(tls_key)) {
> -		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
>  			 qid, pskid);
>  		queue->tls_err = -ENOKEY;
> -	} else {
> -		queue->tls_enabled = true;
> -		if (qid == 0)
> -			ctrl->ctrl.tls_pskid = key_serial(tls_key);
> +		goto out_complete;
> +	}
> +	ret = nvme_tls_psk_validate_key(tls_key);
> +	if (ret) {
>  		key_put(tls_key);
> -		queue->tls_err = 0;
> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
> +			 qid, pskid);
> +		queue->tls_err = ret;
> +		goto out_complete;
>  	}
> +	queue->tls_enabled = true;
> +	if (qid == 0)
> +		ctrl->ctrl.tls_pskid = key_serial(tls_key);
> +	key_put(tls_key);
> +	queue->tls_err = 0;
>  
>  out_complete:
>  	complete(&queue->tls_complete);
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 8a2e0e056131b3d0f1f1c91f3a5023d8c63880cd..4e3cfbbe8448eeff288abe42ad133cd679f3aa6a 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -1868,7 +1868,7 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
>  static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
>  				    key_serial_t peerid)
>  {
> -	struct key *tls_key = nvme_tls_key_lookup(peerid);
> +	struct key *tls_key = key_lookup(peerid);
>  	int status = 0;
>  
>  	if (IS_ERR(tls_key)) {
> @@ -1877,7 +1877,16 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
>  		spin_lock_bh(&queue->state_lock);
>  		queue->state = NVMET_TCP_Q_FAILED;
>  		spin_unlock_bh(&queue->state_lock);
> -		status = PTR_ERR(tls_key);
> +		return PTR_ERR(tls_key);
> +	}
> +	status = nvme_tls_psk_validate_key(tls_key);
> +	if (status) {
> +		pr_warn("%s: queue %d invalid key %08x\n",
> +			__func__, queue->idx, peerid);
> +		spin_lock_bh(&queue->state_lock);
> +		queue->state = NVMET_TCP_Q_FAILED;
> +		spin_unlock_bh(&queue->state_lock);
> +		key_put(tls_key);
>  	} else {
>  		pr_debug("%s: queue %d using TLS PSK %x\n",
>  			 __func__, queue->idx, peerid);
> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index ab8971afa9734a276d9197076b780321460dddc2..8032beccbe6fc703572a12cc8e00cd949715a3ec 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h
> @@ -17,7 +17,8 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
>  		const char *hostnqn, const char *subnqn);
>  
>  key_serial_t nvme_keyring_id(void);
> -struct key *nvme_tls_key_lookup(key_serial_t key_id);
> +int nvme_tls_psk_validate_key(struct key *key);
> +int nvme_keyring_validate(struct key *keyring);
>  #else
>  static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
>  		const char *hostnqn, char *subnqn, u8 hmac_id,
> @@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
>  {
>  	return 0;
>  }
> -static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
> +static inline int nvme_tls_psk_validate_key(struct key *key)
>  {
> -	return ERR_PTR(-ENOTSUPP);
> +	return -EKEYREJECTED;
> +}
> +static inline int nvme_keyring_validate(struct key *keyring)
> +{
> +	return -EKEYREJECTED;
>  }
>  #endif /* !CONFIG_NVME_KEYRING */
>  #endif /* _NVME_KEYRING_H */
> 
> -- 
> 2.51.0
> 

Looks broadly good to me but I'll hold subsystem maintainer's comments
with this.

Br, Jarkko

