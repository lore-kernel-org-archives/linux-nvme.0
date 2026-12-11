Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AAF606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 14:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNmIbAQ2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtHZbLwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QIopJhgp26d0teRLpWuw/nGvLfyu8J8psMsMcZEf75o=; b=nNmIbAQ2awWk1W
	0HQUKvci+4SZ6ajI2RvpNZsKGjhogt6i1hIogdiE57VO/c7O4qBDBJCO8OYXYA0mGZYliogFkAs9h
	hS92ZbxJagKvDWjHjDTXxK0Isy3xH1TL8Cucc3RHFGzFmO0a+olQqCtLCqyhdGzAQGt1HL6oANiL+
	98PgJSVgyHNUvvvL4iznSCd+9ieXfH/3l5MLkjNA5n+os56KABJDoih3bxSVxBimh2Qvj58DiGyoI
	rJmLDMJzdXNPf7hLqIAY6Zt1N01PPLwwoBDY3q0uoyqqGU0Kjy2NUk9f1bn+50abWltEmJeWU2z+2
	M718Xx/AWW9PqUmQW8Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc251-000000014Jn-0pMN;
	Fri, 11 Dec 2026 14:58:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc250-000000014JE-0jVt
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 14:58:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F6AB636D5;
	Fri, 11 Dec 2026 14:58:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8DE1F01569;
	Fri, 11 Dec 2026 14:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001117;
	bh=QIopJhgp26d0teRLpWuw/nGvLfyu8J8psMsMcZEf75o=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TtHZbLwha97ZN/zyCjK7ln4fBKuqiO3CMNXCC+OPjm/Z8rqYB9jNJUDP2Su52x/Wa
	 ry2BKDudZUMTLBbtDmVg5Pp2KjJVJU4+xcOt/7e8Ku+qOi3EeNf6J3s9F42pVeCf2y
	 wRPRFM5sWkFt+F3lApRxRVaMqm7KcAzT5YM5OMiOwDeDUiNsxlhOQ3Fu/OcdKH1bd6
	 esIPgQ7qj/GwoicUixotJBQAS25OJbqS6wJpM5VbaOt3DnJxZ64wlbLW5XR2Jdmy55
	 7729K8JTCgHwtZlOG+p0E45CBXuvmnvFdAW+xDSLiDXuy9c7oN8UBwtcvh74DIWWqU
	 gkJKoTbdVvWOQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 29881780043;
	Fri, 11 Dec 2026 09:58:36 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 09:58:36 -0500
X-ME-Sender: <xms:mw8ca5tDvsQ01RLERc-nC0dBawn7ycFFIxckBqyc8VHgbcK8JL6FYg>
    <xme:mw8ca9TeMk5fSHLBa0F8_ZvcR08eOcjUviHtCUklnCZITFPgfz85D5aKn_ZiRI_HE
    CdXjUazkQ0OYFi34XIuIHxffhXGh8b3pTg9EXw6d4rWnqQJz43qO6aU>
X-ME-Proxy-Cause: dmFkZTGWVUE9Rkk6XJv6TWOtZo5CzYIjjC9LDPKTtX0nJQbPMLUWmQS5yY5x4rQWDIap0l
    1OLE4LjLx/T5PkndRpnfHtsGgA5riIRFkm8TKckbMTUlma6JBwKPSmqbaudvuXuhl2IyuS
    ZzsfndMSWDN1IsRPTwW4HqSsZDz5Q0aJcHTU8Bex9qQm7/ldpS54fCDU5F+DJKhYi6sR8P
    blh6vceXwqDgPP/FxrRVuSVmUMMYR84MqVAK1jApOvKmFffCtMOH9tsZ70sqlHgwR3mlz5
    QOFlKhnqQ57x1qO3UjxV+0ZjbqwrVU73elupNe/gjhmW7uXQ1kZeBJaFUOnMVQIjcDrSPK
    fMmWB7MzyAnIYnugwVWVzW9Zcu/FlkWB1zyy3IsxZGPS5apdMgvZ3LhmSUqtlOSos3wCe/
    A7lY8zjdZ3VlVUpk27Zt8KXY+lyGMyB+BjZ7gGhik2aDCludJ4V6NYA7F2TvXtNeN5BDJs
    1rp/NGcj1OUVTgDq2hEvYJXoKUYPEF0vLWV03FXelO6yVECSKaOq061KZfIC5UoMgKP/Yh
    bg5RVItMoRQBeU0xajjLnqM76wYMOBi0n6HbxkLyZ5qe4E9Oo4UiUinl3K7jEwCAnLDC5p
    fZIKPiun/zoX+8ROc29xv7npG+bEaQ/LDbqAB2Ebc1hVoHOFn4oDCqJQCGog
X-ME-Proxy: <xmx:nA8ca-5K55ystwg5m9nAfWt8gVpCy6G_-Ydcv7UBTYY87wHjzXKPLA>
    <xmx:nA8ca94yN-ySO-AlXxUHTb8vEPj6uJYG4k-oeDqeg6ydeqhUJYhURQ>
    <xmx:nA8ca4SFnCcM4Bq3cfq18agMivFlmQsXiRIDqwCunLK4ylHJ1oetgw>
    <xmx:nA8ca9-Bu81xGb9A-JAra8CNLbySHNsBTacQBFZjTOWin7cv5Qwnhg>
    <xmx:nA8caxZok7QTfkela2FipaMkLqAmI9v7lKx-z03u0p06xod0TnGA_dpf>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C4D6FF60088; Fri, 11 Dec 2026 09:58:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnsYoT6QckK7
Date: Fri, 11 Dec 2026 09:58:15 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Hannes Reinecke" <hare@suse.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand" <david@kernel.org>,
 "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke" <hare@kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <1796985641.1.4438.0@kernel.org>
In-Reply-To: <35bdba92-fa55-4196-8fda-1398a37e205d@suse.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-2-mason@kernel.org>
 <35bdba92-fa55-4196-8fda-1398a37e205d@suse.de>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 5:31 AM, Hannes Reinecke wrote:
> On 12/10/26 8:43 PM, Chris Mason wrote:
>> -		if (!sendpages_ok(page, len, offset))
>> +		if (copy || !sendpages_ok(page, len, offset))
>>   			msg.msg_flags &= ~MSG_SPLICE_PAGES;

[ ... ]

>>   		ret = sock_sendmsg(queue->sock, &msg);
>> +		if (unlikely(ret == -EFAULT && !copy)) {
>> +			/* TCP can't take a page reference, so copy the data */
>> +			copy = true;
>> +			continue;
>> +		}
>
> I'm not sure if that's correct; it assumes that the pdu only
> spans one folio. Technically a pdu can span several folios.
> We should rather convert the loop to count folios, then we
> can have the 'copy' parameter set inside the loop and it would
> be reset on each new folio.

It looks like it works with several folios too.  If TCP stops part way
through, we get a short send instead of -EFAULT, so the copying starts
at the folio that failed.

You're right that copy then stays set, so we might copy folios that we
could have spliced.  But that's only for the rest of this PDU, and only
after a folio has hit the refcount limit, so I kept it simple.

The bots tested this by failing single pages in the middle of 64 page
writes, and the data on disk was correct.

-chris

