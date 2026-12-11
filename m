Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A3E606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CBYizleB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWrT4PLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yoPuyY9OMaTycLeyhzFtFsqmNaIM3NFkbJMW+yJqyF8=; b=CBYizleBWHkTFJjC7ALxpE5MVp
	blYDOnlDCYmqhCPO5NWBg5OKi6ctsikc7aLePxXLLwaUBhWSYfvxFRBKUb2cl2ToJfz1BkXtebkEp
	PnSbGE0i0Es3ViRveQryEVbsfWufY6g24P0nWhry4EX1bJdIO3cQqfnHsB4anYN52ULfdnlrabLx7
	Q75iSqOlX7Z0Ul1gK7fAX6uHrakjsnRM0jHHMyYdzxuleN9GM9u7fgNf3aGVFQNmdGak3q+X6mAat
	14ZochcmaLOmva1XZqUtaJ9M+akPxsALF7rwhLhV96kwsKQUkuMlgc44c1oKfSExCTsdhvB7F+NKK
	jaSZcbNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqJE-0000000H5uk-0ULM;
	Fri, 11 Dec 2026 02:24:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqJC-0000000H5uG-2kOE
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 02:24:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F03144DA3;
	Fri, 11 Dec 2026 02:24:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E80C1F00A04;
	Fri, 11 Dec 2026 02:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796955869;
	bh=yoPuyY9OMaTycLeyhzFtFsqmNaIM3NFkbJMW+yJqyF8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nWrT4PLEIfZo3yIhTVVP80QwITbwEK1CBelWkgHoyBjQOFz4SLdTbRaCdzLwJhp4a
	 nlvvgcgs0ExNO5xK5r0oFvOw4G+e0wJMOEDys1IRx2cZBLlWKzBJTftFSY4Xgsaohz
	 hQ743XBnQlCR8Mf5fyCl1PL/212Fri8ZlKgxDokCrCiijLkrCKqTc4mgZMR8ou9qWx
	 loebHnnOuLLEZYxUY221FGC9qKD4zM3dR+yfCZ1C/+sT/S11dwDfhmv4giz6Hj/J1m
	 m4xTp3SzvNuigIPDMIJ1Zbjp/S8MO9iTP4kQ4p5+1YGgPVCzE0ArffyeLJBlfAmcTX
	 A/YqAw6vLh2jQ==
Date: Fri, 11 Dec 2026 02:24:27 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Hannes Reinecke <hare@suse.de>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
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
Message-ID: <20261211022427.GA2514083@google.com>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol>
 <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:15:05PM +0100, Hannes Reinecke wrote:
> And, of course, I'd be happy to address any other issues you might have.

Using the keyring to pass keys by serial is okay if really needed.  The
main question is whether NVMe needs to hold 'struct key' at runtime.

I still think the simplest design is to look up the key once when the
connect option or sysfs/configfs attribute is written.  The kernel would
copy the decoded secret into 'struct nvme_dhchap_key', then call
key_put() right away.

This is how dm-crypt and fscrypt-provisioning work.  It keeps the
keyrings subsystem out of the runtime authentication path, and it avoids
keyring lifetime issues on reconnect and re-authentication, where key
revocation, expiry, or keyring teardown would otherwise break later
authentication.

It still meets both of your requirements:

- Secrets stay out of command lines, connect strings, config files, and
  sysfs/configfs output.

- External provisioning still works the same way: an external daemon
  loads write-only keys into the keyring, and nvme-cli or
  nvme-keysd/nvme-discd only passes the key serial.  New connections
  automatically pick up any updated key from the keyring.

- For external rotation on the target, nvmet_host is already per host
  NQN.  nvmet_setup_auth() reloads the key on each connection or
  re-authentication, so rotating a key is a single configfs write.

- For external rotation on the host, userspace can scan sysfs for
  controllers matching the rotated key and write the key serial.  This
  works for controllers in a reconnect loop too, since sysfs store
  updates the key even when the controller is not live.

  This is no worse than keyctl update for live controllers or rollback.
  keyctl update does not trigger re-authentication by itself, so
  userspace already has to iterate matching controllers via sysfs and
  handle partial failures either way.  The only case where keyctl update
  avoids touching sysfs is if you wait for controllers to reconnect on
  their own.

The tradeoff is just some extra glue in userspace.
nvme-keysd/nvme-discd or a helper needs sysfs/configfs access to push
rotations to existing controllers, and it has to account for concurrent
connects.

Even if you stick with holding 'struct key' so the kernel picks up
keyctl updates automatically, several issues raised on v6 are still
unaddressed in v8:

- Raw secrets shouldn't be put in ".nvme".

- "dhchap" keys should be write-only, with no ->read method.

- nvmet's dhchap_key and dhchap_ctrl_key configfs attributes should be
  mode 0600.

- ".nvme" key description lookup should be dropped.  Userspace can
  resolve descriptions to serials.

New issues since v6:

- Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
  permission checks aren't bypassed.  Sashiko already flagged this and
  it was wrongly dismissed (all callers of nvme_auth_extract_key() run
  in userspace syscall context, not a kernel task).

- If keeping 'struct key', then nvmf_ctrl_options and nvmet_host should
  hold a 'struct key *' instead of a bare serial number.

- Overloading the host's dhchap_secret and the target's dhchap_key with
  serials, descriptions, and raw secrets creates parsing ambiguities.
  Separate key-serial options like tls_key=%d would be much cleaner.

With these changes, DH-HMAC-CHAP no longer needs ".nvme" at all.  That
should simplify the series considerably, and copying the secret out up
front would simplify it even further.

Please also send the independent patches 2-5 and 12 separately.

- Eric

