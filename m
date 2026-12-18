Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218B0606A33E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 17:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g2TdNWyN;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GpSlyIFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lzm8g59h9+ss6DfiFJSJod6gI/Fi+zmFJ7GQM4kyZo0=; b=g2TdNWyN13eizZ
	w0me2lgUNlbaNUDZ1bW6pAmFfJ6QWEaNYc6OYSRSgmO0dZN2i0jVmlYVeEOuoIhsFxFVIrn2m5ZZ3
	Uatr4hqRx/hqV6AizluJACyokaHw95zmiHXXlQCOirTV6u0/6+iX2k/qOeom67ewWIGqe3wKwUopU
	bleOk9bkaZKip3nSE2YTH7ARPW19Jc04smDyaImtp9rVrCWzMlKbBVMwARECs3NawVC90NlP7J+/C
	TTBusbaL3iLdgbx1b76tPUmSaONgAq3sHYPezKsN4ATW1In37HhDkkMSL6STVQ7GMs3i+ZynhXLBD
	tIMxWayfu0HBFNrdfWyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecF4-00000003K8v-26Ch;
	Fri, 18 Dec 2026 17:59:42 +0000
Received: from out-190.mta1.migadu.com ([2001:41d0:203:375::be] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecF1-00000003K8M-2wJB
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 17:59:41 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=OrS3VedfIzrh+hRmP2qMOna+CHcIqDOrb6DzN2BFhQk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616775; v=1; x=1798221575;
 b=GpSlyIFuyUXrx/WeeDauRaOhb2USEDr9pPs4tc8Soqv/UtiqlG44XPlWryWN+S8ZizIRtMyI
 6NJE7gKfoazb/x/W7OvYU715o78Xych/v8EMd0y3U7X0mWnFEUyzfL68ATbLUarNEVIoCKguilb
 hzexa0M6oWJKXgx/FZAPCeQA=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 950c0f1b3ef7b07c;
	Fri, 18 Dec 2026 17:59:35 +0000
X-Mizu-Trace-ID: 950c0f1b3ef7b07c
X-Migadu-Flow: FLOW_OUT
Message-ID: <7cbaaad7-903b-4e50-8465-4d18bc7577ed@linux.dev>
Date: Fri, 18 Dec 2026 17:59:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [LSF/MM/BPF TOPIC] How to move forward with the NVMe/SCSI
 multipathing integration
To: Hannes Reinecke <hare@suse.de>,
 "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>,
 John Garry <john.g.garry@oracle.com>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>
References: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <cfebe59c-0dee-4af0-8970-3f66e43ff135@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_095939_885835_45C16EB5 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 09:56, Hannes Reinecke wrote:
> Hi all,
> 
> John Garry has put a lot of effort in implementing native SCSI 
> multipathing:
> https://lore.kernel.org/linux-nvme/20261108204733.557995-1- 
> john.garry@linux.dev/

Note that this series is now in the mkp-scsi 7.5/scsi-queue

My next challenge is to deal with the sashiko issues - the bulk of the 
reported issues are concerned with the scsi_mpath_dev vs scsi_device 
lifetime. And then ALUA support is also waiting.

However, as far as I am concerned, further contributions are welcome.

> 
> The overall idea was to implement native SCSI multipathing such
> that eventually SCSI and NVMe multipathing could be merged.

The idea was to have a common library (supporting both SCSI and NVMe). I 
then felt that it was too much of a barrier to have all this merged 
initially, so libmultipath is just used by SCSI now.

> 
> But response to that patchset has been ... muted.
> 
> I would like to discuss if SCSI native multipathing is something
> we as a community would want to do, or whether the current dm-based
> approach is 'good enough'.
> 
Cheers,
John

