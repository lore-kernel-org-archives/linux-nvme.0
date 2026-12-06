Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A67606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=seLzYwka;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b1SSf++i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Gazphe/PImmTNSB1595WAiwpIg6lDNEiXV7/0ZyICg=; b=seLzYwkadZ/Pce
	v6/+IcplPwp/1bH87tdOMj6imieIa8zoaxqnHcSZXHwgVuVmOxUUN8xgHa311go3UdohaHdPEjKEH
	AnQvt5686mi0uIUuC1VHAhufdMDj1JCPnCJK6Y4Fy+GwaaHNTepxN2ZtMXHNLXE/3q77mJ3mc5XEs
	gW20hRv457UruhadlWQsaJplKbsbJM4V9Cj199ZQ1zCpw1SWEQRMBumYve8p/at9Jb3rZZCOAhNWl
	oeHSegvobkooMpAc//49oo8DyNOaWYVIxQ6TtuHE7jBkmiPB6uLv0+fWqhvfZG0yaia7/On+Ztk4J
	nhhWC7aZk5O9ETsmE0Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGee-00000003us4-3g3U;
	Sun, 06 Dec 2026 18:08:08 +0000
Received: from out-1.mta1.migadu.com ([2001:41d0:203:375::1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGec-00000003urh-1K9x
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:08:07 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=aDSAy4xl7mHgRZZLEkqTjakL/lIZmmvixL4NE5iFhQI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580484; v=1; x=1797185284;
 b=b1SSf++it9K1JDEztMm9MgV8mmJe++rdD3hRYgvgKcLPbVj+LIVilv9UpC6bWctjYbDEQP+h
 5Keh7KxicnuxkLlpBHEio/H0sKCBDWgq8juFDQb1wNoTf69lvdkmisZQH+Gfavuynv1pJ4moZCX
 xXaw7Gt+dT12aGo7K3lSgtuY=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id f4c488507ad829dd;
	Sun, 06 Dec 2026 18:08:04 +0000
X-Mizu-Trace-ID: f4c488507ad829dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b30981b-10b4-4614-bccf-ccb0fc79d8ab@linux.dev>
Date: Sun, 6 Dec 2026 18:08:03 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 12/29] scsi-multipath: introduce basic SCSI device
 support
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-13-john.garry@linux.dev>
 <sashiko-outbox-204045@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204045@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_100806_526232_373D5E5B 
X-CRM114-Status: GOOD (  21.03  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/8/26 21:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] scsi: CONFIG_SCSI_MULTIPATH depends on SCSI_MOD instead of SCSI
> - [Low] scsi: duplicate MODULE_DESCRIPTION and MODULE_LICENSE in
>    scsi_multipath.c
> - [Low] scsi-multipath: off-by-one truncation check in
>    scsi_mpath_unique_lun_id()
> --
> 
> commit 006413118882829d81f9e30417cb6f7346390426
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: introduce basic SCSI device support
> 
> This commit introduces struct scsi_mpath_device, the scsi_mod.multipath
> module parameter, and per-device multipath allocation and release hooks
> during SCSI LUN scanning and device teardown.
> 
>> diff --git a/drivers/scsi/Kconfig b/drivers/scsi/Kconfig
>> index 90b65bebec703..2491fdf6f563e 100644
>> --- a/drivers/scsi/Kconfig
>> +++ b/drivers/scsi/Kconfig
>> @@ -76,6 +76,16 @@ config SCSI_LIB_KUNIT_TEST
>>   
>>   	  If unsure say N.
>>   
>> +config SCSI_MULTIPATH
>> +	bool "SCSI multipath support (EXPERIMENTAL)"
>> +	depends on SCSI_MOD
>> +	select LIBMULTIPATH
>> +	help
>> +	  This option enables support for native SCSI multipath support for
>> +	  SCSI host.
>> +
>> +	  If unsure say N.
>> +
> 
> [Severity: Low]
> Should SCSI_MULTIPATH depend on SCSI instead of SCSI_MOD?
> 
> SCSI_MOD defaults to y when SCSI=n and BLOCK=y:
> 
> drivers/scsi/Kconfig:
>      config SCSI_MOD
>      	tristate
>      	default y if SCSI=n || SCSI=y
>      	default m if SCSI=m
>      	depends on BLOCK
> 
> When CONFIG_SCSI=n and CONFIG_BLOCK=y, CONFIG_SCSI_MULTIPATH=y can be
> enabled, which selects CONFIG_LIBMULTIPATH=y while skipping scsi_mod.o and
> drivers/scsi/scsi_multipath.o.

ok, if you think so :)

> 
> [ ... ]
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> new file mode 100644
>> index 0000000000000..97f7513b47122
>> --- /dev/null
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -0,0 +1,150 @@
> 
> [ ... ]
> 
>> +static int scsi_mpath_unique_lun_id(struct scsi_device *sdev)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev = sdev->scsi_mpath_dev;
>> +	int ret;
>> +
>> +	ret = scsi_vpd_lun_id(sdev, scsi_mpath_dev->device_id_str,
>> +				SCSI_MPATH_DEVICE_ID_LEN);
>> +	if (ret < 0)
>> +		return ret;
>> +	else if (ret == 0)
>> +		return -EINVAL;
>> +	else if (ret > SCSI_MPATH_DEVICE_ID_LEN)
>> +		return -EINVAL;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Low]
> Should the truncation check test ret >= SCSI_MPATH_DEVICE_ID_LEN instead of
> ret > SCSI_MPATH_DEVICE_ID_LEN?
> 
> In scsi_vpd_lun_id(), a T10 Vendor ID designator with 252 or more bytes is
> clamped to id_len - 4 (252) and formatted with snprintf(id, id_len,
> "t10.%*pE", ...), which truncates device_id_str at 255 characters plus the
> NUL terminator and returns 256 (SCSI_MPATH_DEVICE_ID_LEN). Testing
> ret > SCSI_MPATH_DEVICE_ID_LEN accepts that truncated identifier.
> 

ok, I can address

> [ ... ]
> 
>> +MODULE_LICENSE("GPL");
>> +MODULE_DESCRIPTION("scsi_multipath");
> 
> [Severity: Low]
> Does linking scsi_multipath.o into scsi_mod.o emit duplicate MODULE_LICENSE
> and conflicting MODULE_DESCRIPTION entries in scsi_mod's .modinfo section?
> drivers/scsi/scsi.c already defines MODULE_DESCRIPTION("SCSI core") and
> MODULE_LICENSE("GPL") for scsi_mod.

I have never seen an error, but I can check this.

> 


