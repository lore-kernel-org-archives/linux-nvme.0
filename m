Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB50D606A331
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OLwJiuDq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=; b=OLwJiuDq4cexl5
	uoGJdzg8I/zursa5iKjsdkUi64qC9edxh6ZmGxkNNUUpyojeMlVTPSb6ZQ7G2SAM2ob9C1RdJgmFo
	N+2iPCmK5yURP2N8TVw+FUw6Ju6+gxg3F7Zu5rO7LF0l9mWPT3mrNj4YdFjBjC4aq41fseC4bZtob
	EQ3ol7STjFOWiBDsEaH0vh4rdjVQa0wEucszoGn631e9bxppCwjcfDfjwXULGzT8fsN7DI2dB4wBF
	RXD6gQuqsBuiD6P4+JYpwfX3vfchJqe4uuadzDz0b2lMVW6ryg1QfrF1FoNGpNOG7nroGvelKsfNj
	/FEHpJP50FR5rIkCoz3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYyn-00000002mTj-2Rux;
	Fri, 18 Dec 2026 14:30:41 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYyl-00000002mT8-1nrS
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:30:40 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 99E4121DA9;
	Fri, 18 Dec 2026 14:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=j+dOukwiW83rA/JLUM7TEgd8CW1NMjdhUbjnjM+s3nfFxb04u5/iAct/qW6aT6YlYSalHS
	UkMNxWlCBvf9WyJ+Lxk7qqvgA3Y2WTk0B9kqk30gFg7fRB3I2ainL2s9abqTXk9jHYif9X
	1f06cxL6cUaWwOv7K4zX/qcGlxBcX7Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=xZlMebOkbvGw3wFLdtyKCM4Th4qlHRgiVV0KdbplUVjQHZM322m+Lt4vTKUhHnSe32cxoV
	mNG/Rjzl5r5NR2CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=j+dOukwiW83rA/JLUM7TEgd8CW1NMjdhUbjnjM+s3nfFxb04u5/iAct/qW6aT6YlYSalHS
	UkMNxWlCBvf9WyJ+Lxk7qqvgA3Y2WTk0B9kqk30gFg7fRB3I2ainL2s9abqTXk9jHYif9X
	1f06cxL6cUaWwOv7K4zX/qcGlxBcX7Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=xZlMebOkbvGw3wFLdtyKCM4Th4qlHRgiVV0KdbplUVjQHZM322m+Lt4vTKUhHnSe32cxoV
	mNG/Rjzl5r5NR2CQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 204CC134F4;
	Fri, 18 Dec 2026 14:30:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0NBRBI1DJWvEfAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 14:30:37 +0000
Message-ID: <227b9786-8034-4360-8711-1fac40df31a3@suse.de>
Date: Fri, 18 Dec 2026 15:30:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 09/11] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
 <sashiko-outbox-277809@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277809@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063039_640839_1C64EA60 
X-CRM114-Status: GOOD (  20.94  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 2:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: kxchap sysfs serial format diverges from sibling attrs and
>    ABI doc
> --
> 
> commit e523b27feb5cb7841b9c3bbf8f9c6181c25cac4f
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit moves DH-HMAC-CHAP secret parsing into fabrics option parsing by
> creating a dhchap key stored in struct nvmf_ctrl_options, and adds
> kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the key
> serials.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 1826df9161d24..eb1cf2acf72f9 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -183,6 +184,25 @@ Description:
>>   		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>>   		for fabrics controllers.
>>   
>> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
>> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
>> +Date:		December 2026
>> +KernelVersion:	7.4
>> +Contact:	Hannes Reinecke <hare@suse.de>
>> +Description:
>> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing the DH-HMAC-CHAP secret for this controller.
>> +		Reading returns an empty string if not set or an error code
>> +		if the key is invalid.
>> +
>> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing
>> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> +		Same format as dhchap_key.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 3239d402a443f..313ddce553154 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
> 
> [ ... ]
> 
>> +static ssize_t kxchap_host_key_show(struct device *dev,
>> +		struct device_attribute *attr, char *buf)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *key;
>> +	ssize_t count = 0, ret;
>> +
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	key = ctrl->host_key;
>> +	if (!key) {
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return 0;
>> +	}
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret)
>> +		count = sysfs_emit(buf, "0x%08x\n",
>> +				   key_serial(key));
>> +	up_read(&key->sem);
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	return ret < 0 ? ret : count;
>> +}
>> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
>> +
>> +static ssize_t kxchap_ctrl_key_show(struct device *dev,
>> +		struct device_attribute *attr, char *buf)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *key;
>> +	ssize_t count = 0, ret;
>> +
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	key = ctrl->ctrl_key;
>> +	if (!key) {
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return 0;
>> +	}
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret)
>> +		count = sysfs_emit(buf, "0x%08x\n",
>> +				   key_serial(key));
>> +	up_read(&key->sem);
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	return ret < 0 ? ret : count;
>> +}
> 
> [Severity: Low]
> Should kxchap_host_key and kxchap_ctrl_key match the format of tls_key and
> tls_configured_key, or document the 0x prefix explicitly?
> 
> Both kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n",
> while sibling tls_key_show() and tls_configured_key_show() emit bare
> "%08x\n" matching /proc/keys.  Documentation/ABI/stable/sysfs-nvme does not
> mention the 0x prefix and refers to a non-existent dhchap_key attribute.
> 
> Later commit "nvme-auth: distinguish between generated and pre-provisioned
> keys" fixes the dhchap_key reference and adds store handlers using
> kstrtos32(buf, 0, &key_id), which relies on the 0x prefix under base 0, so
> documenting the 0x prefix in sysfs-nvme would avoid stable ABI ambiguity.
> 
Fixed with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

