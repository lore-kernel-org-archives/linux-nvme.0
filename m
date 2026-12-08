Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB088606A688
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YXk1sMhl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mG4Mqc25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xj1AS1pRjCTAFbDQoV7yVhWYeQVfD6BVAMQj0Omy9jM=; b=YXk1sMhl4lNNyuRYgJB+qtcQOJ
	zTPZ9Aa4a0mmkROngRxxHTTYMOUXZylugMPOPH8Vr5/gTX24QVQXf7NcuWI1VjpAJA9plK9ln+Fd8
	qhyy0+RRhVfZek6DQDdT+ftegXPL9lxuDxJ4AlXYGxQ7uSg7VNvthWyN/I1tSCbjMT9R4QmaLou5W
	W2L5BJRG+3rPrU/E7x4OEZ5moQnZdKYPuceGN4tV0XI2QkXQL9ZpwFa3HqxZtYt9uMqzljgcicpV+
	QKLyiAN8hprZNYTm5ZBimJrgzx8OAkHXwaWqZ1dRc8n2O70/GkVlQE4D2qlugojZxWkxw2oUlA/SC
	+6lqJ7Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCG-00000008v8J-2MTm;
	Tue, 08 Dec 2026 12:21:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCC-00000008v87-1dxs
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:21:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7051161D99;
	Tue,  8 Dec 2026 12:21:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246B61F00936;
	Tue,  8 Dec 2026 12:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732483;
	bh=xj1AS1pRjCTAFbDQoV7yVhWYeQVfD6BVAMQj0Omy9jM=;
	h=From:Subject:Date:To:Cc;
	b=mG4Mqc25ThI/vVgJew2FnsRmu/jVzIPW/JHe4s3qha4uSWP/ud50KHxiQ4NEE2JKT
	 jUENg/3c1sEDz9sizMxE5OdLpvAOG7ixVkqOvR/Tl7dNLxSsr9QDlzvypOX7lBB3av
	 kmeiBvamCuVTGngrPD9t1kDZQjA1vLXbpX1Yn2HbBxfSc+Wlluq18pqLZQk8VAaiC6
	 HHgTX29RSQAKvPet8c7Rw1BXsPBTHWo2IAEgTE4/9NmmeFKxkexEMHqEfr2//GdKj/
	 85nKAvRkzXHZHLanxmYEoAKkA3W62M44iRgKuXWH99KhgQDrlKiBX04gXUtUSnL9/a
	 gzJNP5ZZ1vu+w==
From: Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
Date: Tue, 08 Dec 2026 13:21:02 +0100
Message-Id: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC/2F2sC/4XOTQqDMBAF4KuUrJuSxPzZVe9RuohxosGikhSpi
 HdvdGVR2uV7MN+bCUUIHiK6niYUYPDRd20K+nxCtjZtBdiXKSNGmKSUEVzWqe9xA2PwbYUHjkn
 uSGEsLbUVKN31AZx/r+b9kXLt46sL4zox8KX9pS0gFk5bVeY5kwC3BkILz0sXKrRwg9gS2REhE
 qEpgCu4JYrxHSH/EnL5gmhmeK6oMMWOUFtCHhEqEQA8086BEUx9EfM8fwB7MopmfAEAAA==
X-Change-ID: 20261120-dhchap-keyring-v4-09f0bac1d8c5
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=4531;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=xZuz2+ejiZYz7jcGzkEXaH28ZBnr1hkU9oXHtBRQyn4=;
 b=b39igRIjQxSFe9SOBTZobB9h6n3Xjwk90djpF5C2IDMnZcoHE78BBeTXrurPiSVqJDAY9YKum
 WBmr553ELlFAkRN19KyznIeO136YjAyoH25WsdaEpaCfUg78ZH6QiMZ
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=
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
X-Spam-Status: No, score=-24.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey all,

the current NVMe authentication code is using a hand-crafted key
structure; idea was to have the initial implementation with a minimal
set of dependencies.
(And me not having a good grasp on how to use the kernel keyring :-)
That had the drawback that keys always had to be specified on the
nvme-cli commandline, which is far from ideal from a security standpoint.

