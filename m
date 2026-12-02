Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04738606A33B
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 05:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJB0mLti;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gndtH7hV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k5ekHge1YCNCZdx2lGLslEwVoI/+iBdHsVfnuALSKw8=; b=OJB0mLtiuuR5aW
	y1CcpdIsThNjM7sdqmmxoVJ93NbYll5kWKDSHtT/pFFywFuXWtPL6ROJpaS8YECBvUsw4cY6kk9Tc
	e1LKTYKf+jc3T7GEESZlJUjYPrFuyc7a/AvPXrymdwTePgLPFZKnxekY1MpOKSNO3hJHdUr+InXtY
	HgVKEGp94jUkwoeyOEAHe7rmm2pZz3S0zT/p6kJm5XmUab7xf0ezSuHKUax3W9397z1OXQMDp7O2g
	KV7kVNVgOrmGOqWv6JjhZu3cupNbJUVL1eFJ/UNRNohNkq6hW9prlyRYVYOESES2FemEJLWCYniN1
	hZN7Qk9Py7tNnZm3G6gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdDa-0000000AKOz-2zKW;
	Wed, 02 Dec 2026 05:49:26 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdDW-0000000AKNw-2NmS
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 05:49:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796190560; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=k5ekHge1YCNCZdx2lGLslEwVoI/+iBdHsVfnuALSKw8=;
	b=gndtH7hVtrPt5qPTXq9CQZOKkVuk09cLV/y56cE1iFYaNFPRHRLuWeW7wXjlVm/5X39BbmlfHURaqGbXaxNP0Jc1IS6OchTadNpECiREIakhraSnO9ucY8sYqKK1h1ZKmkG8fRgaF/UZbFBUU3BBMk5vr91d/yz66QDwAFtUQvw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XG7Ggz5_1796190559;
Received: from 30.178.67.223(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG7Ggz5_1796190559 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 13:49:19 +0800
Message-ID: <6ac63045-5d8c-45e0-9754-d6336673844c@linux.alibaba.com>
Date: Wed, 2 Dec 2026 13:49:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] nvmet-auth: select the configured DH group from the
 host's list
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
 <20261202034707.3844378-5-kanie@linux.alibaba.com>
 <sashiko-outbox-244823@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-244823@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_214922_779060_4320664E 
