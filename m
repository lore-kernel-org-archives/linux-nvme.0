Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3559F606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UMdvzFru;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2NUgndK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C00W4tyJV7p9CVrLaGI6zpy9RFB60V6TQIBMYo60Gqg=; b=UMdvzFruBmouwQL5uvg+UFBoTW
	PFpdivAhbC04RBfMDt2uegq5WHmT0qTybRxX1EGIpoivvNzajulROANaaiDd65k3jX7RBFb4sK3Ty
	l6m9Bl0Qb+tWyKGVZPZFB8rz0Eiv0yKTE80+JD/kAwjiz3h8/1JtizwYlwr/SJsNIppAae1KZXPEl
	btKvMzs/9ljtFl12wzrhgrqB/tzo6YuDuHXR6JL/HQb163zCkUvobQ9FE6Uknl4nPBJdxkEQKrBxa
	j13GMxYsXTiwUgf+tBPbQEvB4XlrL6suiCqERtqzcQn0kQkuDcAdbslYeAx/0HsXphWroO8K+PIIu
	yQ9Uu+dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduSg-0000000EsNL-3g3t;
	Wed, 16 Dec 2026 19:14:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduSf-0000000EsN4-1u9H
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:14:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E372944F32;
	Wed, 16 Dec 2026 19:14:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 436A31F00936;
	Wed, 16 Dec 2026 19:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448488;
	bh=C00W4tyJV7p9CVrLaGI6zpy9RFB60V6TQIBMYo60Gqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2NUgndKPUYnVFKX2e1OQWmSuxt10OBOj/1VqMOatu4/Aoa9mwYlvV+6tJ44JWDMM
	 RLbz431Iv++AQqYal6HfAYQQvEUeutqNIYMS9DCHshWWQSEcS1XkocIhUNDErRg5BH
	 dw8T+FGaC0gZFxtYL8Sx1KG5kDsISFAtxODI6Oi/meEf9EHEFzkQkGPSwTGx4E+SX1
	 JvweHp6YrAnGH3MzmXvhUp5AUkpmJLTJnacmjkzpD8Brcki8xvd4pU/HKTuM26LpW3
	 ntGaxCpu/20XWDIiYRvYQ3LkP9gTAOOet4w4jNYQSURxfDrRHe6IGHLw/g9Uxsfm+r
	 36bvKVQAt3jeQ==
Date: Wed, 16 Dec 2026 21:14:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Martin Belanger <martin.nvme.dev@gmail.com>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayLjJVweTf-SlMY5@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> 
> 
> On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > I think it would make sense to support provisioning a dhchap key from an
> > encrypted key backed by a TPM trusted key.
> 
> Some background on where the keys come from today. nvme-cli has a
> daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> them from a KMS (over KMIP) or from systemd credentials. A systemd
> credential can be bound to the TPM, including a PCR policy.
> 
> The plaintext is in user space for a short time in both cases. With your
> proposal, nvme-keysd could load an encrypted blob instead, and only the
> kernel would see the plaintext. That would help for locally stored keys.
> With a KMS, the secret arrives in user space anyway.
> 
> I think this can be a follow-up: another way to create a dhchap key,
> while the NVMe code still finds the key by its serial. Hannes, do you
> agree?

Thanks for very thoughtful response. The amount of work I request
is the amount of making it possible to extend the feature later;
or not doing anything that would block that path.

Keep in mind that I've not done a detailed look at your code, so
this a non-factual concern in that sense :-) I'll do this part
too later on.

> 
> Martin

Br, Jarkko

