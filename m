Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE77B606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vb2sKwiZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adb3PpLs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VL2EH9U0L6eZ7Um4hyzAb9pdLUjee3lOtyicEYtdgJw=; b=Vb2sKwiZVHlV1FYzvJijxg7yBp
	ZwXLk/J9Y61tte1JWZiDe5jYiWFmoOkBLgtL/MjWOzpmUb7DEOMewkCXf3SulqJy6w5gigtYkxlcu
	dH4qvp1ufLt9RO0Dr4oGDORrINIfLKua7DcBGonRO3xOrPGeXIa+ph5SOx5mTD22oJfljKmjpVgX9
	y96Ju3yrw1JwpQ4ny1LzaDuPTnlprHXV0lDTNt0CPEYEMCiMoZH5fPN3IHUKipOQGP+Uex6xP7TG0
	j8vRssJ3dzNa4TvMqCPDLb3ucNS1rIpJSpIE7OpH6F3U9vpjMKUbD5EibZYdhSuuzOchgSqoE6uDr
	L2N7GgWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXu9-00000002YoB-2IcZ;
	Fri, 18 Dec 2026 13:21:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXu7-00000002Ymo-2iEp
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:21:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D9CC661850;
	Fri, 18 Dec 2026 13:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1CD041F008B5;
	Fri, 18 Dec 2026 13:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600106;
	bh=VL2EH9U0L6eZ7Um4hyzAb9pdLUjee3lOtyicEYtdgJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Adb3PpLstR4yCMu1qQfVnWFhU3JlCD+JIwXyPMWiSOVOpnA05h51Dh8BSwxBQOZ8W
	 csRT7yPynmVMGj06+//mplSVQfAeYJH8Y3qmul0ExfyNmDpGx4uAfDgNe1dknUjTca
	 +FLhGs0QPaxyhl9Ik/aDdI6QNk90RPFZdUJW8U7T7qumtHBnRK3Nsc8yLFTfaPixCy
	 dL5b0nXLMNEuyJGSGgScvoWsb0XwVmKY4IsFo6WAtLk7xA33c9dsNnCWhfa4cXQqKb
	 T0rD6OXQS0ZEaOLNyUbat2ItZwVQvXhDocby5t9/nfiprsjdKsWKUeuG1TF2kA8UjT
	 KFwCCEgvUg8eA==
Date: Fri, 18 Dec 2026 15:21:43 +0200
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
	linux-hardening@vger.kernel.org, Ben Boeckel <mathstuf@gmail.com>,
	Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH v11 04/11] Documentation/security/keys: fixup function
 name
Message-ID: <ayUzZ5f6s4ATa1jG@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-4-4f55c49de35a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-dhchap-keyring-v4-v11-4-4f55c49de35a@kernel.org>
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

On Fri, Dec 18, 2026 at 01:58:33PM +0100, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.
> 
> Reviewed-by: Ben Boeckel <mathstuf@gmail.com>
> Reviewed-by: Martin Belanger <martin.belanger@dell.com>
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
> 
> -- 
> 2.51.0
> 

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko

