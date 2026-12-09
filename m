Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0433606A320
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 03:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKefQ6rH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4ZsdOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kz1gAxxp6ryF/V4V300jTncNqsNCAY9JqwG3SB6xn+8=; b=aKefQ6rHAS4oXuwyXzjX79j4D9
	xemJzKYTqAb/8LoTrCtWuW6DwE5BiisvZzhOxXpWufBlc4T+VEpuUFclDfHPtk8zCFjYSwgXA/BHC
	zlbQw8M62yakr0HQm5O6VHykSSPsxV4e/wqTq9N6WzryMBEWCiWAz20a2sLbwYfR/MhmfaKLnMKR4
	oMuNHySFm6qR4Eoo6zLQnFBs9aq81vxk62cAzxmgwEQWX0yFfguYT5sPlAqu0FXO8GZM3CH1WRVuN
	fIqDKS7Ior4o0M2wUMFpObJZI8STCHibf9W0fLysjg0kT0cntF7e5L9GlAm6yllvY8NpBJwwH1H2p
	/YNW3Yjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8gZ-0000000Ao3K-2Z0E;
	Wed, 09 Dec 2026 03:49:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8gY-0000000Ao3D-0FGk
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 03:49:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12D1D601FA;
	Wed,  9 Dec 2026 03:49:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358C31F0092B;
	Wed,  9 Dec 2026 03:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788180;
	bh=kz1gAxxp6ryF/V4V300jTncNqsNCAY9JqwG3SB6xn+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uk4ZsdOm0tBslR4jhnarhFvObpcR2wrAvrekafnsPxYX4sF5AIA77IanBmVrS/66v
	 +HdWtWzjANw0W4hz1c1UyXRvt72NbEwkhYYYsfIYG+8vum8v91JITKwA4c9dB93aQ1
	 zoPF2lN5Vm1n45SFyvx2DOe6zJeOOFd33VmSuzTyTUtnPI3LhL33b04v2ICMcQ2pJH
	 99n1IilGTd3pBRBrEOCdlh+fDpScVSf6ohIDF9m9tpl/zTa0cccPeE4VHgqqofN/1s
	 swGcsUxKedwG3+ClheqEsbER7e9Th8SH3qaFmfye3zEFw30vvNgjHQDqg5QGf2xTr8
	 BSc+M53GHWZuw==
Date: Tue, 8 Dec 2026 19:49:38 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Martin Belanger <martin.nvme.dev@gmail.com>
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
Message-ID: <20261209034938.GE2380@sol>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 01:21:02PM +0100, Hannes Reinecke wrote:
> Hey all,
> 
> the current NVMe authentication code is using a hand-crafted key
> structure; idea was to have the initial implementation with a minimal
> set of dependencies.
> (And me not having a good grasp on how to use the kernel keyring :-)
> That had the drawback that keys always had to be specified on the
> nvme-cli commandline, which is far from ideal from a security standpoint.
> 
> So this patchset switches the authentication code over to use
> 'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
> (namely argument to 'nvme connect') remain the same, but the key data
> is converted into keys which are stored as a new key type 'dhchap' with
> a random UUID as description in the .nvme keyring.
> 
> With this I have updated the dhchap arguments to 'nvme connect' and
> the configfs interface to either be the keydata (ie the original
> interface), a key description, _or_ a key serial referring to a
> pre-populated dhchap key in the kernel keyring. This allows for external
> provisioning of keys and avoids the security risk from having to specify
> the key data on the kernel commandline.
> 
> The entire patchset can be found at
> git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
> branch dhchap-keyring.v8
> 
> As usual, comments and reviews are welcome.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

This seems to have left most of the things we discussed on v6
unaddressed.  The cover letter also omits the real motivation(s).

- Eric

