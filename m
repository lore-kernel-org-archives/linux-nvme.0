Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B4E606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 17:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7NSKj4z;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WV2rllWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tsy9ucBNg+q1vw+zBt1sJaWom3dEaCu/xWwWxIkLV1U=; b=s7NSKj4zJGVAfN
	spqq8Uf39jisAoQh/GC9KuD0OEHx21BGHU2CFXpOeVrZUr08WZQaJWGILyTaUgWxvFiy5zBe3n4md
	mkSDB/ohs0cA9Oxjd0STOmuD6dZ/6WFi5LKpg+lLIxo5iKUxTuWKeOgMmTdZEdfdQlYTw3HKLLsgy
	Gjb100dsXkOO1maM6NEIk3DUwJ1/9ZyZBvWo0vDeYJm/lfhQcZcNUR2aLarfjsfNjpNjMydpgB1iR
	PjuymH6O1Vxlko/HgUaOaxCxNmUFiu89AXnlClRPxAJRaWa19LUs2YdT1g31fYhxEsOfIAME8uI0u
	SY5Ui7Yyn0qLQb3JgWaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGJG-00000003tUO-2kn3;
	Sun, 06 Dec 2026 17:46:02 +0000
Received: from out-238.mta0.migadu.com ([2001:41d0:1004:224b::ee] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGJB-00000003tTI-2V63
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 17:46:00 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Bb74DV9zHRhLiGdN1sfqvO/DbLaZpEWH2IQyqZ5uMwY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579152; v=1; x=1797183952;
 b=WV2rllWbCTw8ICut0TVKsvo1oGlq5WiYdf8MIJQS91EYefpaQZ00OARFqTHjCFkKizNNMewv
 8fUN561gC+yiziNTEwuApAKQNmno8ySTvhbRJNm++eeDPGNrLht+wiV881rP35fUiv8IA4itcmb
 MsuK1/hBGi1Lq/KPw3iRndqQ=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 0e295c19fa656a75;
	Sun, 06 Dec 2026 17:45:52 +0000
X-Mizu-Trace-ID: 0e295c19fa656a75
X-Migadu-Flow: FLOW_OUT
Message-ID: <387d21a3-565c-42d2-bff2-1f3df9e7781a@linux.dev>
Date: Sun, 6 Dec 2026 17:45:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 04/29] libmultipath: Add path selection support
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-5-john.garry@linux.dev>
 <sashiko-outbox-204058@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204058@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_094559_045548_A912580B 
X-CRM114-Status: GOOD (  10.75  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/8/26 21:07, sashiko-bot@kernel.org wrote:
> [ ... ]
>> +static inline bool mpath_path_is_optimized(struct mpath_head *mpath_head,
>> +				struct mpath_device *mpath_device)
>> +{
>> +	return mpath_head->mpdt->is_optimized(mpath_device);
>> +}
>> +
>> +static struct mpath_device *mpath_numa_path(struct mpath_head *mpath_head)
>> +{
>> +	int node = numa_node_id();
>> +	struct mpath_device *mpath_device;
>> +
>> +	mpath_device = srcu_dereference(mpath_head->current_path[node],
>> +					&mpath_head->srcu);
>> +	if (unlikely(!mpath_device))
>> +		return __mpath_find_path(mpath_head, node);
>> +	if (unlikely(mpath_path_is_disabled(mpath_head, mpath_device)))
>> +		return __mpath_find_path(mpath_head, node);
>> +	if (unlikely(!mpath_path_is_optimized(mpath_head, mpath_device)))
>> +		return __mpath_find_path(mpath_head, node);
>> +	return mpath_device;
>> +}
> [Severity: Medium]
> Should __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() check mpath_path_is_optimized() (or a callback
> returning enum mpath_access_state) instead of reading
> mpath_device->access_state directly?
> 
> mpath_numa_path() and mpath_device_set_live() call
> mpath_path_is_optimized(), which invokes mpath_head->mpdt->is_optimized(),
> whereas __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() inspect mpath_device->access_state. If a driver
> reports path optimization dynamically through .is_optimized() without
> updating mpath_device->access_state (or vice versa), the two checks
> disagree: when current_path[node] is non-optimized according to
> .is_optimized() but still has access_state set to MPATH_STATE_OPTIMIZED,
> mpath_numa_path() falls back to __mpath_find_path() on every I/O, and
> __mpath_find_path() treats that non-optimized path as optimized and can
> re-select it over a genuinely optimized path at a greater NUMA distance.

The driver must be consistent in setting the path state in 
mpath_device->access_state and value reported in 
mpath_head->mpdt->is_optimized(), which will happen with ALUA support.

