Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3A0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c4hiuIbi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlvA0cWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d7qfxj7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=; b=c4hiuIbia2SPnZ
	nUshGTr7xexf/2BiWtXSLoLumKMu/3Od5Lvm5Bxr2QyERILPqIX7Lg+DGoc9NRHoNdhD1HPSzXz/n
	d8pivFBCsaJvTaZwJRyhgNF5VFivMnxOZCFBR4D+UeeipaVYAr0q+RNTVtyP+k9W+A3Sr9SUvoqJF
	50eLY6I5/VZPtCjM8bO5W93V4FnHXycF4U5PxT/XhceCX4Qwq6Uqazlz2QeeO8HAlgg7fyqfb/x2R
	3ZB120whlZmfiYVifMDcRplag+d6WB/TTHK90AmOcbFm4JjTJZDphkZmELygH7cxsRqyLqRnenM2X
	FLPscvESQIfWcs1RYCPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfrG-0000000Ermo-155L;
	Thu, 24 Dec 2026 10:15:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfr7-0000000ErkL-1xuh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 10:15:30 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93rh32177307
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Rkixsbh4Aqc
	fmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=; b=DlvA0cWY8eI+TvKDcbFuJFHUcWl
	YesDJAuubIx6cM47p8yfMuNKiPdkNFWj/Fmcw1DNxWOMGtLVA5OYiJQz4PjpfaOw
	Rii+rgtaALOVTJZvsstmZFgbJSs26CXf6imqp5nJB5rksPqO+F+Gs1dqqKrI85cA
	6J4QnzKGTDyiuSgaFRi/u4ifWLVw3oQNCju8FJSaxYaWa8SFZBBSLf7slif9hUYL
	i/iTApt+gPgt2rSSUptBGz/+qoWXETIyzL8M/MweNE1mvzfFce8wdvtLsaZjljGz
	20DkmDwDsbMsLr5H5952YUxb9JG4ddGHT/UZ2BFl1Avvk5IwCuAr5VWqW7A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yvaaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2150126a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 02:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107328; x=1798712128; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=d7qfxj7Bv2CSQWa87bU1ggE9CWVvs+9HUbsM61osk+7JD4Fwhu7LXPihniWq/6Rhdc
         gYfGpbbqy5cRDlQG8OGiuXWUpoXimaSFya22N3YRCQigBl6/qa3wvUYE+KC80q2mo0rK
         twh49JFuWQiFjtRLVwunkpU9eT13zyDdyE9jxAWiMMu6hnVcIXBtGTJ8wYNKN61EmyyF
         KQ0+atac5tKoWcFbG4xaaiZxOFCreDhoZrAIMDKPXhaN98KyON2FyLKjfIFLT53kDbdH
         X9z+yEOIEM1YxcopYQrjeTRjLJsmBYTCY5STvmRtaUu4EFsTpc590IZYGydH33lYe9+p
         dQtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107328; x=1798712128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rkixsbh4AqcfmdBvsh9YWRUVFJLCjRawPUnEPoW9waU=;
        b=HVwhwJWaRPxS/Mf3KLbYLQwq2C3ghpsAVJ1PkwLVqk9YPnUR21uds3Ws1oXARSgcI+
         /PU5Okr7kkHfYyt5xZ9JynKKRspAFVe/wYhSwJUfuXvOdhlsFSoEcCmh7aFHvYazEEiB
         AXDXFouwft8IzFULSSkhHnkly9wQcViny84+X+MGQ9EjiuvegeQQhn83uq/vc2zSmDfA
         V43gFdCwN6RvhpxmkVW50a75OgQsc2+KxY9CdUz6wMu4hSwd1ucngj0wn0MNaghE0eRm
         rS1uN6vbRoZUEXmWPZAaNcueHd1e0rA41SLUriGUDmnVDPTSUhWMgv/rpcbNSFP6kRqJ
         CzIg==
X-Forwarded-Encrypted: i=1; AL+hErGY7AHGv4h/Tp9K7RDVzexAYjKNVVcG5JUJboxNLz8yf7gl2x3ftY4VB00rBhOgRh0Snp8MoR1mqPKyunkNtwus@lists.infradead.org
X-Gm-Message-State: AB4q+uFxR+/a79h2uNR4h4iXYDlmOjgRQxoXlCfVmidzS/xfCRHMKhU7
	Y5V5J2X+Wn6m+ZuHrqjj3HKcfr7dXQxMtnuDLtXHsh6wg3oLaIOTvccq+f67WR9gTg4CdcLEBnc
	ewspkY471/S0X/aonIlKdG5oBlHIEvI2P29gV2/yXqUwy0oDdgXzlEjr7mttL6vKeCDZPcsIAqg
	/r3Q==
