Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0B0606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMzuDAgS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGzd3Hio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XOKAOc5/O5NdAvINnvEkFyV2OwdSEg7k0KBwZoUIsJA=; b=nMzuDAgSRI1yHT
	fNb5F83tGUMzee3h8INoC9SeemxFD9TPbufpMHU0lIAH8uvaxyeyLOi/5SHpBhwLJ1tBq9DSyFT5j
	DzSCrwgTbM28ASt1IddgU9vmX0Fal8uSwK/FIjMw8j61Lxregitxlxl13SJHKWm/9pPIDwToyzfZv
	7sQN3VbVC1tS4zi5pMlHpbMleWKG/RRss+0Hmy4Lj3PvYkdKSE9gC5mEDTfmzS89I0OH99WUcIPWr
	d2Zr4FEFt4xsi5WIDbLAF4CVIK7H4cEe5afE40bsP9Vtlyf9xzKrEkZ3vKN+xKXihiHLd+b4OSGvc
	xYvktW68jREj2152iCsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fK-00000001ViI-0eig;
	Fri, 11 Dec 2026 17:44:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fI-00000001VgW-0alm
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDBAE40573;
	Fri, 11 Dec 2026 17:44:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9771F01567;
	Fri, 11 Dec 2026 17:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011055;
	bh=XOKAOc5/O5NdAvINnvEkFyV2OwdSEg7k0KBwZoUIsJA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=BGzd3HioT1UVb0b+FwlIwDCZDWVFDsgeqQYz2xctWgImCjZjAkKtM2ul1+WSmjxu9
	 NMI/v8IZDC/DUImI1z5XqDNbLOEXEmtfMbXvopg69gGViPbhayk31LW90+wtuaVYMf
	 7v7ZP/eF6+SFy4GpCHb/BviXvX466BX83JXTiML7Ou3JxylDiRwxuk1tY+2sYdsP0d
	 Ac+8QLW7z5zILy3U+eDSOngq+drl9TbBwTdJSBooXu0ZYma19RvNPUyv8KY3B1jQsz
	 wsN21BcdVC9gKptdJnS3k4G7hCnBYIFOZEbz5PwNugqTVIUquLmqAo07IwvSb/7z5i
	 MFXh2wwHCSX6g==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0268A780043;
	Fri, 11 Dec 2026 12:44:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 12:44:15 -0500
X-ME-Sender: <xms:bjYcayzU0RHf0rMgm-2XasAKqrcOs5ynPkVnVf8bdUoAQ-6_FsyudA>
    <xme:bjYca5GyFbcprjiXMn0jDRyGsCmVFSXDxsvl3cej7wf9W6ldaM4-0ojSV3AVY8J3t
    biJIamHieh8cMlAiAWUxODzMQ3amcB-wjoizuSQU7bXMhde2vmHNcq->
X-ME-Proxy-Cause: dmFkZTGubzRxowiamyDBtE3NFac1EuVTshW6M1J2MImcRTokJBUammJIwC20s3PKJ6udL4
    8J58S39u9IIi/7j7f1aGoh5ZBqd9HyFrxNArLsdE/JZKKal4qVU2oT9MexrVogYqDSoO1k
    ZGeyk50FdrFEzJ8JaWggFYbZ2VWxUgGekS1NMV5zlmb8SnhESZ+vuRso4O3qW4oHgMsCHx
    xqCGNrhAZvlX+BzOK0hVGSlKIWYVAYgCAfeTo/YFtoYQTnj4KXHh5WOmdciAivOUr3POGM
    XrmxJ4YvNL75g1fdP/TH+3OtqMJ+UtLXb5ivS5I97UPadIppbPrVu2AOowU56IW6PnmLLs
    7btL4sqUXjq2OvGZ8gtn4db42WswToSBCg+Vjy/X+ICLQ52xLnbbxllQfvOkTsilngVgFl
    MWL0Q5LtxIO1lMPvdX2tIYiVwA2KxaNXCwo3SILslkDekNd7UVWWit+wMgUaZhnAJ+yBN+
    64r6YGHU4N9znLfx/RjeMJ1A3FbydZpYb6MJjMeSVdBGLMWzqSllxlStShow6WVMaDzstB
    oEbco/p9aQ009eNed2hZh23gErNYQkHHWoL19QHGcnaVd/UK5zTYTrmggg7VKowGFNAUjJ
    XZj/Ve1ouA8hcn9bESXk45uPMURVjylim+HeP5ij8LG7jYe2MXHAx1L/4hcA
