Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9DD606A32F
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b3K0oLD4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBpApFS7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ExQCMsK8RjO7vrZvLynkZQ2nuX5jUs2um/sc/zqIjJ4=; b=b3K0oLD4dXMpK8
	ae/FAkTJBTeUDauTntPDmJOCQWyUm2INk0DSJD1S/1RGTEwKsUcKw0nJN2vb3Y3Yzc10933+gXjV6
	Yw34BueJDIFVNLz49NAzHzf/kLh9VjxjPM5HEoF7BEJ1X+JvtUwjWOk1jIHNRWaEbBIUa4sDr1qD5
	SO/AU2BhNgW64XG72iRXrjeOkFLzrWeMGHDxG2XHrj5VMVV1bCIEsm70FINu09cEfdxFnl8YW7xq4
	I8mYfaHFJfyFP2ZPliFhF3kBCOF3GOc38jSvLBM1hHJ/zbIkZDyNS1IrsGMx0PySi5T63qO9aZ/vJ
	kj35mfH8jRhkjBgHfVhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauWS-00000008yy6-0N4k;
	Tue, 08 Dec 2026 12:42:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauWQ-00000008yxQ-1O3k
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:42:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87546625A3;
	Tue,  8 Dec 2026 12:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54B21F00A04;
	Tue,  8 Dec 2026 12:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733737;
	bh=ExQCMsK8RjO7vrZvLynkZQ2nuX5jUs2um/sc/zqIjJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBpApFS7ql1QlPu0y9eiS3A6DC1ETst7CKI59F/UEkH448//f0fH5x2Epifd7PkrO
	 hZNmXZ6bhCc+ITtYbtvO61xd9XP5JUWsXOcZmkRGdvN285Hu/cK4brq6fPO6HqYUjP
	 a4Xq16yQ7X0c47jzqMap/YBTt32M6J/1QmjX+v1AbwopklSKOszRB8snorwarq8xBh
	 R7ULzA5QBGrhwLpAKqQw2Q2dI4cJmRhqlOeMy/nQ/M3bXlRT9H3aAQfWD9MrRd9NxM
	 NpfDEtWhb6NZTa1/8WqL75iShYUN8ayYG8+oaiZj0Nsd0SaN/5SWyjAN47mHO3wDig
	 UZ/euX4mi16/g==
Message-ID: <sashiko-outbox-256488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/15] nvme-common: Separate out keytype 'psk'
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-5-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-5-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:42:16 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-common: Kconfig inversion breaks vmlinux link with modular
  keytype_psk
- [High] nvme: missing NVME_KEYTYPE_PSK select in NVME_FABRICS breaks
  vmlinux link
- [High] nvmet: removing NVME_KEYRING select from NVME_TARGET breaks
  vmlinux link
- [Low] nvme-common: MAINTAINERS typo keytype-psk.c and orphaned common
  files
- [Low] nvme-common: unnecessary CRC32 select and unused headers in
  keytype_psk.c
--

commit b8749bfec74772457bea0b029b516b4cf7a0ba04
Author: Hannes Reinecke <hare@kernel.org>

nvme-common: Separate out keytype 'psk'

This commit moves the 'psk' keytype definition, lookup, and validation
helpers from drivers/nvme/common/keyring.c into a separate
drivers/nvme/common/keytype_psk.c module controlled by
CONFIG_NVME_KEYTYPE_PSK.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065d..c69ba4d35d7f3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20041,7 +20041,6 @@ F:	Documentation/ABI/stable/sysfs-nvme
>  F:	Documentation/admin-guide/nvme-multipath.rst
>  F:	Documentation/fault-injection/nvme-fault-injection.rst
>  F:	Documentation/nvme/
> -F:	drivers/nvme/common/
>  F:	drivers/nvme/host/
>  F:	include/linux/nvme-*.h
>  F:	include/linux/nvme.h
> @@ -20051,10 +20050,14 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/auth.c
> +F:	drivers/nvme/common/keyring.c
> +F:	drivers/nvme/common/keytype-psk.c
>  F:	drivers/nvme/host/auth.c
>  F:	drivers/nvme/target/auth.c
>  F:	drivers/nvme/target/fabrics-cmd-auth.c
>  F:	include/linux/nvme-auth.h
> +F:	include/linux/nvme-keyring.h

[Severity: Low]
There is a typo in drivers/nvme/common/keytype-psk.c (the file created is
drivers/nvme/common/keytype_psk.c with an underscore), which breaks
scripts/get_maintainer.pl --self-test.

Removing F: drivers/nvme/common/ without matching the remaining files also
orphans Kconfig, Makefile, .kunitconfig, and tests/auth_kunit.c under
drivers/nvme/common/.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index f1639db65fd38..6c93ecd984ba4 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -4,6 +4,12 @@ config NVME_KEYRING
>         tristate
>         select KEYS
> =20
> +config NVME_KEYTYPE_PSK
> +       tristate
> +       select KEYS
> +       select CRC32
> +       select NVME_KEYRING
> +

