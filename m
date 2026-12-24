Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66376606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lP3T+u2M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5ujbQbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzBep1w1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=; b=lP3T+u2Mk2216b
	v0knCL1PK+kTt7yaoVjPZSbPSnTa8fh9ngRXGGSnzt0QwkC9ZiDn3x5zlaS/XulBY9yqi7WT/FRsT
	vqYhWrS0lxax3NbEnT3e7v6awkuGPe4Sdh+ORlDc9uoWJEKAKJcKnCiz94a2jy9ry/IIN44vIWeQN
	r+LHUAyvCytI47upyb8f42ARXPam4FWeOM753mCiO2YU/7q+RDB8jRMHMesXH33tiotvVGTHXVD4d
	GaZiv9maIoJxIC84FT27ItVhiqHlqsI+vr672pf83yKB8AIRxkB+NdpqPA8hH/Ma1SqSSpRMZ2cqP
	r7DTEyPkvmLCe1kuEeig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfrG-0000000Ermy-1SRk;
	Thu, 24 Dec 2026 10:15:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfrD-0000000Erln-18o3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 10:15:36 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93nwX143707
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DUwQJ4Rx/zN
	O3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=; b=O5ujbQbALrY4uKOubRTvDqDP4Fh
	ElirRBL0HQbMJlcKVMOhMTXIj4hvgmtG7ayRMdCLGu+Qv42oL/2XN+S92RKA6wYh
	8NK1tOtH4xDgAbJUS1nZPI5DUgd3slkrvt0/rMfAoJVWGgFlEjYYr/YMwBDmTYgt
	c+a4adFKUew8I9o+FksxWcyA2EV46cLW/5BbSA9qbChFwgl5hwe4nWLO/GVD5t6y
	756c9fMLTWKG21uAxrc+EOtmWw1BjTBqmfyYFw+tsUeiqtM5NDgkAXsfmPJyQK/v
	4UmjbvqYnYPMgi7M4Jz1sEuHhChrjRA4pwho1LcIWVnhcMpLzvvMwCybstA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jbu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f731a544d6so42875615ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107333; x=1798712133; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=SzBep1w1F1v1PGwAyrfrSm4cXJyc8kz8IEWLRiJCi8WB3I8QjGz1co3lw3Lao6mrkX
         qeJMLkZtcgXMZ8dhDmvLk7kkTX+p+oCvMi0WE/Y1h3Kfl8BOuzz/B2lUTxt54xaRzU+H
         QSJSWECHBD3w3xPTjSea4r3PUENyiAUcbQIZvX7UR8IvJ6m7Nl9IhTp0J8xrfIL/98E3
         vU8rwsbpWLCf3N/vqUlSXrur2ZBLhLjp+YkE+nNWpgRI09cFSLpq3MKym0JqF0tVGtb+
         D/d/k+F3EsiSnxIm3eIM7TDp8tV5ob2Ga702q15aBdLHNooPE9lDjHg16JdUEtEjJmKX
         qSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107333; x=1798712133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DUwQJ4Rx/zNO3qD/H/ZPTbf02Bp0amuyucTmNIwHnN8=;
        b=2zQ0Ib4+8fjgfHIPchzD13gCMbPsNCZEA648XO0JPm+tFMYM+fQSX43Mi6HEIA0KiP
         ob/wxVfeIXz9Lc/oieNeTLriiqALrlpmMGtxqbySWCZ3GHhT3CPE5K5HQURDjcFNil7Y
         W3vJyucsirV/q0VRn/33Qb8OwUTkcCOFstxrzNGOnENgzNh7NeFB18ASw5QbUGMEAPxx
         XZKlTNjSY7+UaqNBMtbPeILJaZOhA4R+PSPc7GKeOEoxn9Oc1/JQOb4Hewa3IE5LdFkb
         LF/1+EGQT+NZpl6LfzbPb0GS9JDgZX7xW6aPGbKRL9Rfw58KT6QvGcnSpEnVAccW6lvV
         YMhA==
X-Forwarded-Encrypted: i=1; AL+hErG6NmrJmOKdr9Y+ehO3UxpH3JvK+mZZHUdPIBksA+xQBBwUvUIlQgRNjio9V4vZoBCYZykW+XI1vhgVVMDNUZrL@lists.infradead.org
X-Gm-Message-State: AB4q+uFlHSPnkRf7iG20Rq5jWdOWz6a5R5w/wQ3XqymLFCPkUWr7Sd3Y
	t28+lTf3cNPb8iPQqImCttmwoAxPATT9iBtWsgh5gDmu1RV4rua7olSWoAJJ2onIMdUJM4WtR6W
	DwgkWaTK2lWc8AyXfL2HZLXA7NXedOEKPI/YlQxoao+cshdwZF5tOPgwLUNvlFLA91E+1dohAr4
	Atog==