X-ME-Proxy: <xmx:bjYca63OhUdCCv4oyKLNAu3wulP78XUQmwib-80dAwa1Cz0kVGR5bA>
    <xmx:bjYca9jgzmwey0ectO7Vy2BZDARoSrOn_Ai7okr3VUocDxDbSMMxBA>
    <xmx:bjYcayo8GyrN2HhICEba0n7BOkJP0MkPcyvtosJgMs8-mBF_7pnvoA>
    <xmx:bjYca4Mp8J7PHe1Psusl-hCYtuW1St3oTl6gweNdxN9pho3ZOUPZ2w>
    <xmx:bzYca21p_GoUXDq4X9RZbM2nooUzT65fv7-cLJDmGzm5PvyrHjw9AJc0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B679FF60088; Fri, 11 Dec 2026 12:44:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnsYoT6QckK7
Date: Fri, 11 Dec 2026 12:43:54 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Jens Axboe" <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 netdev@vger.kernel.org
Message-Id: <1797010051.2.17810.0@kernel.org>
In-Reply-To: <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-2-mason@kernel.org> <20261211064715.GC26950@lst.de>
 <bb67cee6-3294-4556-82c1-fbba56794847@app.fastmail.com>
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 10:00 AM, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 1:47 AM, Christoph Hellwig wrote:
>> I guess until we get this sorted we'll have to live with a fix like
>> yours, but this really sucks and probably shows up in tons of other
>> callers as well.
>
> I'll do a search for similar problems and see if I can mock up a networking
> side fix.

The bots went through the MSG_SPLICE_PAGES callers, and it looks like
nvme-tcp is the only one that corrupts data.  iscsi_tcp, drbd, siw and
nfsd drop the connection.  ceph and rds also resend the same page after
they reconnect, so they hang as long as the folio stays at the limit.

TCP only needs a few lines to fall back to a copy, and that covers all
of them:

https://lore.kernel.org/all/20261211172730.32051-1-mason@kernel.org/

If netdev takes that, we can drop patch 1/3.

The mock up below goes on top of the TCP patch.  It does the same for
UDP, KCM and AF_UNIX.  It also copies pages that fail sendpage_ok(), so
ceph, drbd and siw can drop their checks.  kTLS still rejects those
pages, so nvme-tcp has to keep its check.  The downside is that we lose
the warning when someone sends a freed page.

Each protocol uses its own copy path, since skb_splice_from_iter() has no
socket to allocate from.  I haven't tried the completion callback.

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 890d1c898f239f..b052ee59d56cbb 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -1493,10 +1493,6 @@ static void drbd_update_congested(struct drbd_connection *connection)
  * In order not to corrupt data during a resync we must make sure
  * that we do not reuse our own buffer pages (EEs) to early, therefore
  * we have the net_ee list.
- *
- * XFS seems to have problems, still, it submits pages with page_count == 0!
- * As a workaround, we disable sendpage on pages
- * with page_count == 0 or PageSlab.
  */
 static int _drbd_no_send_page(struct drbd_peer_device *peer_device, struct page *page,
 			      int offset, size_t size, unsigned msg_flags)