X-Gm-Gg: AZFdTZdKtBdRlRFbuVtvISF0INkCzdkfqgkjikUxQDGsaxJzfpkGeNJX43akxnYVxmW
	H5yQjtN4ID6SqSrplpcs1s+RAdRiZ2JKozolSmHEkGaul7PoyvD87fpLBj24izvj7VUBA/xJO71
	5TLxMdNv5ZG/4MZxCgUd3WiBzbRNuaJC1O8gbEzVsiIZUT2LG/0isWlI6t51/Jj5wJQ6SDxPEc4
	qbij3GVPWk5cXVZei3pTHQxFnvRnUs9ucDbXDMQA64DolbTH/Ii69begz8sxRmHJRnQK7TiCNY8
	ScfDy74mo3TTU/zfTKW04/YPrnwN2C5MlvkZvrFedYc9zpZuuIy/z/MvHbhMd+BOMciwqVeYltF
	UX/fZV5HMiggHFWLqgPpWTv3L0WakPV1YJ3T1RNl/NryjKHADlk6udV95wWJ+MrwrJcHYET1BZe
	PeO30=
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73432295ad.34.1798107328106;
        Thu, 24 Dec 2026 02:15:28 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f7721278a8mr73431995ad.34.1798107327606;
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:27 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 18:15:06 +0800
Message-ID: <20261224101510.787235-2-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
References: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: s2E9RqQnmQ4fNdf15e_XfHGKX9_bPxRn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX8wfpRKWhyqan
 08Bd/ECXiVVqu7CRODkzoAHSvhd5IUfxKJb08VMf9sDRMihHlHbq6Uh2pPcJDLptBG+uvmcSITa
 KWAhLA9ngL/6HuCUHldPRaLxF7rlsLVts9xItFm4Qz5gKByUxckrOdmcDcMPwjHCNX2vsQP+7fO
 QyIrmcYl1yfdw2YR5/3bhZeqCMaGRrk+97lMPY53QBTRxAMmkziEqztJ3ZD/zpO7W3tMbiojN6y
 nqMGrpbKugtlAEjoNlmVjpnkhuQ9iGrexTfvfwuu85lAaHrDeve55VI5iPnfgAU41AUDHX6eyjB
 YePVd109xDWG51S9kgzvGIY3IPrv5FIBvyLaa6Gbz40ZqcliGqL6RKsILv03piaggVmmDpC1VE1
 ZCW9RDITUI0bfhKR+IiO/1C5wSWUjWVKvVWQdednbxDG5LUq2DB02oTs9BVb2fB2v0lY8eIkjQN
 e599gmffTIhJQ1yYyBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX5j/Wnx8Y8pf8
 sECGY1+abF9Yx1yf+WOSzEZf0ykcHR+pNeifMlO9b8fVdl7ThcFFl6bh4Zi2SCzfRZupzVFU5uo
 Dd4bF7mkpyKK6phEMU2cnjY9SQS5jQE=
X-Proofpoint-ORIG-GUID: s2E9RqQnmQ4fNdf15e_XfHGKX9_bPxRn
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cf0c0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=GsLh-GQzOUoLrTaVa2AA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_021529_516128_E03A8D43 
X-CRM114-Status: GOOD (  20.68  )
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

chan_lock is taken in mailbox_send_message() and released in
mailbox_mark_txdone(). On the regular transfer path both run in the
same task, but SCMI Raw mode calls .mark_txdone() from its deferred
worker, scmi_xfer_raw_worker(), so the mutex is released by a task that
does not own it.

On PREEMPT_RT, where the mutex is an rtmutex, a task that writes two Raw
messages back to back, before the worker has released the lock taken
for the first one, then blocks on a lock it owns itself. On a Qualcomm
Hamoa IoT EVK with CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y, two BASE
PROTOCOL_VERSION commands written from one shell:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

trigger:

  WARNING: kernel/locking/rtmutex.c:1698 at __rt_mutex_slowlock_locked.constprop.0+0x158/0x188, CPU#2: sh/1003
  rtmutex deadlock detected
  CPU: 2 UID: 0 PID: 1003 Comm: sh Not tainted 7.4.0-next-20261221 #1 PREEMPT_{RT,(full)}
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Call trace:
    __rt_mutex_slowlock_locked.constprop.0+0x158/0x188 (P)
    rt_mutex_slowlock.constprop.0+0x60/0xe8
    mutex_lock+0x58/0x64
    mailbox_send_message+0x2c/0x7c
    scmi_dbg_raw_mode_common_write.isra.0+0x2cc/0x4c0
    scmi_dbg_raw_mode_message_write+0x20/0x2c
    full_proxy_write+0x70/0xac
    vfs_write+0xd4/0x43c

and the writer never returns.

Without PREEMPT_RT the same sequence does not hang, as the second
mutex_lock() just waits for the worker, but the release is still done
by a task that does not own the mutex. With CONFIG_DEBUG_MUTEXES=y:

  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current())
  WARNING: kernel/locking/mutex.c:1009 at __mutex_unlock_slowpath.isra.0+0x240/0x404, CPU#9: kworker/u55:0/148
  CPU: 9 UID: 0 PID: 148 Comm: kworker/u55:0 Not tainted 7.4.0-next-20261221 #2 PREEMPT(full)
  Hardware name: Qualcomm Technologies, Inc. Hamoa IoT EVK (DT)
  Workqueue: scmi-raw-wait-wq-0 scmi_xfer_raw_worker
  Call trace:
    __mutex_unlock_slowpath.isra.0+0x240/0x404 (P)
    mutex_unlock+0x54/0x60
    mailbox_mark_txdone+0x28/0x38
    scmi_xfer_raw_worker+0x9c/0x234
    process_one_work+0x18c/0x2ec

Fix this by using a binary semaphore for chan_lock: it serializes the
channel in the same way and may be released from another context.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..6f0f008930fb 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -12,6 +12,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/semaphore.h>
 #include <linux/slab.h>
 
 #include "../common.h"
@@ -25,7 +26,10 @@
  * @chan_platform_receiver: Optional Platform Receiver mailbox unidirectional channel
  * @cinfo: SCMI channel info
  * @shmem: Transmit/Receive shared memory area
- * @chan_lock: Lock that prevents multiple xfers from being queued
+ * @chan_lock: Lock that prevents multiple xfers from being queued. A semaphore
+ *	       rather than a mutex: it is taken in .send_message() and released in
+ *	       .mark_txdone(), which SCMI Raw mode calls from its deferred worker,
+ *	       not from the task that sent the message.
  * @io_ops: Transport specific I/O operations
  */
 struct scmi_mailbox {
@@ -35,7 +39,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct semaphore chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +225,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	sema_init(&smbox->chan_lock, 1);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +304,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	down(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		up(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +324,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	up(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0


