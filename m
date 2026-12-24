Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0C9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vy04tqcj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=po/Ttlo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLO4W6Xz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=; b=vy04tqcju7vgGz
	HKbGOnOk/XHfE717Q38VwLQ6JWr2kfYYCv6ByzW/Iulxf7uMX2ciVn3LsrJhGktYElayRyCorOEkr
	WL/llolN0rz0VWH5oT2p0BeKBar5ARiz0LjuQGx1Tyswd5IDdMh0MDz2rywrvZ3JlQgl1REt+mgei
	9BWbRZw8boOxbUWcZoDbW9dz6deGvA4TWUddnvTUyLjEK3jmxSzTClCg7l5omUI0fehTp1OCQzTKm
	kvboRGanwkACEVhTnzsCPZ3zesPdQ4GFYDqntsGJnf4jSUuLgQ6OMQMrZyCnlxcEID303vAzp/AKF
	hOzQlqJJDEKLM17p8BqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfrX-0000000EruJ-21Rg;
	Thu, 24 Dec 2026 10:15:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfrI-0000000EroC-0DcC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 10:15:42 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93LFk1000124
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=7b+5DAw35Ke
	8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=; b=po/Ttlo+dRRO1ijd/rf/PsiO/FU
	vrVE/sVU5aVcmvOc2915TPFAz1jLF86lnqnUvOkIvl3n+JyUTlj785Bbc912KT9Y
	nFIV46OmO6owpG2Px8SY5wrvH8H0L5VUvazd0s3CNqIcLNo2XIDrVnZjEdfsAwoS
	5505a7TSu5F57c9+R7pCm2wMJR/4xWc2MzE8uZB/QzcbUe3Gx0EhZwMvMGH0lFaz
	6eB1vtiJn1pwvRkzk7z76ORNPoYLdb9VcpKq6SXd1AaJABLAqjLjvrbco6SmkmX8
	20dKRCy/6G4l9pNCxx+hYtyr1Wzz1daQQJvoOb9vrn1Qls5zvEpou1xpH7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtd6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7720c6979so36089895ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107338; x=1798712138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=RLO4W6XzACtY/hRtTyiqVcRDBBbHgXroEpK7s/ro23bvtfy5lyX4jnSKP+HmhpXV0l
         P0t1kBuNXYoO2SwS37owVpaQnQWIhgOnGUIfRATMdMHkCNRcvXZfUCtkPxHFQCbM/YPB
         EfsDpRkP6SOXUHfxIddjk9cXIgx+jSKBU96cfyg81DYWpjmfeUUHjjzUBOFVV3BwBxdJ
         HSXCAxfc5E3xPhjA9u47wSUMbOduPEHSYHSBpQeUX+oKHF1xRhJ4Kn50rrRbfGsP3UWB
         +F+3N51QKaja8Cv9aam8XiJkgXOHpSMt4v8yLLO6CyYXI3zgBqsghFeUk+UTew7e4MJJ
         tGxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107338; x=1798712138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7b+5DAw35Ke8owTITZST+8g2SwzPIXgkEwq0YT4Jl28=;
        b=M3nGnLRth/UCQYdAGpQlNs5KMeiQ4iOFJgEUKVhfmmz7oKTvolbaioA8i+ZgZoQNLY
         wqZsOlgSAsRp0hDTFjvX6pnaCN4kKHO/RCk4+TdeEvps2oHtd3gekQ/ifpNOE31crHOq
         oTMfgnOTrLFDeOJgb+S2fo1zvDDbpucUUHBbuam+4B4wHpH0GBc3DhJHz3dDCuWZSTW7
         p1a5w6KJT0M5BEloKDAMbI2GWzlzxAf/MkNwY3BKilzo0xVKr4wDfR9Hm0wPXGMG2Nis
         KloJn2pF5e3BEAfqErvg75g93luZQ/iuj+vV2bCOnIz4T5RQPyh6QO1TK1XrIKutWJZi
         dNvQ==
X-Forwarded-Encrypted: i=1; AL+hErHtqUVugtFTGIbOZIC/cbvNLfsaav+hqr0hdfAxVqYpfYwP5v8Ul4USb7InAyqbOd7ULD4JboLmshkFtakcrYom@lists.infradead.org
X-Gm-Message-State: AB4q+uG+x/nhJ3ES8+LRQsJg1WhTsWKTOnTuzm98VyQrXYULS/Jsheb9
	pxIL5xYc4QspQrU5qemMPnUSS+o6g26QwNjRuikW3/FI70XMEzp1uH3diQT7NAdkJlKGpRMwf/Y
	JDdxtxz7UKjRP7Yu71KrDJmza7cXiM9jtd1w90PyKgx8rynmqqffVqcBYgKTeUyGMKQFVsadRij
	Ilrw==
