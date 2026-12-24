Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5C1606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 07:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2YYkrjo;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dzt4d2wE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=drX2yN156HvmsU8kb2HwOuCRLOjhpJHeCipI7AUXdHo=; b=X2YYkrjoIlylbP
	iykyhLUaXEn2nKa5mnA3lIU1PRi8r24XEPT3EpeVB7HS9CcULQIMPFc+ub6WKxxH4xc9QNg6A3Jd/
	dDIpwgZBDjhoackfVmcZh/utAWmk+0AXp7E1AUK18r93ucSmxZ8rFHbboCLoQjRiZu779Ln7jvqLY
	lVy4YydDaZvuEhPHvq7WZmnbj3UyMg/BryTNb3tgM2enHkLVDZHpcNBpZKF/MRDqywjavma2lGJg7
	7wfeTBiy9ellOF5QVoIBE54vwY+5dZVgyCknZZbVEgLRZ7B82FRLFNL7fHHfVDB3F4dQqnJwZglKQ
	kfZRYfP2G2Ze4yXAhM2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdZr-0000000Ee0P-2LGL;
	Thu, 24 Dec 2026 07:49:31 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdZo-0000000Ee00-1x9m
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 07:49:29 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UIUQ188137;
	Thu, 24 Dec 2026 07:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=drX2yN
	156HvmsU8kb2HwOuCRLOjhpJHeCipI7AUXdHo=; b=dzt4d2wEsocBl9/53pqmib
	pwZEPQ5bnVf2JfEznQb78BGvao+Sta/Pdatua8vIxRDw87cPvgO4jhWe4524TrLX
	aCGtzxkICFXzaaftqcPsu0VLLB6WO3vFo1a6vxcs355yOqWxmaCHcUtHqhCkvXCC
	dX35lf+mAXTGIS0pUDX6UAxeHS6epS8megDOqRo+3ZBKRynorTMrQsMnVchiwgdx
	XVffhFKH9NsKXMb8BpTdZ+/i06kzXnWQg9mZrQARAzN9GgrGg0R35i8PIotl6c10
	gV/kJugNKheqYu4AqzfMLiKdsxIBM8KLD5c87cYLhBbjBSGOHtZfWTJBC/8D1ERg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sg2f4h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:49:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YN33687877;
	Thu, 24 Dec 2026 07:49:13 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19prec-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:49:13 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO7nDgo32309968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:49:13 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F08A458065;
	Thu, 24 Dec 2026 07:49:12 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A502E5805D;
	Thu, 24 Dec 2026 07:49:10 +0000 (GMT)
Received: from [9.61.143.108] (unknown [9.61.143.108])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:49:10 +0000 (GMT)
Message-ID: <ea2d5112-808e-4c7c-9fd3-bdc4454850e1@linux.ibm.com>
Date: Thu, 24 Dec 2026 13:19:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] nvme: multipath: serialize the ANA state update of a
 namespace path
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261223024717.2059863-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261223024717.2059863-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: z-Hr5k5myVZ4MO27wpidC9fi26uxGK1B
X-Proofpoint-GUID: NBOjurV0E6mLU3HnAu5KeIX0oWFyAUN9
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2cce7a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=0k-A6G_em6XRV8la1RoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX+XEask7imLRY
 cJjbnf3U42NjWA3WLgV6FuNhFJ0AD+aTPO9yQhlnbDpe1SThPusFjUDCWWu7pu/iUGjO1XAQpl1
 YpjXyhZj1Dd1KNebDDcSqBk2j2lG/fM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX/cRfci+XALM/
 uNjN1eHbYwIpCpRaKZ5yExGi9l1/55IlXIbdzhbFFHyWXwluqzRAOGyq8la5bIcVhwD1yATFgWg
 PkQGD5WOo5VsXJqyGyIVtJsc1fpLEJ68g/c/3DlFqQTOtqLrhqduQwRpL3girVibXF9XGR01D+3
 Q7x71oLib/QOR14asIzW/al/ukODi03DMjUaQYTaVzA+GxE4Df1JKiuFe0s/vxqLWHdTQna80/9
 fvramBDkaCOFpYIA7yoLHqAMniQMFxcdt/cYEchouVVd5EOd9OPLMuKh92zCZZVUpaOEbaArMvF
 9p42L1p7a3U7pE409Pj/bxsabDWa/oRm6THWzq6V1n+F7LpDXMM4Bd3IZDXmHaoPzWt3YaEKnLi
 phy2ceJ5QUNaEFrkrlWeflDrZ+GU7IBqKU3muzpRgvJ/j3zB8FeOt/BRvqAQxdy3wyHJ8hOF7Lr
 kim8OhFNuXwQDN0bQdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_234928_637881_0FEF4FD9 