[Severity: High]
Does this select direction allow CONFIG_NVME_KEYRING=3Dy with
CONFIG_NVME_KEYTYPE_PSK=3Dm, breaking the vmlinux link?

nvme_tls_psk_default() in drivers/nvme/common/keyring.c calls
nvme_tls_psk_lookup() under IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK), while
keytype_psk.c calls no symbols from keyring.c.

With CONFIG_BLK_DEV_NVME=3Dy, CONFIG_NVME_HOST_AUTH=3Dy (forcing
CONFIG_NVME_KEYRING=3Dy), CONFIG_NVME_TCP=3Dm, and CONFIG_NVME_TCP_TLS=3Dy,
CONFIG_NVME_KEYTYPE_PSK evaluates to m.  Built-in keyring.o then fails
to link vmlinux with an undefined reference to nvme_tls_psk_lookup().

[ ... ]

> diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keyt=
ype_psk.c
> new file mode 100644
> index 0000000000000..71c48409e8027
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_psk.c
> @@ -0,0 +1,124 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
> + */
> +
> +#include <linux/module.h>
> +#include <linux/crc32.h>
> +#include <linux/base64.h>
> +#include <linux/unaligned.h>
> +#include <linux/seq_file.h>
> +#include <linux/key-type.h>
> +#include <keys/user-type.h>
> +#include <linux/nvme.h>
> +#include <linux/nvme-tcp.h>
> +#include <linux/nvme-keyring.h>

[Severity: Low]
keytype_psk.c does not use linux/crc32.h, linux/base64.h,
linux/unaligned.h, linux/seq_file.h, or linux/nvme-tcp.h.  Similarly,
config NVME_KEYTYPE_PSK in drivers/nvme/common/Kconfig selects CRC32
unnecessarily, pulling it into NVMe target-only TLS builds.

[ ... ]

> diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
> index 31974c7dd20c9..b9efd66cec99c 100644
> --- a/drivers/nvme/host/Kconfig
> +++ b/drivers/nvme/host/Kconfig
> @@ -103,6 +103,7 @@ config NVME_TCP_TLS
>  	select NET_HANDSHAKE
>  	select KEYS
>  	select TLS
> +	select NVME_KEYTYPE_PSK
>  	help
>  	  Enables TLS encryption for NVMe TCP using the netlink handshake API.

[Severity: High]
Can built-in fabrics.o fail to link against nvme_tls_psk_validate_key()
when CONFIG_NVME_FABRICS=3Dy and CONFIG_NVME_TCP=3Dm?

Because NVME_TCP_TLS is a bool depending on tristate NVME_TCP, selecting
NVME_KEYTYPE_PSK here evaluates to m when CONFIG_NVME_TCP=3Dm and
CONFIG_NVME_TCP_TLS=3Dy.

config NVME_FABRICS still selects NVME_KEYRING if NVME_TCP_TLS, not
NVME_KEYTYPE_PSK.  When CONFIG_NVME_FABRICS=3Dy (for example via
CONFIG_NVME_RDMA=3Dy), nvmf_parse_key() in built-in fabrics.o references
modular nvme_tls_psk_validate_key() and breaks the vmlinux link.

> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
> index 69bde270115e2..0346c1b0b4254 100644
> --- a/drivers/nvme/target/Kconfig
> +++ b/drivers/nvme/target/Kconfig
> @@ -4,7 +4,6 @@ config NVME_TARGET
>  	tristate "NVMe Target support"
>  	depends on BLOCK
>  	select CONFIGFS_FS
> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
>  	select KEYS if NVME_TARGET_TCP_TLS
>  	select SGL_ALLOC
>  	help
> @@ -99,6 +98,7 @@ config NVME_TARGET_TCP_TLS
>  	depends on NVME_TARGET_TCP
>  	select NET_HANDSHAKE
>  	select TLS
> +	select NVME_KEYTYPE_PSK
>  	help
>  	  Enables TLS encryption for the NVMe TCP target using the netlink hand=
shake API.

[Severity: High]
Does removing select NVME_KEYRING from NVME_TARGET break the vmlinux link
when CONFIG_NVME_TARGET=3Dy, CONFIG_NVME_TARGET_TCP=3Dm, and
CONFIG_NVME_TARGET_TCP_TLS=3Dy?

Because NVME_TARGET_TCP_TLS depends on tristate NVME_TARGET_TCP,
selecting NVME_KEYTYPE_PSK here leaves both CONFIG_NVME_KEYTYPE_PSK and
CONFIG_NVME_KEYRING as m.

Built-in nvmet then fails to link vmlinux with undefined references to
nvme_keyring_id() in nvmet_ports_make() (and nvme_tls_psk_refresh() in
nvmet_auth_insert_psk() when CONFIG_NVME_TARGET_AUTH=3Dy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D5

