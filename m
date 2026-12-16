Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0567606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ez6Sk8bC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi38cdu0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7FMVt5vyPnov4elrMHKM2wN3W1my7deW/HASJhB9eVI=; b=Ez6Sk8bC/2SGOKhzfQJDo1jLtD
	Jr5vyoos9pKxYnKT8i6dNhBsHO6CSVWzCOnUSJBwBtP0l/7XaqcSNhIuFygHyU6P4sX6r93bA431a
	sw7MewrP5S4lg3BN/r9Jjof4TfeqMo1Cl24h5nd+l5+TvnKvuxL4hbEJ+03kPnbeecTNTDydoNGcx
	1nQ/QbMIUoO23sgxKfpOgKGZmz1McnnzVwHZiJ5DJCbYBl4w852wSUxv6Cvna4Q+CclzqRnfL8vcj
	rdne0DMBJIuJWila+Bd/+l1dcjJFOfvcvw1BmFy0ZhhZ0yKJ/siAFYRqvYyElACzNi8gBFsJwULe0
	SGN0d3FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrxg-0000000EPg5-0sn0;
	Wed, 16 Dec 2026 16:34:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrxc-0000000EPfe-2kMQ
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:34:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id EC86F4138A;
	Wed, 16 Dec 2026 16:34:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 44F481F00936;
	Wed, 16 Dec 2026 16:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438875;
	bh=7FMVt5vyPnov4elrMHKM2wN3W1my7deW/HASJhB9eVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qi38cdu0U24JNTq40QeCuxX2tZVAVhQl8QeVcHW4pzpsnv4O0lLgD8LwwMhvf1lEB
	 H4vPGMvY7uV4EA/IZAMNQfN1k+vAm1B/RYIqUZ+Ll7oeJYVJLCQ+o+eYz6jKdctyHa
	 cULQlUGsV46LzdnpNmfVcLpuPs057+oZ7Ayn5OL6GVLEkhikD4WVFtaUnpxmVpZ0OF
	 gV6rzIKUYZWb7LsTGH7Et19uBaClPt1VINXUaTH8GmoHvP0mmiMdCVMA6gFKOWHgMd
	 lPcgr0TbJ688E6tXoRuSM632U7Re7CHi27gVwPMOvKgwpQEKvlNQWZJetGbzXqDqgn
	 x3EbYV0vyHjrA==
