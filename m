Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C0C606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 07:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZeXuuINQ;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rXTZcelh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=InN4RWCQkHorRWFQAXEpdFJ6q7mwgZnXwHLWH3BmN3g=; b=ZeXuuINQLCHqxn
	n7OtenG1bceBrbxXbv2LMT6cUYSgKpJeW7gVh2bBdeSXb4EC+ay/JyLQqZCZys2wRPec0iu95Sd7v
	MnFhxQxbwcUNKVJ0/uEbYTaohzP+lHwevhlpU3re19nuxcZkuRuc7a3bANSMMvuvJT/OG9pISTQs7
	SvChLi/niSMwJHjFFOdo7rrL0Co0fQCaZJEWHRTydjyAH5xSeVffgg3J7Hm+MXX/Uf/XW3u/CWgFT
	0BlHz/JcQCxBm/IFqcMffc05wKLth6SmyNfRR7Sz1UUDYz4tftwEHyvJZ2Mdc8KUKcfe9Sj9+fhUo
	mPNVhMEOnzTEB3HUpQXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN8j-00000009ogR-21sg;
	Tue, 15 Dec 2026 07:40:01 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN8g-00000009off-2Qh2
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 07:40:00 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3U9sl3624897;
	Tue, 15 Dec 2026 07:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=InN4RW
	CQkHorRWFQAXEpdFJ6q7mwgZnXwHLWH3BmN3g=; b=rXTZcelh0+3fYPGSWXyGFD
	zvRitVbr6UigHK6r7dbTad050Fga0U2+Nc+NCr0UoxSTf68Oz1w0STZQh77t7R0F
	QXTeqaNA4eWG3com9WZ06SCUzGwqniU0umBNutuvlM8gDHLnHTXsDYzhewo6w1jB
	KyFNHP2NeEAoJXIWBHcCjNbDsdnfiLhGGw+TL7fL1buBIUjCaAXrqglbl9rCVWUH
	T6VEupQe9QNUGJ+UPxyOdr7uVGB+9JKVOzk8aFyIRk8uZ+kO8CvGTrnS561FZviD
	+f2D/rfv3BN4lTKgAKNHX+JPJE38cn7CnbL8FikgI9M61HcDqScsMziKng1ZQQkA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpjkcg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:39:44 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JH3h2976915;
	Tue, 15 Dec 2026 07:39:44 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h0ccj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:39:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF7dhs322741520
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 07:39:43 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B57C58064;
	Tue, 15 Dec 2026 07:39:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5398F58063;
	Tue, 15 Dec 2026 07:39:40 +0000 (GMT)
Received: from [9.61.107.98] (unknown [9.61.107.98])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 07:39:40 +0000 (GMT)
Message-ID: <6375f34a-b221-4f53-b9f5-db3ee917906b@linux.ibm.com>
Date: Tue, 15 Dec 2026 13:09:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] nvme: add a tracepoint for path failover
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
 <20261215022517.1518639-3-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261215022517.1518639-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: rS5B-9fB2zTQwNuaABjw-RlkJyzhrTMr
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b20eec1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=SRrdq9N9AAAA:8
 a=3eNXEHvZGkaWSwl8fkUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX9L9Bt8TaOPIm
 RSxUIQ5vJW+otYMUI4zvJ2g/aJOiLscZxFuMj3pRZIRWYRZJe2iRW3dBrh6pSDPeSRGdNkkWkO3
 wMyigk1mPmDGtzVUBY5lAhB/8dFvyxk=
X-Proofpoint-ORIG-GUID: oK3mgO4Nxq-yAHH1RT0Bbc4rslrTqy0-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX2xs9VIeHF9am
 a3H4+NOh5JozVuRHsXgUKLb1advTzIbowNtzBsKDuO8PwadtqOKw+J/0P63Ek3Mlf6Rbw2o+JXz
 NFoRx2Gt0fE7ZhljXI5ZeDixBgEM8sYK3hRvd/om4aqDIw1uruLnMFyC0QXOgZ8tq9HtscI88sC
 ChMm2fxzEzRVqOcioqefB8/Kmjwu0wue/jN27WR3luct3slb4ZGv+rbSSF+I2qMF15VfTAA0a9P
 OEkQKWUz4+FFUihTOGdVSlWxekHDSBW7fTgFY8JReQQRL52J2ihgK1z7pooP+JUNPYYFTz9Tj0O
 q4w+6x8AzkU9TtYFF7qje71NPcU7qijgdDS1xHt4/p1qOqONMLY1wn0oicbg/nOhv/3iSADBlZ2
 OJ1XhNqYTeQ+/iB7aPfhYN6mznx9xqk/dsVvs+PuJOkunOPNt87nIthd9+q/Xu27qv1G9JPJKz0
 nSFcVKbePHExkh5sotg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233958_628102_EE79FCBD 