X-CRM114-Status: GOOD (  32.99  )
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 8:17 AM, Guixin Liu wrote:
> @@ -1518,24 +1533,43 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>   			.state = 0,
>   		};
>   		int ret;
> +		bool assigned, pending;
>   
>   		mutex_lock(&ns->ctrl->ana_lock);
> -		ns->ana_grpid = le32_to_cpu(anagrpid);
>   		ret = nvme_parse_ana_log(ns->ctrl, &desc,
>   					 nvme_lookup_ana_group_desc);
> -		mutex_unlock(&ns->ctrl->ana_lock);
>   		if (ret == -ENOENT) {
>   			/* ANA log buffer gone: fall back to non-ANA */
> -			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>   			ns->ana_state = NVME_ANA_OPTIMIZED;
> -			nvme_mpath_set_live(ns);
> -		} else if (desc.state) {
> -			/* found the group desc: update */
> -			nvme_update_ns_ana_state(&desc, ns);
> -		} else {
> +			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		} else if (!ns->ana_state) {
> +			/*
> +			 * The path is linked into the controller before we get
> +			 * here, so an ANA log update may have assigned its state
> +			 * already, from a log newer than anagrpid.  Keep that
> +			 * state and the NVME_NS_ANA_PENDING flag; only the log
> +			 * update clears it.
> +			 */
> +			ns->ana_grpid = le32_to_cpu(anagrpid);
> +			if (desc.state)
> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
> +		}
> +		assigned = ns->ana_state != 0;
> +		if (ret != -ENOENT && !desc.state) {
>   			/* group desc not found: trigger a re-read */
>   			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		}
> +		pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		mutex_unlock(&ns->ctrl->ana_lock);
> +		if (ret == -ENOENT) {
> +			nvme_mpath_set_live(ns);
> +		} else if (pending) {
> +			/* the log update clears the flag and sets up the path */
>   			queue_work(nvme_wq, &ns->ctrl->ana_work);
> +		} else if (assigned) {
> +			/* state assigned: finish setting up the path */
> +			nvme_finish_ns_ana_state(ns);
>   		}
>   	} else {
>   		ns->ana_state = NVME_ANA_OPTIMIZED;

The changes are good but I think nvme_mpath_add_disk() has become overly complex.
So I'd reformat it a bit to make it easier to read and reason about.

I'd also updated nvme_set_ns_ana_state() and retain
clear_bit(NVME_NS_ANA_PENDING, &ns->flags) so that from the two call sites from
where it is called, we don't need to explicitly clear NVME_NS_ANA_PENDING.

And at last, I'd update nvme_finish_ns_ana_state() to accept ana_state as an
additional argument because calling it from path where ->ana_lock is not held,
it's not safe to directly access ns->ana_state. So instead we'd take a
snapshot of ana_state while running under ->ana_lock and then pass that snapshot
to nvme_finish_ns_ana_state() (when invoked from  nvme_mpath_add_disk()).

Find below a sample code demonstrating above changes:

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index e2ded689323e..b3f3cfc3d162 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -927,12 +927,25 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
  	return 0;
  }

-static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
-		struct nvme_ns *ns)
+/*
+ * Called with ctrl->ana_lock held: nvme_mpath_add_disk() takes the same
+ * lock to decide whether the state of the path has been assigned.
+ */
+static void nvme_set_ns_ana_state(struct nvme_ctrl *ctrl,
+				  struct nvme_ana_group_desc *desc,
+				  struct nvme_ns *ns)
+	__must_hold(&ctrl->ana_lock)
  {
+	lockdep_assert_held(&ctrl->ana_lock);
+
  	ns->ana_grpid = le32_to_cpu(desc->grpid);
  	ns->ana_state = desc->state;
  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+}