Date: Wed, 16 Dec 2026 18:34:31 +0200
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayK9l0TcYe5_hN0A@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:04:00PM +0100, Hannes Reinecke wrote:
> Hey all,
> 
> the current NVMe authentication code is using a hand-crafted key
> structure; idea was to have the initial implementation with a minimal
> set of dependencies.
> (And me not having a good grasp on how to use the kernel keyring :-)
> That had the drawback that keys always had to be specified on the
> nvme-cli commandline, so the use of pre-populated keys (eg from an
> external key store) is not possible.
> 
> So this patchset switches the authentication code over to use
> 'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
> (namely argument to 'nvme connect') remain the same, but the key data
> is converted into keys which are stored as a new key type 'dhchap' with
> a random UUID as description in the .nvme keyring.
> Pre-populated keys on the host side can be specified by using the new
> settings 'kxchap_host_key' and 'kxchap_ctrl_key', which accepts a key
> serial as argument. Once pre-populated keys are used the keys themselves
> cannot be exchanged; if a key rotation is requested the keys themselves
> need to be updated via 'keyctl update', and the key serial needs to
> be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
> to start re-authentication.
> For the target side the configuration interface stays the same, only the
> 'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
> key serial, too. Once a new key is written into the configfs attribute
> the old key gets invalidated so that any currently running authentication
> is not interrupted.
> 
> The entire patchset can be found at
> git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
> branch dhchap-keyring.v9
> 
> As usual, comments and reviews are welcome.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
> Changes in v9:
> - Rework to drop the key description argument.
> - Use 'lookup_user_key' as suggested by Eric Biggers
> - Use 'struct key' to pass key references
> - Reshuffle patches
> - Link to v8: https://lore.kernel.org/r/20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org
> 
> Changes in v8:
> - Included fixes from sashiko
> - Separated out 'psk' and 'dhchap' keytype in separate files
> - Link to v7: https://lore.kernel.org/r/20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org
> 
> Changes in v7:
> - Fixup next round of issues from sashiko
> - Modify to use key_serial_t instead of 'struct key' to pass key references
> - Include suggestions from Martin Belanger
> - Link to v6: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v6-0-5082a49715ab@kernel.org
> 
> Changes in v6:
> - Fixup next round of issues from sashiko
> - Fixup kbuild robot issues
> - Link to v5: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v5-0-81eefb4c0724@kernel.org
> 
> Changes in v5:
> - Fixup issues found by sashiko
> - Link to v4: https://lore.kernel.org/r/20261120-dhchap-keyring-v4-v4-0-5f8c7d9926ee@kernel.org
> 
> ---
> Hannes Reinecke (11):
>       nvme-auth: modify nvme_auth_transform_key() to return status
>       nvme-keyring: use user_describe()
>       nvme-keyring: drop nvme_tls_psk_revoked()
>       Documentation/security/keys: fixup function name
>       nvme-auth: wait for authentication to finish when changing keys
>       nvme-common: Separate out keytype 'psk'
>       nvme-keyring: add 'dhchap' key type
>       nvme-auth: switch to use 'struct key'
>       nvme: parse dhchap keys during option parsing
>       nvmet-auth: parse dhchap key from configfs attribute
>       nvme-auth: distinguish between generated and pre-provisioned keys
> 
>  Documentation/ABI/stable/sysfs-nvme  |  22 +++
>  Documentation/security/keys/core.rst |   2 +-
>  MAINTAINERS                          |   2 +
>  drivers/nvme/common/Kconfig          |  14 ++
>  drivers/nvme/common/Makefile         |   4 +
>  drivers/nvme/common/auth.c           | 197 +++++++------------
>  drivers/nvme/common/keyring.c        | 186 +++++++-----------
>  drivers/nvme/common/keytype_dhchap.c | 363 +++++++++++++++++++++++++++++++++++
>  drivers/nvme/common/keytype_psk.c    | 122 ++++++++++++
>  drivers/nvme/host/Kconfig            |   3 +-
>  drivers/nvme/host/auth.c             | 164 +++++++++++-----
>  drivers/nvme/host/fabrics.c          | 166 +++++++++++++---
>  drivers/nvme/host/fabrics.h          |  14 +-
>  drivers/nvme/host/nvme.h             |   6 +-
>  drivers/nvme/host/sysfs.c            | 341 ++++++++++++++++++++++++++------
>  drivers/nvme/host/tcp.c              |  23 ++-
>  drivers/nvme/target/Kconfig          |   3 +-
>  drivers/nvme/target/auth.c           | 208 ++++++++++++--------
>  drivers/nvme/target/configfs.c       |  86 +++++++--
>  drivers/nvme/target/nvmet.h          |  15 +-
>  drivers/nvme/target/tcp.c            |  13 +-
>  include/linux/nvme-auth.h            |  15 +-
>  include/linux/nvme-keyring.h         |  44 ++++-
>  23 files changed, 1487 insertions(+), 526 deletions(-)
> ---
> base-commit: 68099cf27253a8c89d703a282d3d811446d9453b
> change-id: 20261120-dhchap-keyring-v4-09f0bac1d8c5
> 
> Best regards,
> -- 
> Hannes Reinecke <hare@kernel.org>
> 

I'll reflect this a bit against my TPMKey policy patch set. It's
a really good timing for these NVMe patches, as per where my personal
endeavours go i.e., I'm a motivated reviewer, and this is a great
timing for this.

https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=tpm2-policy

Br, Jarkko

