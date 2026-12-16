Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856AD606A33D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d21lk3gR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LthvA+ON
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N+qeRtmKzDz2y8Z/hBh0XMwJhRqLsjhDik7p54VIuBY=; b=d21lk3gRqedrWYWSLPFLtBiz/l
	zOrYMlkxhmc8WfEaVJ2WEBmMsBj3P696tAZoL1S1+PHTt551WtbOqguvSA49/UdVn/Oyx4iAOzcrV
	FbNcPp8OSAwF528SaczB4yyKClWTs7Idf61UZg6F1D0GlBQKgOVTLCcqZcjKE/eUp91KXYGJzwLla
	CaCgDmncY9f0/4i2LMA5Xt5zbK0nUQRcP6iLilzZz1fPlKwDPi2p6ceNY8d5khcsS9pYmbhthZXYN
	l4guNIvpGb8J9iDbS1K1MwISn2CnvdeNcxsytWq3blwVc/mjBqTNtAtyq9/s3ErCa+HvA9adk+3br
	50qkuaEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr0B-0000000EBpi-0z7h;
	Wed, 16 Dec 2026 15:33:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr0A-0000000EBpQ-2PvH
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:33:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id EB21D43BA5;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 43A801F00936;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435189;
	bh=N+qeRtmKzDz2y8Z/hBh0XMwJhRqLsjhDik7p54VIuBY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LthvA+ON+kb93pgy9gkMHiRQlHjGKu6Y2UqpTa7TGbNlBlXEs8xgeT0nFTyC3gfbk
	 CDEdYG2x8HnxK+Z+7iz7aqigTXS5WpnjAjEkRBOyZ1H0IpRlnNdwzRk9Kfe0ceJ59Y
	 +4ncFJOjI/2HK9LS1YHW2vcmyaTtavtpXuZh+BuEd6F7MpuS2aeWB7ZTw64OwtujEP
	 +Lw1zDf2jBZYmhF4e0hesMR+h8NMy9Xw7CZuz/jOjdaAg5k1jKuw6pR5n8kj+0i3wD
	 zfsiUHpZ2NvAaRcgwkESK/qwRomemVvT8Z4qZIDoIvgVOrgEniFTnSW15xz9Q1/Pht
	 HDMRMljyT4Nxg==
Date: Wed, 16 Dec 2026 17:33:05 +0200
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
Message-ID: <ayKvMc_2DtaacWAn@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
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

On Wed, Dec 16, 2026 at 01:04:07PM +0100, Hannes Reinecke wrote:
> Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> Keys are stored with a 'user-type' compatible payload, such
> that one can use 'user_read()' to access the raw contents
> and the 'read()' callback to get the base64-encoded key
> data in the DH-HMAC-CHAP secret representation.
> 
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So implement keytype 'dhchap' in a separate module to avoid
> circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Great, you go this i.e., it should be along the lines key type
dead removal compatible way to add key type :-) It is something
I did for v4.5 timeline but decided to postpone v4.6 because
dropping assoc_array was enough for one release cycle.

I don't give yet r-by, as did not check the code yet in detail
but the basic package is what we want.

BR, Jarkko

