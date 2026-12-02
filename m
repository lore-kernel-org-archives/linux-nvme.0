Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3338606A690
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 18:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GjqFpxWK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0oyoVEZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0mrhe0SOkE0bphZxHTKDvRoNo1u/DxEvhGT6fmCHumQ=; b=GjqFpxWKgPQQP0
	aAuMm0quv4bHL1mV2IqF6IK4VV48gQwCHYOkFMGXo3i/j9jtv9L6gr8FA/3IyYtvAy0hiw7CIALsW
	UA40P7SNRNPbEi0lbAQnAr7BKkQ1zywxr1uIXV0m3flXnEilPrLNG8CA6fqx9qfivRXYI5eaq/FQh
	YdoTo7vrTPViZbgRRGCStM4pCJB5cF6GdBhvQkl09ij68Y8/KedqB+qANPLqfh3ozWQSzGqZkzdLc
	nonS0m12B+wm7pLatqka4oZufrlBH5lYgXkS+cp++g3Zu5ndUcjulBGP7rAlNpnCfTgJCokvABt0e
	SsYBbmW65Ncd5If309mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpQi-0000000CaME-2ZtY;
	Wed, 02 Dec 2026 18:51:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpQh-0000000CaM6-09aX
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 18:51:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54A974384B;
	Wed,  2 Dec 2026 18:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB4E1F00897;
	Wed,  2 Dec 2026 18:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237506;
	bh=0mrhe0SOkE0bphZxHTKDvRoNo1u/DxEvhGT6fmCHumQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=f0oyoVEZ8jG53OuZ5LNkyezwTfxkTNGgZ2VgS0kYpDxuzKKVx+58FOm6LFx1HLdCC
	 mS7PkJ6Nsi8jhCyfBIBlP3RA5SLvY9LGXM+3F8MQNgFq/EcJn7AEbX/6Y08WyJLgb1
	 CsGk/uLB7Jfa5I7mdve7e18zQgD2bUS1wJfQJeH4jFJ3YR4PNaiU2rLyeM7VTWfxFs
	 y4PSY+lhtK2jlZGAuiETQOMi6QyOssrqX4mYwijU97MCr7PTjGYhmOJQa9kspneq7H
	 5VM5ovxS+rklpR0F+ZPJENJKE4vORgB4SLh5eoUNtA8/7hRLXOjnGcDOh/RKHq+SQC
	 c0o5KtJKqmIlQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 9CB7FF40068;
	Wed,  2 Dec 2026 13:51:44 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 13:51:44 -0500
X-ME-Sender: <xms:wGgQaxr-qrYqqEliJIK2hoMFr-QAC5tNA3W2RHO258RbUvSJpzsd2g>
    <xme:wGgQa-dgoA7O898aky3pgGbJ3ZOFk_f8fNuEO9YGk2szvpulDgYKsDwKnQvQ4rguH
    bSB8rs8VwzYvH2soU-Hyj6k7P8izTCM0es9bTpny8lzScacaKL6f7M>
X-ME-Proxy-Cause: dmFkZTGcq+RibXV6vKgIpqAO9KOol8ABC12W+1Nt2kFVxsZn6U8w9qSffYBGcmOmkTFXl2
    PBvz4Vxe1v5+slQjgnVkIy/skrTab8KM/LwEq8ddlXCiNRBgizq8+4Ho8Tt7ulYXcadfqt
    Y6wI88lczAPFS1NPXd8sWzKMW1DRwgMPkhbwL5axbdROcDd6NDZTHsaySgDGeuC+CkpQJT
    TjMgEpd+e9EuZeY2njJtaMEzvBQ4pV0w5KY27DZvfJUFH6L7Ae9EGjANaebKgZy1E+bHAk
    40RWv/WQvbKI9H3AwCJybZNAvi4Cpf8nO3KigBdQmt+/CsYUxri/qstnlj/NcaAsV8XuoE
    7RBR7cQfZSOqr3Zb9lp6xz2oWI0eE2qt1b9gSfSzHoZFCQpVOiPgUV46aQLqC0XJ1ybRbM
    W7k5sH0+kjqUFIEnA0kUeBTWGWwqmg5TcW7oM1axBWI8trfHJijDrrInoQ/xgbmFpqkSeL
    k5U0/wgI2JIY4n4dtT4PS6GEDn95KY2gtCGNyoDYvd576r3PZAywuBOHFQ9ERI8nswRf3U
    2IBqi5voCr+Jx1DUtlqkOBR0cl/1whnBJYimKz3JT8TxQ0j/Vt33ieKPB4jsh68gQdmMW4
    V+wztKEcfvPknS0YMT8FooifnycG53MiUNGcrV649RaY8hNXCojNpT+A9UjQ