X-Gm-Gg: AZFdTZeifMUWjl4qQxbQa0JnThKaVTaBRPi1EZJ8MJ7deEMCXgZseHwJYhLy+vDMG/B
	EpjOOnKAUxcsPrFxX8nakzHUbUWhDnQY0hGEA4FbPDOoNw46AzE/4KnhInGW8AyKaNOg54AsJke
	H8XZBO9Iba9q7DSUrcv80u0zek/QUAQZC158pqX20mmePVrUus0tGojjGD7rxGzVHuE3LcPWkr+
	a8Y45wRzo91A1iempkVzKLql/c2+Ys4z1WTEW3I9DiEcRczJDYnDCJojR15wI8VO/yBZG3DG811
	ZfG3hqqVvYy+mzuOUsXffL0NwQfvoQmMJEhqFVNZYMcvtCyATAyFNZ8Dt2xH+bZMuOPvpUY/EPH
	tdyAczn7rHNA+7ZNlcE6Wu05RqzsKFLBIAnhQo4UeV9C9eP9euCmdVX9mP1LM24VvseE+USvQo2
	4Qy7k=
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87080995ad.7.1798107333098;
        Thu, 24 Dec 2026 02:15:33 -0800 (PST)
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr87080755ad.7.1798107332616;
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:32 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] firmware: arm: scmi: optee: Use a semaphore for the channel lock
Date: Thu, 24 Dec 2026 18:15:07 +0800
Message-ID: <20261224101510.787235-3-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX1pVmt5bXHEZ+
 MmORAqp1j+ofnqDGP/qA2vzMPtvOC5uUQjiDp2S5VAxlGvel/83W02fsyyNAJ/wOVbkQww2UCH+
 s9wKgmQMgtfcmoSNU0LVAT5G8lGltPsaqY41KDyzlAeZMcTNW/lpuN57kmBzq9nbeFHdA87koVV
 AETK6SsKsKmR0zyum67OeCfsrBLEwL7bOyxDGtRP0N/Pw0JOzY5+QlAfNobN8hSS3b1KI6ujNHN
 oO8Ut6HQfOMhwTvrpu52PM9JF23a0thnDDCs4C4F3A1sd/gf51avxztJ5L/K/1D3c0xHAoYPvqL
 MlCUGoS1y/+76lOuGPqD4T67H/3EDLJTFWMta9pjirfo4yI0yet4BOVnJBLn67LrUYxKLoWbk1K
 5Av/heo3TmHvP7Oj2bUdd6Fpm5rPMq+x49LnHwRPBivq4M6bqVsQLrTP95Kb36u24f3ihGpP423
 SmndiGtnI7XS6IUCk7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX3Kg9KOQNYjlN
 fE+3Mx7KH7wTX9AKEwKe3uFxHV/XyG2q6RzcvU5Vtej8FfaP7YIQfvgItOyERXontb4l3ENqlic
 b600ImWH/NLH3Dj4C34DlFTVi3WCNB8=
X-Proofpoint-GUID: PsD2qOAT8ZFxYCyGx_oE-IAWTUIFPLrc
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cf0c6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=TZDI6YuE1UL8V_gXJoAA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: PsD2qOAT8ZFxYCyGx_oE-IAWTUIFPLrc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_021535_426608_A2504C90 
X-CRM114-Status: GOOD (  19.38  )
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

The channel lock mu is taken in scmi_optee_send_message() and released
in scmi_optee_mark_txdone(). SCMI Raw mode calls .mark_txdone() from its
deferred worker, scmi_xfer_raw_worker(), so the mutex is released by a
task that does not own it. On PREEMPT_RT a second Raw message written
by the same task before the worker has released the lock then blocks on
that rtmutex for good, as shown for the mailbox transport in the
previous patch.

The lock cannot be dropped earlier: although OP-TEE has completed the
command when .send_message() returns, in Raw mode the reply is read
from the shared memory by that same worker.

Fix this by using a binary semaphore for the channel lock, as done for
the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..c3854f4fe880 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 #include <linux/tee_drv.h>
 #include <linux/uuid.h>
@@ -106,7 +107,10 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Protection on channel access. A semaphore rather than a mutex: it is
+ *   taken in .send_message() and released in .mark_txdone(), which SCMI
+ *   Raw mode calls from its deferred worker, not from the task that sent
+ *   the message.
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +125,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct semaphore mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +399,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	sema_init(&channel->mu, 1);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +470,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	down(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +483,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		up(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +506,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	up(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0


