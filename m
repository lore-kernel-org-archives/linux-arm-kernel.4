Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F382606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Krzh65IX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXkfQ0Sq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj4PyVnD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=; b=Krzh65IXxCZgOP
	jgw71YX+KKwg/CEibWb9DIeyem0KPyx6p09ity+rDxc38Ju9XjDUDgtmOcy+lZM5XRBw6cn/g4ucH
	TnGypy/ZKrrwuBNNzzSM2NWPXpbbN1ReKuYIATMecEMYb6+cpIrhvH3Rx/4jqbDzmccI0YlxJQ0r7
	tLSdx2Vs2dfPeFRSYL5rxWZ7sKt0iazYi4T6ZPB9ia1sEYaPzNmCTIOoghT5p+nT0W+eDb4U28S5P
	jctO1X6O5lXnxiCzoRkdL2O3BSoMrXqm9ce8CaMm3jT0EFD0NBiPqq2dz69ZUBFjK9CiBmi2Oy5Ob
	+eDmLhlByjgUMhUf+J7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WZ-00000001nX5-2LIN;
	Mon, 28 Dec 2026 07:52:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WJ-00000001nQH-44TQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:51:56 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxds1537634
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LptXrACdB4x
	zdPsCm606qsreSaYWVLUP9SD6h5c0SPo=; b=aXkfQ0Sqfd/k1ykqv+QfaaMoZru
	2/V+EvadIMSeIq5NnZs0hE25z9mSUE+W/gM0N2TeWqPi7CWtl6is8/Yhk56U5xbD
	lRWlpoDNmK4170vuG6+eFli/tuFgdJiTo0GiJhnuPnCSErOHMMzqhk+sFWYBiY2d
	5A/Gdc8385wgVPMxpkPoeI9g6WMd61zTGK4LGMahlp/5hWvAw1KIuEaTsRMfGzUK
	uwJ38Do1vrmYeycd3nOApEClQ5aKbhKg+gfTb2aPdYO4H2q14/zfeBZSWKEJ/fKs
	Ln1N3DzseuQrbW0bTDz3eRj4RXfjFImmRqCEU1387/Qda8rcXvGmqOeNomg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vajp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so5002167a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444311; x=1799049111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=Sj4PyVnDuxk9+EGQ+GKegTBj6t2kmMMPYyHY4g1IjrNLyhA+6rBHEFxNeBGpga9PAl
         b2OIt2dS6s5s79dnFL6UgBV7DcPd2OkLkqqK3dovtT3oXMy7RkJTrLlv7RS8sh+CUOWD
         nG7lwMTsE9pkk04DUXez/cvDE8uEKzud6XwOPIIeEQL4Sk7TZ5Ws3hqobU3fP8GBBXp6
         fYcx9MBmHkP/5zrQdia70cpCQ26Z+pZct3xLPOLSN8E3QFKWLphlm0kJdAM95mqfRh0x
         VdUPHnxqp/H9+nUjFFWcrwv1dHi0S0EVCusay814nMPTB8tmXIahipG6FbHzPabgjf0R
         JRow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444311; x=1799049111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=VuHq2EWF8GvXC8IbAYVLk8+WrE/auTi1jJdr5AMPfxWG0GiKBKi03gOj8UnqqKp5JF
         ifRuTA0ftob5VKUJ1O8fiZKUD8hFiNkaWdLoqUHcFtl6fRIXN/oiIWZek3y5P1DLtL0M
         Qx5qSfQA1DPf9en61OP0qT5kCd26dLeEFPZy+KkgBzHvLuwIGGZQvYo/kmqLmIrudY9/
         soNiTkT4Vo2/FL+C/btQmMEJXuVWN8IvZkx1P9t+InlmD96OOig3hjscnjwaGXQO2g96
         O3FL0knfTculu/C3iQrxmgAO6+rHpYoaCWXxXLG/qjeQoBoI7uy6FT6WAmvqQikSaltd
         JWWA==