X-CRM114-Status: GOOD (  28.81  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 7:55 AM, Guixin Liu wrote:
> When a command fails, nvme_decide_disposition() picks what happens to
> the request next: complete it with an error, retry it on the same
> controller, or requeue it on another path.  The nvme_complete_rq event
> records the status of the failed command, but not which of these was
> chosen.  A failover therefore looks the same as a retry in the trace,
> and the controller and path that gave up have to be looked up
> elsewhere.
> 
> Add a nvme_failover event to nvme_failover_req().  It is emitted before
> the request status is cleared, so it records the status that triggered
> the failover along with the failing path, the namespace id and the
> command.
> 
> A request can also fail over before its command was set up, for
> example while its controller is being deleted.  The event is still
> emitted for those and then carries whatever command fields the request
> holds from an earlier submission.  The nvme_setup_cmd event shows
> whether the command was set up.
> 
> Example output:
> 
>    nvme_failover: nvme0: disk=nvme0c0n1, qid=26, cmdid=4212, nsid=1,
>      cmd=nvme_cmd_write, retries=0, flags=0x4, status=0x2303
> 
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
>   drivers/nvme/host/multipath.c |  3 +++
>   drivers/nvme/host/trace.h     | 43 +++++++++++++++++++++++++++++++++++
>   2 files changed, 46 insertions(+)
> 
> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index ae8059366b57d..cab93fbb903d6 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -8,6 +8,7 @@
>   #include <linux/vmalloc.h>
>   #include <trace/events/block.h>
>   #include "nvme.h"
> +#include "trace.h"
>   
>   bool multipath = true;
>   static bool multipath_always_on;
> @@ -151,6 +152,8 @@ void nvme_failover_req(struct request *req)
>   	unsigned long flags;
>   	struct bio *bio;
>   
> +	trace_nvme_failover(req);
> +
>   	nvme_mpath_clear_current_path(ns);
>   	atomic_long_inc(&ns->failover);
>   
> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
> index 51914956185a0..25ebcad36c8a1 100644
> --- a/drivers/nvme/host/trace.h
> +++ b/drivers/nvme/host/trace.h
> @@ -177,6 +177,49 @@ TRACE_EVENT(nvme_ctrl_state,
>   		show_ctrl_state(__entry->new_state))
>   );
>   
> +#ifdef CONFIG_NVME_MULTIPATH
> +TRACE_EVENT(nvme_failover,
> +	TP_PROTO(struct request *req),
> +	TP_ARGS(req),
> +	TP_STRUCT__entry(
> +		__array(char, disk, DISK_NAME_LEN)
> +		__field(int, ctrl_id)
> +		__field(int, qid)
> +		__field(u32, nsid)
> +		__field(u16, cid)
> +		__field(u8, opcode)
> +		__field(u8, flags)
> +		__field(u8, retries)
> +		__field(u16, status)
> +	),
> +	TP_fast_assign(
> +		struct nvme_ctrl *ctrl = nvme_req(req)->ctrl;
> +
> +		__entry->ctrl_id = ctrl->instance;
> +		__entry->qid = nvme_req_qid(req);
> +		__entry->nsid = le32_to_cpu(nvme_req(req)->cmd->common.nsid);
> +		__entry->cid = nvme_req(req)->cmd->common.command_id;
> +		__entry->opcode = nvme_req(req)->cmd->common.opcode;
> +		__entry->flags = nvme_req(req)->flags;
> +		__entry->retries = nvme_req(req)->retries;
> +		__entry->status = nvme_req(req)->status;
> +		__assign_disk_name(__entry->disk, req->q->disk);
> +	),
> +	TP_printk("nvme%d: %sqid=%d, cmdid=%u, nsid=%u, cmd=%s, retries=%u, flags=0x%x, status=%#x",
> +		__entry->ctrl_id, __print_disk_name(__entry->disk),
> +		__entry->qid, __entry->cid, __entry->nsid,
> +		show_opcode_name(__entry->qid, __entry->opcode, 0),

trace_nvme_setup_cmd() passes "fctype" (last argument) to show_opcode_name().
But I think using 0 here for "fctype" in show_opcode_name() above is intentional
because this trace entry should never be reached for fabrics command. If that's
the case then can we document it either in commit or code?

> +		__entry->retries, __entry->flags, __entry->status)
> +);
> +
> +TRACE_DEFINE_ENUM(NVME_ANA_OPTIMIZED);
> +TRACE_DEFINE_ENUM(NVME_ANA_NONOPTIMIZED);
> +TRACE_DEFINE_ENUM(NVME_ANA_INACCESSIBLE);
> +TRACE_DEFINE_ENUM(NVME_ANA_PERSISTENT_LOSS);
> +TRACE_DEFINE_ENUM(NVME_ANA_CHANGE);
> +

I think above enums should belong to the next patch 3/3 in the series.

Thanks,
--Nilay