So this patchset switches the authentication code over to use
'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
(namely argument to 'nvme connect') remain the same, but the key data
is converted into keys which are stored as a new key type 'dhchap' with
a random UUID as description in the .nvme keyring.

With this I have updated the dhchap arguments to 'nvme connect' and
the configfs interface to either be the keydata (ie the original
interface), a key description, _or_ a key serial referring to a
pre-populated dhchap key in the kernel keyring. This allows for external
provisioning of keys and avoids the security risk from having to specify
the key data on the kernel commandline.

The entire patchset can be found at
git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
branch dhchap-keyring.v8

As usual, comments and reviews are welcome.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
Changes in v8:
- Included fixes from sashiko
- Separated out 'psk' and 'dhchap' keytype in separate files
- Link to v7: https://lore.kernel.org/r/20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org

Changes in v7:
- Fixup next round of issues from sashiko
- Modify to use key_serial_t instead of 'struct key' to pass key references
- Include suggestions from Martin Belanger
- Link to v6: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v6-0-5082a49715ab@kernel.org

Changes in v6:
- Fixup next round of issues from sashiko
- Fixup kbuild robot issues
- Link to v5: https://lore.kernel.org/r/20261123-dhchap-keyring-v4-v5-0-81eefb4c0724@kernel.org

Changes in v5:
- Fixup issues found by sashiko
- Link to v4: https://lore.kernel.org/r/20261120-dhchap-keyring-v4-v4-0-5f8c7d9926ee@kernel.org

---
Hannes Reinecke (15):
      nvme-auth: modify nvme_auth_transform_key() to return status
      nvme-keyring: use user_describe()
      nvme-keyring: drop nvme_tls_psk_revoked()
      Documentation/security/keys: fixup function name
      nvme-common: Separate out keytype 'psk'
      nvme-keyring: add 'dhchap' key type
      nvme-auth: switch to use 'struct key'
      nvme: parse dhchap keys during option parsing
      nvmet-auth: parse dhchap key from configfs attribute
      nvme: allow to pass in key description as dhchap secret
      nvme-auth: allow to specify the key by key serial
      nvme-auth: wait for authentication to finish when changing keys
      nvme-fabrics: allow to pass in keyring by name
      nvme-auth: allow to update pre-provisioned keys
      nvmet-auth: do not allow to change pre-provisioned keys

 Documentation/ABI/stable/sysfs-nvme  |  10 ++
 Documentation/security/keys/core.rst |   2 +-
 MAINTAINERS                          |   6 +-
 drivers/nvme/common/Kconfig          |  13 ++
 drivers/nvme/common/Makefile         |   4 +
 drivers/nvme/common/auth.c           | 232 +++++++++++++--------------
 drivers/nvme/common/keyring.c        | 202 ++++++++++-------------
 drivers/nvme/common/keytype_dhchap.c | 300 +++++++++++++++++++++++++++++++++++
 drivers/nvme/common/keytype_psk.c    | 124 +++++++++++++++
 drivers/nvme/host/Kconfig            |   2 +-
 drivers/nvme/host/auth.c             | 167 +++++++++++++------
 drivers/nvme/host/fabrics.c          | 162 ++++++++++++++-----
 drivers/nvme/host/fabrics.h          |  12 +-
 drivers/nvme/host/nvme.h             |   6 +-
 drivers/nvme/host/sysfs.c            | 289 ++++++++++++++++++++++++++-------
 drivers/nvme/host/tcp.c              |  23 ++-
 drivers/nvme/target/Kconfig          |   3 +-
 drivers/nvme/target/auth.c           | 220 +++++++++++++++----------
 drivers/nvme/target/configfs.c       |  82 ++++++++--
 drivers/nvme/target/nvmet.h          |  15 +-
 drivers/nvme/target/tcp.c            |  13 +-
 include/linux/nvme-auth.h            |  17 +-
 include/linux/nvme-keyring.h         |  49 +++++-
 23 files changed, 1429 insertions(+), 524 deletions(-)
---
base-commit: 68099cf27253a8c89d703a282d3d811446d9453b
change-id: 20261120-dhchap-keyring-v4-09f0bac1d8c5

Best regards,
-- 
Hannes Reinecke <hare@kernel.org>


