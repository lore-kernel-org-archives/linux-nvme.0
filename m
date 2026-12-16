Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD47C606A322
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GCgzLBpH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsaUiaqZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D9hcBb1vLIC8xFVgtZZ7jm5zA5ARK9AUtC361m+eSAw=; b=GCgzLBpHLlAejK4cdaygRpftOO
	+F06MQR6I05pgzp+ph9EdGv5cKp1rG1DFEshOx9QN3/bGHGY7bfbCQk7ackFU6q59exF4ODY0H8E8
	tMBFWvas+jPyLS/Gtp/NIXVihCd3pzyEg/JvnmyGFU2B1SUpilueK81oUu2J5hwr9bxbiENn2Vysg
	94Hn3RqRyPvfuG2g+StQGkrL1CJBo3KUmBKbZX27nZFhdVg+CZknsjXQi129yi6bth/ZgnKyZJqLU
	0Y0HsUP8CvUe6VlAE9HFax+8suNnykaWcNCiYFhNEsU01vjoIJEwNZMj2F6Jso7VcUU0tFAXmK4dQ
	GbGhFCgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnk3-0000000DdfH-00OW;
	Wed, 16 Dec 2026 12:04:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnk1-0000000Ddey-2KoK
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:04:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EAC5062776;
	Wed, 16 Dec 2026 12:04:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66FE1F01562;
	Wed, 16 Dec 2026 12:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422656;
	bh=D9hcBb1vLIC8xFVgtZZ7jm5zA5ARK9AUtC361m+eSAw=;
	h=From:Subject:Date:To:Cc;
	b=LsaUiaqZkjJVt4uY6tYOtD0bAJqDCx+Z2s0AjmXEwpTAAUCb6VKlsjP2DJc5i3OJr
	 RISVa34/I2tU1LbB4ui+YAJR0e8SFREnEVcV8qVhSqTlwsyEEmDZve7wfudoxAcu/A
	 wZ30BkXt773ixk7KQ0/sVRYOHENijEV9UvRtXw5hq8/vk+PpicUk43HQHYO6Me36A+
	 QKsU7W09baPcu/NXYBzxfWTtdG9AONVinMkSt2k1Zm5NEIuD/vhtYHrn6LyN7NqDpK
	 h3m/IWOsfn1m60BJoHwHGpw6HnaCHG4smpBtiRO3mfGl+ag0mxAZ1D1/9XZEM8oJ7D
	 04UrJlpPNHwzg==
From: Hannes Reinecke <hare@kernel.org>
Subject: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
Date: Wed, 16 Dec 2026 13:04:00 +0100
Message-Id: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADB+ImsC/4XOTWrDMBAF4KsEraMgTfQz6qr3KFnI0sgWCXaQi
 0kIvnvlbJpg0y7fg/nePNhIJdPIPnYPVmjKYx76Gtx+x0Ln+5Z4jjUzEGCkBMFjV/srP9O95L7
 lk+LCJdH4ICMGzerdtVDKt6f5daq5y+P3UO7PiUkt7V/aAnKdMNjoHBiizzOVni6HobRs4Sb9S
 hy3CF0JlESpUUFYUCvC/EuY5QuB4JWzUvtmRdhXwmwRthJE6ogpkddgVwT+EiBwi8BKWGy0diB
 sVO/EPM8/HBxnjL8BAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=4977;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=sA35a864l2lVftvm9EFQ5Zm631qEBbyfk4JrqX+bq+s=;
 b=S0ApU+veMr8P9VOtVoVPIeAoKCFv9HISb07/lk+miW86mzYEBQADunqWY5GDvjRBxKBcej6J0
 1zJTjr3MmbCCKmVTkXG4KspLTqO87hQ81qU6aAA0RSDFMLLXCxWiCWu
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
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
nvme-cli commandline, so the use of pre-populated keys (eg from an
external key store) is not possible.

So this patchset switches the authentication code over to use
'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
(namely argument to 'nvme connect') remain the same, but the key data
is converted into keys which are stored as a new key type 'dhchap' with
a random UUID as description in the .nvme keyring.
Pre-populated keys on the host side can be specified by using the new
settings 'kxchap_host_key' and 'kxchap_ctrl_key', which accepts a key
serial as argument. Once pre-populated keys are used the keys themselves
cannot be exchanged; if a key rotation is requested the keys themselves
need to be updated via 'keyctl update', and the key serial needs to
be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
to start re-authentication.
For the target side the configuration interface stays the same, only the
'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
key serial, too. Once a new key is written into the configfs attribute
the old key gets invalidated so that any currently running authentication
is not interrupted.

The entire patchset can be found at
git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
branch dhchap-keyring.v9

As usual, comments and reviews are welcome.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
Changes in v9:
- Rework to drop the key description argument.
- Use 'lookup_user_key' as suggested by Eric Biggers
- Use 'struct key' to pass key references
- Reshuffle patches
- Link to v8: https://lore.kernel.org/r/20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org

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
Hannes Reinecke (11):
      nvme-auth: modify nvme_auth_transform_key() to return status
      nvme-keyring: use user_describe()
      nvme-keyring: drop nvme_tls_psk_revoked()
      Documentation/security/keys: fixup function name
      nvme-auth: wait for authentication to finish when changing keys
      nvme-common: Separate out keytype 'psk'
      nvme-keyring: add 'dhchap' key type
      nvme-auth: switch to use 'struct key'
      nvme: parse dhchap keys during option parsing
      nvmet-auth: parse dhchap key from configfs attribute
      nvme-auth: distinguish between generated and pre-provisioned keys

 Documentation/ABI/stable/sysfs-nvme  |  22 +++
 Documentation/security/keys/core.rst |   2 +-
 MAINTAINERS                          |   2 +
 drivers/nvme/common/Kconfig          |  14 ++
 drivers/nvme/common/Makefile         |   4 +
 drivers/nvme/common/auth.c           | 197 +++++++------------
 drivers/nvme/common/keyring.c        | 186 +++++++-----------
 drivers/nvme/common/keytype_dhchap.c | 363 +++++++++++++++++++++++++++++++++++
 drivers/nvme/common/keytype_psk.c    | 122 ++++++++++++
 drivers/nvme/host/Kconfig            |   3 +-
 drivers/nvme/host/auth.c             | 164 +++++++++++-----
 drivers/nvme/host/fabrics.c          | 166 +++++++++++++---
 drivers/nvme/host/fabrics.h          |  14 +-
 drivers/nvme/host/nvme.h             |   6 +-
 drivers/nvme/host/sysfs.c            | 341 ++++++++++++++++++++++++++------
 drivers/nvme/host/tcp.c              |  23 ++-
 drivers/nvme/target/Kconfig          |   3 +-
 drivers/nvme/target/auth.c           | 208 ++++++++++++--------
 drivers/nvme/target/configfs.c       |  86 +++++++--
 drivers/nvme/target/nvmet.h          |  15 +-
 drivers/nvme/target/tcp.c            |  13 +-
 include/linux/nvme-auth.h            |  15 +-
 include/linux/nvme-keyring.h         |  44 ++++-
 23 files changed, 1487 insertions(+), 526 deletions(-)
---
base-commit: 68099cf27253a8c89d703a282d3d811446d9453b
change-id: 20261120-dhchap-keyring-v4-09f0bac1d8c5

Best regards,
-- 
Hannes Reinecke <hare@kernel.org>