X-CRM114-Status: GOOD (  26.97  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/2 12:01, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Critical] nvmet-auth: race and UAF in nvmet_auth_negotiate() via
>   nvmet_setup_dhgroup()
Sashiko is right.
> - [High] nvmet-auth: NULL DH fallback in nvmet_auth_negotiate()
>   downgrades FFDHE
Right, changed in v2.
> It also noticed 1 related pre-existing issue this patch does not
> introduce:
> - [Critical] nvmet-auth: missing dhvlen check in nvmet_auth_reply()
>   bypasses DH exchange [1]
This is a pre-existing issue, I will take a look.
> --
>
> commit 9ae2d361be0af29223daffafb91f03e1b18c83ea
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvmet-auth: select the configured DH group from the host's list
>
> This commit updates DH group negotiation in nvmet_auth_negotiate() to match
> the configured DH group from the host's offered list or fall back to the
> first usable offered group and regenerate the DH context via
> nvmet_setup_dhgroup().
>
>> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
>> index 34c2e14d0bd92..96765add5e4de 100644
>> --- a/drivers/nvme/target/fabrics-cmd-auth.c
>> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
>> @@ -118,17 +118,21 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
>>  	fallback_dhgid = -1;
>>  	for (i = 0; i < data->auth_protocol[0].dhchap.dhlen; i++) {
>>  		int tmp_dhgid = data->auth_protocol[0].dhchap.idlist[i + 30];
>> +		const char *kpp;
>>  
>> -		if (tmp_dhgid != ctrl->dh_gid) {
>> -			dhgid = tmp_dhgid;
>> -			break;
>> -		}
>>  		if (fallback_dhgid < 0) {
>> -			const char *kpp = nvme_auth_dhgroup_kpp(tmp_dhgid);
>> -
>> -			if (crypto_has_kpp(kpp, 0, 0))
>> +			if (tmp_dhgid == NVME_AUTH_DHGROUP_NULL) {
>>  				fallback_dhgid = tmp_dhgid;
>> +			} else {
>> +				kpp = nvme_auth_dhgroup_kpp(tmp_dhgid);
>> +				if (kpp && crypto_has_kpp(kpp, 0, 0))
>> +					fallback_dhgid = tmp_dhgid;
>> +			}
>>  		}
> [Severity: High]
> Does accepting NVME_AUTH_DHGROUP_NULL as fallback_dhgid downgrade FFDHE
> negotiation to NULL DH?
>
> Fallback selection is only used when ctrl->dh_gid is a non-null FFDHE
> group that the host did not offer.  Standard hosts such as the Linux
> NVMe host (nvme_auth_set_dhchap_negotiate_data()) put
> NVME_AUTH_DHGROUP_NULL in the first DH slot ahead of all FFDHE groups.
> Because fallback_dhgid latches onto 0 on the first entry, none of the
> subsequent FFDHE groups offered by the host are considered, and
> nvmet_setup_dhgroup(ctrl, NVME_AUTH_DHGROUP_NULL) tears down
> ctrl->dh_tfm and ctrl->dh_key.  When ctrl->concat is enabled, latching
> onto NVME_AUTH_DHGROUP_NULL also causes negotiation to fail with
> NVME_AUTH_DHCHAP_FAILURE_CONCAT_MISMATCH even if valid FFDHE groups
> follow in idlist.
>
>> +		if (tmp_dhgid != ctrl->dh_gid)
>> +			continue;
>> +		dhgid = tmp_dhgid;
>> +		break;
>>  	}
>>  	if (dhgid < 0) {
>>  		if (fallback_dhgid < 0) {
>> @@ -139,7 +143,8 @@ static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
>>  		pr_debug("%s: ctrl %d qid %d: configured DH group %s not found\n",
>>  			 __func__, ctrl->cntlid, req->sq->qid,
>>  			 nvme_auth_dhgroup_name(fallback_dhgid));
>> -		ctrl->dh_gid = fallback_dhgid;
>> +		if (nvmet_setup_dhgroup(ctrl, fallback_dhgid) < 0)
>> +			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
>>  	}
>>  	if (ctrl->dh_gid == NVME_AUTH_DHGROUP_NULL && ctrl->concat) {
>>  		pr_debug("%s: ctrl %d qid %d: NULL DH group invalid "
> [Severity: Critical]
> Can calling nvmet_setup_dhgroup() here race across submission queues and
> corrupt ctrl->dh_tfm and ctrl->dh_key?
>
> nvmet_execute_auth_send() and nvmet_execute_auth_receive() can run
> concurrently on the admin queue and I/O queues while holding only the
> per-queue req->sq->auth_lock, whereas ctrl->dh_tfm, ctrl->dh_key,
> ctrl->dh_keysize and ctrl->dh_gid are shared across the controller:
>
> CPU0 (queue A)                    CPU1 (queue B)
> nvmet_execute_auth_receive()
>   mutex_lock(&sqA->auth_lock)
>   d = kzalloc(al, GFP_KERNEL)
>   nvmet_auth_challenge()
>     if (ctrl->dh_tfm)
>       data_size += ctrl->dh_keysize;
>     if (al < data_size) ...
>                                   nvmet_execute_auth_send()
>                                     mutex_lock(&sqB->auth_lock)
>                                     nvmet_auth_negotiate()
>                                       nvmet_setup_dhgroup(ctrl, ...)
>                                         crypto_free_kpp(ctrl->dh_tfm)
>                                         kfree_sensitive(ctrl->dh_key)
>                                         ...
>                                         ctrl->dh_keysize = 1024
>     nvmet_auth_ctrl_exponential(...,
>       ctrl->dh_keysize)
>       memcpy(..., ctrl->dh_key, 1024)  <-- heap buffer overflow / UAF
>
> Two queues can also call nvmet_setup_dhgroup() concurrently and double
> free ctrl->dh_tfm and ctrl->dh_key, or free ctrl->dh_tfm while another
> queue is using it in nvmet_auth_reply() -> nvmet_auth_ctrl_sesskey().
> In addition, because nvmet_execute_auth_send() only restores the
> controller's configured DH group via nvmet_setup_auth() when
> !req->sq->qid, a fallback on an I/O queue permanently changes or clears
> ctrl->dh_gid for the whole controller.
>
> [Severity: Critical]
> This problem wasn't introduced by this patch, but in nvmet_auth_reply()
> immediately below, can a reply with dhvlen == 0 bypass the negotiated
> Diffie-Hellman key exchange [1]?
>
> drivers/nvme/target/fabrics-cmd-auth.c:nvmet_auth_reply() {
> 	...
> 	if (dhvlen) {
> 		if (!ctrl->dh_tfm)
> 			return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
> 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
> 					    dhvlen) < 0)
> 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
> 	}
> 	...
> }
>
> When a non-null DH group was negotiated (ctrl->dh_gid !=
> NVME_AUTH_DHGROUP_NULL and ctrl->dh_tfm != NULL), sending data->dhvlen
> set to 0 skips nvmet_auth_ctrl_sesskey(), leaving req->sq->dhchap_skey
> as NULL and req->sq->dhchap_skey_len as 0.  nvmet_auth_host_hash() and
> nvmet_auth_ctrl_hash() then pass the empty session key to
> nvme_auth_augmented_challenge(), and when ctrl->concat is enabled,
> nvmet_auth_insert_psk() derives the TLS PSK with zero Diffie-Hellman
> entropy.
>
> [1] https://sashiko.dev/#/bug/linux-7531dbf0-44f0-49fe-9d48-917996e69355
>


