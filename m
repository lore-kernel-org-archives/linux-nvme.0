Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A85606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 18:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xuJD+dVH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmuwGY7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=13UxcpFatvFJFbG+tu+ZfV5+zVLx6aawz2OPcqGoXn8=; b=xuJD+dVH/+RgOXaT+9j1bQDaBa
	g3AcZ7MEkSKG7TAwyTn/YAVmv1n5dt7ZmO5O/feLP2wmvGwbkfEYd5Eso3yAbgpoe27pBZ/8+TZKa
	QIen8Jk3ndR2qNe+HO/t83AoWCkh7YkrKMNepVMsj6At1uo/vvKY+RAWR1W/0yXYG5X6Va8WNs9Dt
	PamLKQV0cNFZsPDoD75txIDbwRpZjoeTEYAlZJHugn1BrnYo385RIxAwzSgUWgQSzOdTqazVuMw9L
	LovKBRJFqL0l5q2QHwuJ3dLZUWUlmuPdI6hz3txxSX3j9N2rnLHnUkhPPh7KC9ViOHm2uOQQTvjFV
	8ibNUWcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1S-0000000Enoi-0cof;
	Wed, 16 Dec 2026 18:46:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1R-0000000Ennw-0UKq
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 18:46:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B624C439E8;
	Wed, 16 Dec 2026 18:46:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 191C21F00936;
	Wed, 16 Dec 2026 18:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446800;
	bh=13UxcpFatvFJFbG+tu+ZfV5+zVLx6aawz2OPcqGoXn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AmuwGY7noysNfN5uZu+8TLJK+xFOg+S4GLmGSEsMsEEaYExBl9BhGs7iSLQBKj7Yl
	 sh1MNej/gk/HuXOQHoSauxTcO0y+LLQ2ZljI07bBBrl4cUIWfShxT/lQHww72dsmMF
	 lsntjtvTptC/vbbU6Y5DQoTjfT+PulnClefQjYQcSowVgBOlVL3UH8ISKvqxSZX19s
	 nGTVOKIeSkgvj4VJzxSDudnakIUrnFuJ5/5dC0dRMTJiILke85IxBfkchIdFBAeryI
	 9TzTVMYSiAaEfVHpG/nYHGZSHsq/O0zQ51cWCcu5ws5EUZjHvHCouEbJlrB+GSOvsi
	 bDXPxl4q2v6Mw==
Date: Wed, 16 Dec 2026 20:46:36 +0200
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
	linux-hardening@vger.kernel.org,
	Martin Belanger <martin.nvme.dev@gmail.com>
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayLcjNY4B3mUHORX@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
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

On Wed, Dec 16, 2026 at 05:34:55PM +0100, Hannes Reinecke wrote:
> ...

I think it would make sense to support provisioning a dhchap key from an
encrypted key backed by a TPM trusted key.

This would bind NVMe-oF authentication credentials to measured boot
without exposing the plaintext secret to userspace during recovery, in
the not so distant future. Near enough that I see this as a bottleneck
in the current arhictecture.

I.e. topology would appear as:

	trusted key (e.g., PolicyPCR and PolicyAuthorize)
	  └── encrypted DH-HMAC-CHAP secret
		└── NVMe authentication

Br, Jarkko