X-Forwarded-Encrypted: i=1; AL+hErENJbSIcRbXOt3jFOqdrZcAb/RJc7as5AWLRFjF4WLtpDSkTsrU08tGLAh1DzICMJVIXNFy5oMu2fPZBQ6oyJ+d@lists.infradead.org
X-Gm-Message-State: AB4q+uEEDunSR5oGdCIIQhkw5e7wlb2Phj0kaA9XHu/tTG2KspHdNMOb
	nMCYl0CcJH/srHOQHurRsv3uA8zXmJ6ay0UI59TWqKujojs5FEhgtU8vUUOlhbuEO2Gj/ywQBBg
	wotxgvkgiOZJZpaCVthtQIMaR13QBAWAJJdFKdIxJID3pRCweeODzHRaNccZFOIjZ1hzXJnsNrt
	goXg==
X-Gm-Gg: AZFdTZd8AmzMcIwsz4OpHob8guFYnEZwN2bm+uOEZYk1xCG4b7kNEzfwpTIB31aL3Ci
	3nqS+a3x5oBy4MFD58Fue2RjHQALIrz0M0Gdj68I8huMU/M/HCMdwMZb77VP/0mOlcqpUO530Ur
	nCuTdc3sElB51unLgIX4kyCDYL186GSW/QgTAwbrh/svK0/Z8jCMlD5j7VPP9l2YnpV0NtFAkq9
	srB4i7eOhdubZEyUiOD33lRdexguB5ao83hyEp3L/rtwbz1ohN3QYF4pMzZJ2tonIAmn+3/riZS
	xfsEYraQxlClfVlzafc5whz3HZVeIuQW0Diz4qVBnBznQ3kGvGp+V5XaC648mb+PEuBZkgHPz5g
	a9pYGZnm7XMXjbJdBw4chMsRIc/FLCCfneZaSLzbSRRArHtgiYTkF2tjqE21xPQGZNnmk5pXksG
	ePYh4=
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369047a91.23.1798444310845;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369031a91.23.1798444310289;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:49 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 4/4] firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock
Date: Mon, 28 Dec 2026 15:51:16 +0800
Message-ID: <20261228075119.171128-5-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b321517 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=YccdeCJnp0bmUSdYwnAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: tHNzupPAPthaMnG7GeCv6jGyigm-Dql8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXzVldcNQ10jB6
 hDGTkbxvwAanemIrA7t6e4zc4xGcd1PIrleWNlZrS3kwsfVVi22oOkJ+dhdeq32FctjQrFwtcPK
 lmejopsducy4KMXPRY6wVIB2GwZ8DNAJiBsg7kHJA0GrgCNaEszmmYetEVZbZBl87+ZcLRPR0sL
 l9jpWGcDaT6Zzy76S6S9t/B/P32JkV9uwxbSOYS/kAQUEK8YRZzQmYhgc+1uu0zVPNurv0Q8gGW
 hWmnneLCtipDnlGXsztEhu+4BY0Rf+X80PfFK6brV3+Vf8mK8ODqSpB+P1jzlctNZ2+eNWTOC0o
 +iK023NdTiUk6exeVPusc+z0cnNU4mB48a9sge4ab+Ct3jMCYeXE2sKqBDRQCUDsbLz4+tOvusd
 zTF9kP0/81wpmINFvTPwny1CReSC5DAWOVA3JYCtZFQTnA+clT1PbwgKBC8tXJmlelpvdkq4lZb
 Wb2tnhadWeQNX0C7PpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX7kk8uDHWoFbD
 ySbW/C8UwILEUg1pgR+BeUU2IqENorXGPtD3//ABH88i/0SUAk7UxWx3XGt8sy3gvt00y02d+vn
 sshWDU3IFIvc/UvaL60bTGCJDqWugeo=
X-Proofpoint-GUID: tHNzupPAPthaMnG7GeCv6jGyigm-Dql8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_235152_021043_DBE2EE6A 
X-CRM114-Status: GOOD (  18.19  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
mailbox transport earlier in this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using struct scmi_chan_lock for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..0c0319fd4d20 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -63,7 +63,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct scmi_chan_lock shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +105,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		scmi_chan_lock_init(&scmi_info->shmem_lock);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +124,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		scmi_chan_lock(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +132,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		scmi_chan_unlock(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0


