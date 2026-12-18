Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6751606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFkL/Dcb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at1w6L8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sjIJhx6X2lneotIqjy1KNPMcRQzVOM+brE3vMtcG6HA=; b=pFkL/Dcb36O3M+7sb6mQvji+mk
	JxlvfCwhAlV9u5KvUOVENkihNFY20Elw0ATHOiF3EHzS47XGHJaF5DGx1icDsaqwYSX9pfZT/Kug5
	eMDOgrn/j/5UfcB9CVSds6VP6V05lF5EFDljCqkEVAUXxO8m25WFzea0EdM1byV9XO86lYdWgJYKN
	rfX1a0c7GPTOJaph9fSiJtXkfgNnnCgg3umE3h2iq4J2Ofz9Dhh0TVUqNza0+7fX3/hlQo8KSNk3T
	NtM/OqhUkNT/A4zqDopIUkbIs8TPuZ2ngtUvIP7+kDgZSG/XSlcqLQgdZZmhbJmh47Nvjqun3FfFr
	bpV9G6Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXya-00000002aau-25En;
	Fri, 18 Dec 2026 13:26:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXyX-00000002aa1-22W0
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:26:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id BD0F360CDF;
	Fri, 18 Dec 2026 13:26:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EBE8A1F000DB;
	Fri, 18 Dec 2026 13:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600380;
	bh=sjIJhx6X2lneotIqjy1KNPMcRQzVOM+brE3vMtcG6HA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=at1w6L8kqll4xT6z102PFz/b5KEKaHBZ1oYnH8cGc2lOyx5MmbKoC0C0qcmcnyh0x
	 bhQUnFwKC1OBXo56Uv8BQvbAfIjCgWwFTuL9HlPyjryvXH2ZTfLhhfXdxbTtvEcK9H
	 Oaq86VTDwAj8F1Z6Uc7RwcnpjsYOAKamkSL1jQPYul5bOfUvXHItpWD/XJUBAKHrW0
	 30lBjg2KKIqbpI/6JeVr8Ksl5DNMRyYGkD53f90OZA5nkSADVDvPsXfa8WtA0WxsKj
	 a9IikCuLbh6DVlMQb2XTwjVec6AxwOD5+KgH2Zym3qlr+csUlXVjEtyo7tUb3yMCqN
	 ztpprnA21vNEw==
Date: Fri, 18 Dec 2026 15:26:16 +0200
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
Subject: Re: [PATCH v11 06/11] nvme-common: Separate out keytype 'psk'
Message-ID: <ayU0eJAYQuFHM1GT@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-6-4f55c49de35a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-dhchap-keyring-v4-v11-6-4f55c49de35a@kernel.org>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:58:35PM +0100, Hannes Reinecke wrote:
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So separate out keytype 'psk' to avoid circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Fully approve:

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Not yet sure if it will be v4.6. It's the earliest possible version.
I'll likely do a check after holidays where the subsystems are at that
point. All also depend how windy LLM storms are early next year.

Yeah, and also give subsystems time to adapt so that there would be
as few as possible at the time. I think this is even without those
fixes more stable construct.

Br, Jarkko