X-ME-Proxy: <xmx:wGgQa7lITf5comcXRYhZ86ygS5q424_Rvj53DEMAwNI2xTnfxt1bTA>
    <xmx:wGgQa6bT2_SiabgpNd7G4LOeHrh4g7OpxrkO5HudoYBma1OvA-r4dg>
    <xmx:wGgQaxrewqDOcJIJar96mJ3QK7PRgxFXHB2w5fO7bhixqKsD8o2JRw>
    <xmx:wGgQa4jgzNTCiw3M2DvdgUmgJEN-hVubbkl19qzR3bNiy5Tn418cXg>
    <xmx:wGgQa7zagfJuvmS-5mk71ST2GAjzNZ6WTeur5xoxWXXDOO7kAa2Knq7P>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7174C780070; Wed,  2 Dec 2026 13:51:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A1Jadd-yofGo
Date: Wed, 02 Dec 2026 13:51:24 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Martin Belanger" <martin.nvme.dev@gmail.com>,
 "Sabrina Dubroca" <sd@queasysnail.net>
Cc: "John Fastabend" <john.fastabend@gmail.com>,
 "Jakub Kicinski" <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 "Hannes Reinecke" <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org,
 "Alistair Francis" <alistair.francis@wdc.com>,
 "Martin Belanger" <martin.belanger@dell.com>,
 "Daniel Pereira" <danielmaraboo@gmail.com>
Message-Id: <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
In-Reply-To: <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the kernel
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Wed, Dec 2, 2026, at 10:37 AM, Martin Belanger wrote:
> Hi Sabrina,
>
> Welcome back, and thank you for the review.
>
>
> On 12/1/26 07:31, Sabrina Dubroca wrote:
>> I think almost all of it could be in net/handshake.
>
> I agree. Here is a proposal along that line. I would like your view
> before I post patches.
>
>> Stealing handshake messages under a full TLS implementation's feet
>> doesn't seem right.
>
> No new socket options. TLS_TX_TRAFFIC_SECRET, TLS_RX_TRAFFIC_SECRET
> and TLS_TX_KEY_UPDATE go away. User space cannot give secrets to kTLS,
> so kTLS never takes KeyUpdate away from a TLS library. Libraries keep
> the rekey support you added.
>
> This is less than v6 offered. Only kernel consumers (nvme-tcp,
> nvmet-tcp, sunrpc) get KeyUpdate in the kernel. User-space TLS
> libraries such as GnuTLS and OpenSSL get nothing new from this. They
> keep doing KeyUpdate themselves, as today.
>
> KeyUpdate moves to net/handshake. tlshd passes the traffic secrets in
> the DONE command. net/handshake keeps them and does all the TLS 1.3
> parts: HKDF-Expand-Label, the KeyUpdate message, the update_requested
> state, and the choice of the record limit. The consumers (nvme-tcp,
> nvmet-tcp, sunrpc) do not change.
>
> kTLS gives three record layer services to net/handshake.
> net/handshake registers for them on the socket when the handshake
> completes:
>
> 1. kTLS shows each received handshake record to net/handshake.
>    net/handshake consumes a KeyUpdate. Any other handshake message
>    goes to the consumer as today.
> 2. Before the next data record, kTLS sends a KeyUpdate from
>    net/handshake, with the current key. kTLS does this when a reply is
>    pending (net/handshake set this flag when it processed the received
>    KeyUpdate) or when rec_seq reaches a limit that net/handshake set.
>    Both are plain checks in kTLS: there is no call into net/handshake
>    for each record.
> 3. At a record boundary, kTLS installs the next key that net/handshake
>    derives, through tls_set_sw_offload(), the same path as your
>    rekey. The sequence number restarts at 0.
>
> kTLS has no secrets, no HKDF and no KeyUpdate logic. As in v6, this is
> for the software path only.

Do you have a long-term plan for KeyUpdate for hardware offload?
That's where we expect to win back some performance for NVMe and
NFS when using full encryption. (I realize that kTLS's TLSv1.3
implementation does not yet support hardware offload).


> I have a working prototype. kTLS gets about 210 lines of code, instead
> of about 400 in v6. net/handshake gets about 230. I tested NVMe/TCP
> host and target with AES-128-GCM and AES-256-GCM, with and without
> update_requested, and with a KeyUpdate every 20000 records to make
> them frequent. The data read back matched the data written.
>
> Testing: the v6 selftests register the secrets from user space. That
> is not possible without the socket options. I plan KUnit tests in
> net/handshake, which already has KUnit tests. I have not checked yet
> how well KUnit can drive a kTLS socket pair. If you prefer another
> way, please tell me.
>
>> If we end up going further with this approach, please CC some crypto
>> folks on at least the first patch
>
> I will Cc the lib/crypto maintainers and Herbert Xu.
>
> Chuck, this adds attributes to the DONE command and per-socket state
> to net/handshake. Is that acceptable for you?

Not adding new socket options IMO is helpful, as that kind of kABI
change can be difficult to coordinate.

The netlink handshake protocol is fairly flexible about the addition
of new attributes. The only concern is about dealing with mismatched
tlshd and kernel versions with regard to KeyUpdate support. That
typically involves just a little bit of extra complexity to sort.


-- 
Chuck Lever

