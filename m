Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF981606A32D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 18:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4coHBas;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew5hbMcT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DiWYLx+GLT3TzTsvrJDflYUhc+e6y5i+cogrLNaY7s0=; b=f4coHBasZKTccEEB3L9Afo2W3a
	JRf4fdd7P2r4f6IwQskVmgvT8IQbjGAVDL2/cSGuSZmPUzhr6HRM78h78ADwWZe/9jwEo1h7AP+ml
	kJA1gIkLHs5n7PTz0jKBlQrUip4xphHtgs4r3lJwRCnL50+NBqGIHkVt6euEgneaqaDtuXEvXQxpV
	07jdUX5XILy+z7EffRTOVt9Hwq/cM5r45XcRRvOkWHEG1hbRo+2r+FP6HLbG5byDrN+wXsHxWveQ6
	oPNbrjx2NayTDkcTvKdQ7gKGn6Iv/N5eRB6dj4u5IqLICLIBKbk0JBrWDnLu+eUkgwSgbpSC09jVX
	YpfIzmew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu5x-0000000EoDh-2dPi;
	Wed, 16 Dec 2026 18:51:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu5w-0000000EoDZ-1LL5
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 18:51:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id F0C2643686;
	Wed, 16 Dec 2026 18:51:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 527BA1F00936;
	Wed, 16 Dec 2026 18:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447079;
	bh=DiWYLx+GLT3TzTsvrJDflYUhc+e6y5i+cogrLNaY7s0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ew5hbMcTZ39yaPWRjx0xPAYRRI6MW4eAPP57vR4vlDkRmAZZutdW20r7hvnHczSjt
	 ItrSPEt9UGX0z5SzQ8MJmP7GPmFr4m4s2lCtdefgyuWdgN+zWgB72YlLSAl1vx/NdR
	 7ILBi4BBLRbUmD8nv5wg5luar/10ErSfQA4MqzAIL2i61X76Ri3mNz0yhlWkogkNLT
	 dkTPU3QYVgRgPaOw48u+ksXVvZbmi8VMhNk0+6+PBjnror9FAxmTLPpcG69A8CSB/l
	 0I+Pmn9UQPkaWFR9Xb+IQvcjC52NqzGuoFGoF3Ho8ctJvVdGQHUy1jWqz8hqPdE+jr
	 ILZkecH/6FDkQ==
Date: Wed, 16 Dec 2026 20:51:16 +0200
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
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayLdpJlY9-oG9S82@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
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

On Wed, Dec 16, 2026 at 08:46:40PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 05:34:55PM +0100, Hannes Reinecke wrote:
> > ...
> 
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.
> 
> This would bind NVMe-oF authentication credentials to measured boot
> without exposing the plaintext secret to userspace during recovery, in
> the not so distant future. Near enough that I see this as a bottleneck
> in the current arhictecture.
> 
> I.e. topology would appear as:
> 
> 	trusted key (e.g., PolicyPCR and PolicyAuthorize)
> 	  └── encrypted DH-HMAC-CHAP secret
> 		└── NVMe authentication

I think this why it is good timing because now that these patch sets
appeared at the same timeline, this possible future bottleneck was
identified.

Otherwise, I'd been blind to it because at the current state trusted
keys are not that useful, and I get the lack of support in these
patches.

Br, Jarko

