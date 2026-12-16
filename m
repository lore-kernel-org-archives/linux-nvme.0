Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9B8606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jL0m/wo7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jontTx0o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fSzPX2/tF0580BEODj+PuYJlioXVAfs6+JGAVIXVhEw=; b=jL0m/wo78/JK2irT/8w4IKXExg
	fP4RrGwKjstAqL0wONfwiQ1W7wjEVYQvP6gMzLo8fp99YOJ6axF8q+I9IxwSiXGFNj712Kn6WR9EU
	9XsvvuiXvGWPYpfwVIzfmTCbxAxQkLzqZlE/XC9uBZUC46Wsr1sPGBGbn2d4PKyGbxrGRHlKk31J0
	tpDE6KtOa6yBznRKWtJy0yCJlzRFbBzuhCbHPnwZVJkESIfX1gbo1Sg/G9e2T3MVptTz6eC0ub4lL
	vyxEJcyAOJcCA90Mu+8ghddbEBx4DJDBMpwYieqMWCZuc9994aZ97tr9hMdeZiehHXUhT9LjpBix3
	xsGBdLXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduph-0000000ExVw-0lGL;
	Wed, 16 Dec 2026 19:38:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdupe-0000000ExTh-3aEU
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:38:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 84F3F45363;
	Wed, 16 Dec 2026 19:38:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DBD801F01565;
	Wed, 16 Dec 2026 19:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449914;
	bh=fSzPX2/tF0580BEODj+PuYJlioXVAfs6+JGAVIXVhEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jontTx0oc6FjJTCCd/fJGB4BC692y9J4FdSGnH1H0jwesa8w7FhlKMyTDx+3AXjlb
	 d4JYfVvkqrDZrc9ms35B1gaM2MP7qFLDGQfbdXfOApzLRgMuPkRsrfwesrjId0gXUc
	 wel+2hPCySYm/nMQSUeYiwllp7e6r178ykXMJf1wXPK3fpRC+gtKAVNFEL0InrB1yN
	 4n52q5Z+AV2Q1RlOYXS6hXLvmuuGNv4I0pbj9b2kxK9IT5Evyd6RqY9mdoHgLqZ+y/
	 AaWMz1no9Evsz4sOTxG/k1sjQ0MWRT8TV/C2S2Hb8ayzQ1CtImv1paSyAhD65xU+zS
	 bVg7+pW73OsSw==
Date: Wed, 16 Dec 2026 21:38:30 +0200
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
Message-ID: <ayLotkoKqplCNUgI@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLjJVweTf-SlMY5@kernel.org>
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

On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> > 
> > 
> > On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > > I think it would make sense to support provisioning a dhchap key from an
> > > encrypted key backed by a TPM trusted key.
> > 
> > Some background on where the keys come from today. nvme-cli has a
> > daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> > them from a KMS (over KMIP) or from systemd credentials. A systemd
> > credential can be bound to the TPM, including a PCR policy.
> > 
> > The plaintext is in user space for a short time in both cases. With your
> > proposal, nvme-keysd could load an encrypted blob instead, and only the
> > kernel would see the plaintext. That would help for locally stored keys.
> > With a KMS, the secret arrives in user space anyway.
> > 
> > I think this can be a follow-up: another way to create a dhchap key,
> > while the NVMe code still finds the key by its serial. Hannes, do you
> > agree?
> 
> Thanks for very thoughtful response. The amount of work I request
> is the amount of making it possible to extend the feature later;
> or not doing anything that would block that path.
> 
> Keep in mind that I've not done a detailed look at your code, so
> this a non-factual concern in that sense :-) I'll do this part
> too later on.

With dm-crypt, trusted keys is the direction where we are at my work we
are considering shifting the school laptop org-provisioning process
(only provisioned laptops get to the cloud).  It's just so flexible at
initramfs when you can pass on a serial gotten from payload.pem to
dm-crypt, and after that just drain the trusted key out, and let the
boot process continue forward.

I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
it's also management/flexibility update for all of this (which
often tends to translate into better security overall).

Br, Jarkko

