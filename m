Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B55606A682
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAtptLdl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2PfqHFi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GeEFEqwE/Jx9C6Vr0rxGtQgYN4SRZXbbeI+xZHAAkUc=; b=TAtptLdluUbJrYPDbI34xZ/Pal
	McT7dhvN7pq+tsJkzCwCd2GkRiKgRYdfsvvBgR9aSBgBCveRsyQs/gE3Q7hwHiPgIsdmKz1QqclSf
	f0R256XVkjwH0I/LOKvgmV0swa/RIldv6xejYO41GpBC3bSjlGDANMLgjMz+eRda5zKn51c8fyzZM
	p9GD4v9CCQ6IiBRZf/ztaHcW/2117A18AZ+3kQKmKFfWBvdjymzlhfRO3jyUH2kwe8Of1xAyp5FFL
	36bb9/qBJf7ulpokKgSED6Y5XKNatWPaOovU0CfmLAmRftPGKmGz/A42IN7HhvJbqzTDLI8w645/Y
	ibfaXwsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70H-0000000G5Dw-2WsI;
	Thu, 17 Dec 2026 08:38:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70G-0000000G5DK-0IDz
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:38:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 6E89A40A24;
	Thu, 17 Dec 2026 08:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CE10C1F00936;
	Thu, 17 Dec 2026 08:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496699;
	bh=GeEFEqwE/Jx9C6Vr0rxGtQgYN4SRZXbbeI+xZHAAkUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T2PfqHFiSXc41x/CZLn+3mdPLpMMcFQ609f7hjjJ7KaA6kuJWKMYpAMkwEJ+fMhO/
	 nL8o+uXsYB69MRWUM4JCD8CIipyZqQW5Hv/+8NAE/TYC1QdCFV0zsP41BPPsAKYsPU
	 eU1hCEmyH8+g/rv3nmlekJtKyeOnRYsb9NKvaGY5qg3q2aLKqzBChLlobmsjzJGxdH
	 swLg2d+SlhM+bzMCWvZJayuRgFIFt3DnbrAV+MMhjq9zIf9Y8bp+N0BuFWdqDwBSPU
	 GS0Y65yV+egJpqsXa+xJjSghf6OXA0YoFVqktv0N5blSlUA+jTpJR1POBgJLObtx5p
	 SSJDA6lBuZsxQ==
Date: Thu, 17 Dec 2026 10:38:15 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@suse.de>
Cc: Martin Belanger <martin.nvme.dev@gmail.com>,
	Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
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
Message-ID: <ayOfd_5tLFD30UI6@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
 <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
 <ayLjJVweTf-SlMY5@kernel.org>
 <ayLotkoKqplCNUgI@kernel.org>
 <c9679b24-c2a3-412a-b9cc-9560827cb076@suse.de>
 <ayOeFw4YZpWJYdBr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayOeFw4YZpWJYdBr@kernel.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:32:27AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 17, 2026 at 09:04:57AM +0100, Hannes Reinecke wrote:
> > On 12/16/26 8:38 PM, Jarkko Sakkinen wrote:
> > > On Wed, Dec 16, 2026 at 09:14:49PM +0200, Jarkko Sakkinen wrote:
> > > > On Wed, Dec 16, 2026 at 02:00:13PM -0500, Martin Belanger wrote:
> > > > > 
> > > > > 
> > > > > On 12/16/26 13:46, Jarkko Sakkinen wrote:
> > > > > > I think it would make sense to support provisioning a dhchap key from an
> > > > > > encrypted key backed by a TPM trusted key.
> > > > > 
> > > > > Some background on where the keys come from today. nvme-cli has a
> > > > > daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
> > > > > them from a KMS (over KMIP) or from systemd credentials. A systemd
> > > > > credential can be bound to the TPM, including a PCR policy.
> > > > > 
> > > > > The plaintext is in user space for a short time in both cases. With your
> > > > > proposal, nvme-keysd could load an encrypted blob instead, and only the
> > > > > kernel would see the plaintext. That would help for locally stored keys.
> > > > > With a KMS, the secret arrives in user space anyway.
> > > > > 
> > > > > I think this can be a follow-up: another way to create a dhchap key,
> > > > > while the NVMe code still finds the key by its serial. Hannes, do you
> > > > > agree?
> > > > 
> > > > Thanks for very thoughtful response. The amount of work I request
> > > > is the amount of making it possible to extend the feature later;
> > > > or not doing anything that would block that path.
> > > > 
> > > > Keep in mind that I've not done a detailed look at your code, so
> > > > this a non-factual concern in that sense :-) I'll do this part
> > > > too later on.
> > > 
> > > With dm-crypt, trusted keys is the direction where we are at my work we
> > > are considering shifting the school laptop org-provisioning process
> > > (only provisioned laptops get to the cloud).  It's just so flexible at
> > > initramfs when you can pass on a serial gotten from payload.pem to
> > > dm-crypt, and after that just drain the trusted key out, and let the
> > > boot process continue forward.
> > > 
> > > I.e., while you can throttle your way out with e.g., /dev/tpmrm0,
> > > it's also management/flexibility update for all of this (which
> > > often tends to translate into better security overall).
> > > 
> > The only 'real' restriction with these patches is that keys are
> > lookup up by serial number in the session keyring via
> > user_key_lookup(). If that works with trusted keys we're good.
> > If not we'll have to work on that, but as a separate patchset.
> > With the current patchset we only should ensure that we don't
> > conflict with your series.
> 
> I don't believe there is conflict. Trusted keys are regular kernel keys,
> and lookup_user_key() is agnostic to the key type.
> 
> Once instantiated, it is just a trusted key with a serial number, as
> before.

One use case that is simply not possible with /dev/tpmrm0 is that
policy-enhanced trusted keys could be also passed to kernel before
it starts running from firmware/bootloader as a PEM blob. It is
not part of my patch set but it sets basic enablers for this.

And generally I think it would be pretty ideal world is basic
platform tied block device unlocking applications would not
require a huge stack but you could get that with not much
else than just kernel.

Br, Jarkko