X-Gm-Gg: AZFdTZdOHWxyl10vdk+tCuWOxncMHz3xBbB/KBygXJ8Ob9XmiYFnx6mnk9myCmSq4jD
	ReTHAn6EnNeW6E2VA7ab+M6CltamlMLknDoU68RKlm1c0wV+TTR4e8PPI17Ck1OTKT6mqK1K5bD
	t1Y+XoQvZqj3iozD/e34ELovpiMoCUGTIcficqW4NbcZ+8Z5A8vqGe+zxj3HmwNkIz5qHQjiV8V
	kyfbvauylgWYxD/FRke4ED7Jkgl5ZGJQ/9/ltLkBqCTpgw+ErCifyDX68PqNVzSLJLfse/6zBKD
	79xl46kxyCIA4RfmKT1zyyTRC1WQq/Ypl5p5IPd8JIg3wYsiY1ytUQ4Diy2BH3JEFYZM0b9Mhdz
	5EkN+NWo1fpRryrrSccPfjR1olpSeoS1gbv3qivQM8dzG+cAmpXmc5lnxzk/XlbuauGwq45v7ZI
	tWjIs=
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110485ad.43.1798107338107;
        Thu, 24 Dec 2026 02:15:38 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr77110205ad.43.1798107337635;
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] firmware: arm: scmi: smc: Use a semaphore for shmem_lock
Date: Thu, 24 Dec 2026 18:15:08 +0800
Message-ID: <20261224101510.787235-4-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX53J8NoyT32au
 g5AEiJvLhIShvYmYzNM0ayMOtteXEhRR+k0xDir6OP3WClA8nx7IZp5TIiPAF8S20uorZtVCmev
 gJkXQTRzWtCx8uANleO3/orUaIaTZ/s=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cf0cb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=qAnhzKNIWrbGaMYBKhMA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: WF8I5x_25mR2RhOi7i9DkJKOTQMP1zUc
X-Proofpoint-ORIG-GUID: WF8I5x_25mR2RhOi7i9DkJKOTQMP1zUc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX5vOj170gVuvj
 w8vyWG478ZxgV1TZCQ2Dx2UKLY9vccKfyU2XUL3gRqMoFZhEa33IQUqoR+cHsX22U3ExeclCC/a
 tnVa9auFCjEGAnQOvYk5U3wCgbzqXHx2FWZ4Tk3TTHTGRVa0lnoqMoFgqt0K3sdrqPTAwhNl8+Z
 FgnQDneDWf7V4TXcYdttfsP7G4D5jJaVnyv0xyv674xyQE2jRn1/iE4RRC3pn30o0bCwBM5Icc+
 Oe9RG90IbozOTbNew51dGiDbGbncEetxIa5jVYShcnrMB97p0J+ftp0WmQ461itx255fpTjod56
 3bo2jR+t6aIyObwKvczEjJk7koYrFQcPcXpr/u1IljYoBC2bRC1mBXHoVFk/u7SzFurYsmF8SJp
 Kae7cJZgAzNzkBPpjwJkXnuyNgMHdw49ErwNS8cfCcdHe5v8zGhdjsie+7eNkgOqv67ij+HnOEj
 K4l0z3ViCky+a+zP8Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_021540_218330_B031D432 
X-CRM114-Status: GOOD (  20.77  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the SMC transport is not built for atomic mode, shmem_lock is taken
in smc_send_message() and released in smc_mark_txdone(). SCMI Raw mode
calls .mark_txdone() from its deferred worker, scmi_xfer_raw_worker(),
so the mutex is released by a task that does not own it. On PREEMPT_RT
a second Raw message written by the same task before the worker has
released the lock then blocks on that rtmutex for good, as shown for the
mailbox transport in the first patch of this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using a binary semaphore for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..8b9680d28de0 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -11,13 +11,13 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
-#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/limits.h>
 #include <linux/platform_device.h>
 #include <linux/processor.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -47,7 +47,10 @@
  * @shmem: Transmit/Receive shared memory area
  * @io_ops: Transport specific I/O operations
  * @shmem_lock: Lock to protect access to Tx/Rx shared memory area.
- *		Used when NOT operating in atomic mode.
+ *		Used when NOT operating in atomic mode. A semaphore rather
+ *		than a mutex: it is taken in .send_message() and released in
+ *		.mark_txdone(), which SCMI Raw mode calls from its deferred
+ *		worker, not from the task that sent the message.
  * @inflight: Atomic flag to protect access to Tx/Rx shared memory area.
  *	      Used when operating in atomic mode.
  * @func_id: smc/hvc call function id
@@ -63,7 +66,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct semaphore shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +108,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		sema_init(&scmi_info->shmem_lock, 1);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +127,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		down(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +135,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		up(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0