@@ -1523,13 +1519,7 @@ static int _drbd_send_page(struct drbd_peer_device *peer_device, struct page *pa
 	int len = size;
 	int err = -EIO;
 
-	/* e.g. XFS meta- & log-data is in slab pages, which have a
-	 * page_count of 0 and/or have PageSlab() set.
-	 * we cannot use send_page for those, as that does get_page();
-	 * put_page(); and would cause either a VM_BUG directly, or
-	 * __page_cache_release a page that would actually still be referenced
-	 * by someone, leading to some obscure delayed Oops somewhere else. */
-	if (!drbd_disable_sendpage && sendpages_ok(page, len, offset))
+	if (!drbd_disable_sendpage)
 		msg.msg_flags |= MSG_NOSIGNAL | MSG_SPLICE_PAGES;
 
 	drbd_update_congested(peer_device->connection);
diff --git a/drivers/infiniband/sw/siw/siw_qp_tx.c b/drivers/infiniband/sw/siw/siw_qp_tx.c
index 2675bc0b20195b..a27e3fc44b868c 100644
--- a/drivers/infiniband/sw/siw/siw_qp_tx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_tx.c
@@ -336,8 +336,6 @@ static int siw_tcp_sendpages(struct socket *s, struct page **page, int offset,
 		if (size + offset <= PAGE_SIZE)
 			msg.msg_flags &= ~MSG_MORE;
 
-		if (!sendpage_ok(page[i]))
-			msg.msg_flags &= ~MSG_SPLICE_PAGES;
 		bvec_set_page(&bvec, page[i], bytes, offset);
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, bytes);
 
diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index b3ff3274344e9b..2ac8b05125b628 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -81,22 +81,12 @@ static int ceph_tcp_sendpage(struct socket *sock, struct page *page,
 			     int offset, size_t size, int more)
 {
 	struct msghdr msg = {
-		.msg_flags = MSG_DONTWAIT | MSG_NOSIGNAL | more,
+		.msg_flags = MSG_DONTWAIT | MSG_NOSIGNAL | MSG_SPLICE_PAGES |
+			     more,
 	};
 	struct bio_vec bvec;
 	int ret;
 
-	/*
-	 * MSG_SPLICE_PAGES cannot properly handle pages with page_count == 0,
-	 * we need to fall back to sendmsg if that's the case.
-	 *
-	 * Same goes for slab pages: skb_can_coalesce() allows
-	 * coalescing neighboring slab objects into a single frag which
-	 * triggers one of hardened usercopy checks.
-	 */
-	if (sendpage_ok(page))
-		msg.msg_flags |= MSG_SPLICE_PAGES;
-
 	bvec_set_page(&bvec, page, size, offset);
 	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, size);
 
diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index b323b61e702397..3c18471d13c0e1 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -141,7 +141,7 @@ static int do_sendmsg(struct socket *sock, struct iov_iter *it)
 
 static int do_try_sendpage(struct socket *sock, struct iov_iter *it)
 {
-	struct msghdr msg = { .msg_flags = CEPH_MSG_FLAGS };
+	struct msghdr msg = { .msg_flags = CEPH_MSG_FLAGS | MSG_SPLICE_PAGES };
 	struct bio_vec bv;
 	int ret;
 
@@ -155,20 +155,6 @@ static int do_try_sendpage(struct socket *sock, struct iov_iter *it)
 				  it->bvec->bv_len - it->iov_offset),
 			      it->bvec->bv_offset + it->iov_offset);
 