+
+static void nvme_finish_ns_ana_state(struct nvme_ns *ns,
+		enum nvme_ana_state ana_state)
+{
  	/*
  	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
  	 * and in turn to this path device.  However we cannot accept this I/O
@@ -942,7 +955,7 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
  	 * will reprocess the ANA log page in nvme_mpath_update() once the
  	 * controller is ready.
  	 */
-	if (nvme_state_is_live(ns->ana_state) &&
+	if (nvme_state_is_live(ana_state) &&
  	    nvme_ctrl_state(ns->ctrl) == NVME_CTRL_LIVE)
  		nvme_mpath_set_live(ns);
  	else {
@@ -970,6 +983,7 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,

  static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
  		struct nvme_ana_group_desc *desc, void *data)
+	__must_hold(&ctrl->ana_lock)
  {
  	u32 nr_nsids = le32_to_cpu(desc->nnsids), n = 0;
  	unsigned *nr_change_groups = data;
@@ -994,8 +1008,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
  		nsid = le32_to_cpu(desc->nsids[n]);
  		if (ns->head->ns_id < nsid)
  			continue;
-		if (ns->head->ns_id == nsid)
-			nvme_update_ns_ana_state(desc, ns);
+		if (ns->head->ns_id == nsid) {
+			nvme_set_ns_ana_state(ctrl, desc, ns);
+			nvme_finish_ns_ana_state(ns, ns->ana_state);
+		}
  		if (++n == nr_nsids)
  			break;
  		if (ns->head->ns_id > nsid)
@@ -1512,35 +1528,51 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)

  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
  {
-	if (nvme_ctrl_use_ana(ns->ctrl)) {
-		struct nvme_ana_group_desc desc = {
-			.grpid = anagrpid,
-			.state = 0,
-		};
-		int ret;
+	struct nvme_ana_group_desc desc = {
+		.grpid = anagrpid,
+		.state = 0,
+	};
+	int ret = 0;
+
+	if (!nvme_ctrl_use_ana(ns->ctrl)) {
+		ns->ana_state = NVME_ANA_OPTIMIZED;
+		nvme_mpath_set_live(ns);
+		return;
+	}

-		mutex_lock(&ns->ctrl->ana_lock);
+	mutex_lock(&ns->ctrl->ana_lock);
+	if (ns->ana_state) {
+		/*
+		 * The path is linked into the controller before we get here,
+		 * so an ANA log update may have set it up already, from a log
+		 * newer than anagrpid. Leave it alone.
+		 */
+		desc.state = ns->ana_state;
+	} else {
  		ns->ana_grpid = le32_to_cpu(anagrpid);
  		ret = nvme_parse_ana_log(ns->ctrl, &desc,
-					 nvme_lookup_ana_group_desc);
-		mutex_unlock(&ns->ctrl->ana_lock);
+				nvme_lookup_ana_group_desc);
  		if (ret == -ENOENT) {
  			/* ANA log buffer gone: fall back to non-ANA */
-			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
  			ns->ana_state = NVME_ANA_OPTIMIZED;
-			nvme_mpath_set_live(ns);
+			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
  		} else if (desc.state) {
  			/* found the group desc: update */
-			nvme_update_ns_ana_state(&desc, ns);
+			nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
  		} else {
  			/* group desc not found: trigger a re-read */
  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
-			queue_work(nvme_wq, &ns->ctrl->ana_work);
  		}
-	} else {
-		ns->ana_state = NVME_ANA_OPTIMIZED;
-		nvme_mpath_set_live(ns);
  	}
+	mutex_unlock(&ns->ctrl->ana_lock);
+
+	/* anything that can issue I/O must run without ana_lock */
+	if (ret == -ENOENT)
+		nvme_mpath_set_live(ns);
+	else if (desc.state)
+		nvme_finish_ns_ana_state(ns, desc.state);
+	else
+		queue_work(nvme_wq, &ns->ctrl->ana_work);
  }

  void nvme_mpath_remove_disk(struct nvme_ns_head *head)


Thanks,
--Nilay



