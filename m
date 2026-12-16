Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267AF606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CKAOmadF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oet5sjFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OhJFWG1Z6gS7duwPPyTt5yQumds1wLPvmOBB8Vy+L0c=; b=CKAOmadFookZ4GEvdNLKW2bKNV
	RajYSdO39dJv+t1p0Z+Z8zLPAfdO5Zh+ssDUZn9ViBOCgLU4qyFGVUVwQJ3u8bo5y5CNTIWrkk2H5
	AqrWBS0auJUytfLh7rgmzhDiSuizRjbVYXkhhRhGq3jiNYipBf082o/DlSOGR8PR1yOy7J9Y8O0DH
	meRE9I5NwpnaBh2ObMSY9LmHL9IuEO+fVBPIZByZXkJqGQ/XTtNWrB+uxet+1fQaazVntF64jQuvv
	DpvbsSgu04F5Gusyozyt+LQW+my+OwyDlYPxRC0G0dPkGu0EX3h5MeddvtkydS7xx18SOGLZP7gId
	aOqzjMLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr5H-0000000ECnd-3AJt;
	Wed, 16 Dec 2026 15:38:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr5E-0000000ECn1-3hbC
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:38:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 42FDB40B04;
	Wed, 16 Dec 2026 15:38:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 847AA1F00936;
	Wed, 16 Dec 2026 15:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435504;
	bh=OhJFWG1Z6gS7duwPPyTt5yQumds1wLPvmOBB8Vy+L0c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oet5sjFWfK6DWq9TUySXENo01mFW1JQq9fonFa8dEhULQN6K16rA09gpk2GcFSze+
	 3BG57jXbYZixIIKsBd1yIsMpXjtmbxzNpVbr6dSnHTrFrncCERi5gEo/TSGnd+eFvO
	 7btbwiEnsMbdWeW6MCnItldT/0s+XpKZbcwEON5kMAktqFhPnuVmwaLIZdYivdk6B6
	 +LGfJXx68oTvp7d/+FFenz97PWkhhB+6CyPYmvc94DVxTpk3UVC8m3VfOeuPLfjx6A
	 dUAvgcBw+/gC29zEA2Q/ArcKfLs4XQwezEmvN93yw7k9fq+82rUTnak/YmNJKStxd3
	 4dPfO580nywUQ==
Date: Wed, 16 Dec 2026 17:38:19 +0200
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
Subject: Re: [PATCH v9 07/11] nvme-keyring: add 'dhchap' key type
Message-ID: <ayKwaxW4ZSkPc6tE@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
 <ayKvMc_2DtaacWAn@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKvMc_2DtaacWAn@kernel.org>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:33:10PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 01:04:07PM +0100, Hannes Reinecke wrote:
> > Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> > Keys are stored with a 'user-type' compatible payload, such
> > that one can use 'user_read()' to access the raw contents
> > and the 'read()' callback to get the base64-encoded key
> > data in the DH-HMAC-CHAP secret representation.
> > 
> > With the upcoming keystore rework each key will hold a
> > reference on the associated keytype, so we cannot have the
> > keyring and the keytype definitions in the same file.
> > So implement keytype 'dhchap' in a separate module to avoid
> > circular dependencies.
> > 
> > Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> Great, you go this i.e., it should be along the lines key type
> dead removal compatible way to add key type :-) It is something
> I did for v4.5 timeline but decided to postpone v4.6 because
> dropping assoc_array was enough for one release cycle.
> 
> I don't give yet r-by, as did not check the code yet in detail
> but the basic package is what we want.

I take my review comment also as a review comment for my patch set
because it is good to document what we expect when defining a new key
type:

1. Own LKM for each key type so that it can be bound from keys.
2. If a subsystem maintains a key cache of its own, it ought to
   drain that before phasing out.

Br, Jarkko