-		/*
-		 * MSG_SPLICE_PAGES cannot properly handle pages with
-		 * page_count == 0, we need to fall back to sendmsg if
-		 * that's the case.
-		 *
-		 * Same goes for slab pages: skb_can_coalesce() allows
-		 * coalescing neighboring slab objects into a single frag
-		 * which triggers one of hardened usercopy checks.
-		 */
-		if (sendpage_ok(bv.bv_page))
-			msg.msg_flags |= MSG_SPLICE_PAGES;
-		else
-			msg.msg_flags &= ~MSG_SPLICE_PAGES;
-
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bv, 1, bv.bv_len);
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0) {
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a122..5df09efe80971e 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7710,17 +7710,18 @@ static void skb_splice_csum_page(struct sk_buff *skb, struct page *page,
 }
 
 /**
- * skb_splice_from_iter - Splice (or copy) pages to skbuff
+ * skb_splice_from_iter - Splice pages to skbuff
  * @skb: The buffer to add pages to
  * @iter: Iterator representing the pages to be added
  * @maxsize: Maximum amount of pages to be added
  *
  * This is a common helper function for supporting MSG_SPLICE_PAGES.  It
  * extracts pages from an iterator and adds them to the socket buffer if
- * possible, copying them to fragments if not possible (such as if they're slab
- * pages).
+ * possible.  If it can't take a reference on a page, it stops with @iter at
+ * that page, and the caller should copy the data instead.  That includes any
+ * page that fails sendpage_ok(), such as a slab page.
  *
- * Returns the amount of data spliced/copied, -EMSGSIZE if there's
+ * Returns the amount of data spliced, -EMSGSIZE if there's
  * insufficient space in the buffer to transfer anything, or -EFAULT if we
  * could not take a page reference.
  */
@@ -7755,12 +7756,10 @@ ssize_t skb_splice_from_iter(struct sk_buff *skb, struct iov_iter *iter,
 			struct page *page = pages[i++];
 			size_t part = min_t(size_t, PAGE_SIZE - off, len);
 
-			ret = -EIO;
-			if (WARN_ON_ONCE(!sendpage_ok(page)))
-				goto out;
-
-			ret = skb_append_pagefrags(skb, page, off, part,
-						   frag_limit);
+			ret = -EFAULT;
+			if (likely(sendpage_ok(page)))
+				ret = skb_append_pagefrags(skb, page, off, part,
+							   frag_limit);
 			if (ret < 0) {
 				iov_iter_revert(iter, len);
 				goto out;
diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index d42d776af273e4..e473bf73393f1d 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1234,8 +1234,13 @@ static int __ip_append_data(struct sock *sk,
 				goto error;
 
 			err = skb_splice_from_iter(skb, &msg->msg_iter, copy);
-			if (err < 0)
+			if (err < 0) {
+				if (err == -EFAULT) {
+					flags &= ~MSG_SPLICE_PAGES;
+					continue;
+				}
 				goto error;
+			}
 			copy = err;
 			if (!(flags & MSG_NO_SHARED_FRAGS))
 				skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 5887e537f6629f..42478b77501021 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1795,8 +1795,13 @@ static int __ip6_append_data(struct sock *sk,
 				goto error;
 
 			err = skb_splice_from_iter(skb, &msg->msg_iter, copy);
-			if (err < 0)
+			if (err < 0) {
+				if (err == -EFAULT) {
+					flags &= ~MSG_SPLICE_PAGES;
+					continue;
+				}
 				goto error;
+			}
 			copy = err;
 			if (!(flags & MSG_NO_SHARED_FRAGS))
 				skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
index ca789812124e80..820670d130bb44 100644
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -844,8 +844,13 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 
 			err = skb_splice_from_iter(skb, &msg->msg_iter, copy);
 			if (err < 0) {
-				if (err == -EMSGSIZE)
-					goto wait_for_memory;
+				/* Copy on -EMSGSIZE too: the code above only
+				 * makes sure that there is room for a copy.
+				 */
+				if (err == -EFAULT || err == -EMSGSIZE) {
+					msg->msg_flags &= ~MSG_SPLICE_PAGES;
+					continue;
+				}
 				goto out_error;
 			}
 
diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index 91c1d6cad4974c..fb22afcc8c6ffa 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -2478,8 +2478,15 @@ static int unix_stream_sendmsg(struct socket *sock, struct msghdr *msg,
 		if (unlikely(msg->msg_flags & MSG_SPLICE_PAGES)) {
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 			err = skb_splice_from_iter(skb, &msg->msg_iter, size);
-			if (err < 0)
+			if (err < 0) {
+				/* Copy, unless that would lose the skb's fds */
+				if (err == -EFAULT && !UNIXCB(skb).fp) {
+					consume_skb(skb);
+					msg->msg_flags &= ~MSG_SPLICE_PAGES;
+					continue;
+				}
 				goto out_free;
+			}
 
 			size = err;
 			refcount_add(size, &sk->sk_wmem_alloc);

-chris

