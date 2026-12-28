Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB9F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQRNdLew;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkyYD4Nr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSHUAldD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=; b=LQRNdLewJISX6b
	PxFJOCXjXmZg6qhQAl9DJWETXmRkFbSEnK+zCKgqs1AbSwcaYeE9PtNJzYi61Jt9iMGQPweM7jhgp
	wMHLRq+FvwW3lUhb+dJQ0DiPAxXA+Gxf2mju7syQfxG9joA35WAHcfKU83P5/RIOhhgelHNaHyk7P
	qP5ZjXE8viFe1PCljCrDvNMhPtRhUVs7QcIDC4eb0CmMRw6NILt9/glikMG1gRXRmdXZ4pBGvOBaR
	zG3anxnlZAwAfEA4Un6pzZWh/GzztA/GjOFyz1m1Zz6Y7rxBqSRo9iRjJxanLimKANVfoVL726Seg
	mOf5/pxlrpzZKt/A84ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WJ-00000001nPA-1Kjk;
	Mon, 28 Dec 2026 07:51:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WA-00000001nK6-2b7i
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:51:44 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pEfV2109809
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8QQkclNX1mz
	PGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=; b=bkyYD4NrQP/aXCxW2NiSXe3/bc9
	CcwfGko44AcxJoAvpbK8R+dMLI7K//V+hm1YS5Rm1Jhy8qJkc+ojOGdYdgArUHBK
	ohoQ6IkzuF67hTCaMUIDTcJMyjFjRnGFUZH+syXZXq9eI46O1vxFBZJl90n8K9rR
	gXiF2uvO70Gzd4LjKVocNXcTi+qFhAjJAauiY2dFKcH8qqsQpPEQWIurVFaRwpau
	fyCdpAJLGPGunmrVj87esIkYNZb+RqLnZPvLvJ7GcEkvd1jCGXQ+bHQKAXQDBAjv
	GqmcpVFCN/tpN7aqLP5EI4CXQx0tfmNDAQjyxirIiCTQYtD7pqtXUxRQrKg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7me93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so3252283a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444301; x=1799049101; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=VSHUAldDkSP3+P+HDnkuFhZwfJBOf9UPJIU0Vf9qu8G5n40fL5Hj7S+lCFXVD7LqJQ
         41sbMDSeb3J9CZARlfG5Uu9RD0G+nJ4Kip/iBoZ/Lh1R5gHyUB7dPkThvJaXQgQg61nA
         ynAXym50oyDM5Kdbd9GjwwxEo3FugFkkD4+JTomHFGwoVNeitpggTdljeF1UOePSCoTW
         DuzCchX+g9qu3dGodYyQbYZfi/Yw8Ye+FxCz60D7I0ubjERX9joJ1lotivaGi0T8dAxT
         7OiyRtmAgIJoktbBlZ3HH/ZoCbso4fAXk6Lh/jjF5J4U7RbDE5aSh6aoJlt8kzfdv4nY
         LMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444301; x=1799049101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QQkclNX1mzPGs4HE1iKwC1hMpfAxhLDw5+WAR90jBs=;
        b=yGSZXRw4+/pK1ciQZIOW/coE3FmIsuAqwpexlKrvPQ3xWSbLXeXPc4+RkfDNLeO2pP
         VmC5QURKHrXuEssFhSmvAmYBw4B8ZM9JcsfPGG9euD4xpM9jCXH3Au2C7R0a9aK5ycVf
         lVNt6Pv7ooRhD6MROwpUOK9D6NXTjjU08DmSKIALwLtvDVvwS6oWvtt3/RfEhdJNuf9m
         24yIEh0TNFJYrxaOaWiV6iYq5GxUEB+sjSr7PHbnso8iR7mguyU0lTUl9YwBPlQ8Yboa
         bynt+IL/3nQ2mi09QUoidrVS904BvSdBq0R7Z3XasylVUrHbNRPsoqVMaCxs3YLoWciS
         Z9sQ==
X-Forwarded-Encrypted: i=1; AL+hErFntZnQZNnuR0prI98Md944iIblqgeo2Uec7CbtS8hQP/s0rsONpjQjZ3r/fJIx8kYoGmjyrpPxZ89UOldfLHfu@lists.infradead.org
X-Gm-Message-State: AB4q+uFUTh+DkEUK8Nuvu2v9zrh1EPI+m4xRYstjFEJVoSl6vCRCeRax
	rYM7kJhNO680w2W3hIlYhXPeyL8UdbukauYaNofsjps2mBvTSDFLF/swwX4hb2IRWImiRuk0VT2
	1m41Meu+WAIbHbKSf6R4ooMC4pg9nAYiLN6yNP82hieME8UYLplDhXQWHtuagBGmpb1wDMST6Qs
	1+yg==
X-Gm-Gg: AZFdTZeBEWMLPF9giIK76XYL9qksYdoyNE80W7GVGJAsU56G+v+Rr1pI4IPQ1EZnhPy
	DD0rIy7jWU0TZUdJzIvAYBHekgHT/R3u6SI2nLBPcqkmGAz2KiHkJuSPtmbLPJvWsT8nnZcrWRS
	Xj7XuszYElwxXOpzt4DCoOpIdJWdDRxIblWbmx7B2XHfW2A5xtpXHHDo7bW+ozWtm9LP34/62uD
	Rj7cEt/2RPKHzFpmV21RJMugYZcc3rCi9F2zwstzmdSOQXgvT20Cuz+Q90rv6SEXbJ8ED3zJit9
	7wEbVMaX8Tto35Ltoa4N648tghu5u7Ymnxnd8uA9vZYdiKRXVOlOUIo95j9WNgU0z+4IDCfcpLA
	EBdit+cPdiqdDpwqwuSY/XBTD34cl5aiAF5HCelOkqBmoE/VwskNzgyvDqJUhvNPgJRvxVucSPh
	0FnzQ=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460014a91.10.1798444300611;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr14460001a91.10.1798444300138;
        Sun, 27 Dec 2026 23:51:40 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:39 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 2/4] firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
Date: Mon, 28 Dec 2026 15:51:14 +0800
Message-ID: <20261228075119.171128-3-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: AWnhXGJkGhKjW9FqSsH66EjuQLkh6vku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX8bOnCpf/zKjh
 zuoDezJJlVlAqQqxyE1fdxDNCEqk+pbH0QSihaw4R/nE3SjdA2OoBRIoitP9GSACNgvF740BJ4U
 Pql1yXtzWar03ok1KRE93DMRyk4zvCtJ168cV4p7RKI6L54oqqrfjCsM0Z0yal+DMGlJnynhqGp
 hJIpS1srnwmd7eaKVv1SwDLCIVQbPS5jQCWDxntUwgY8sYNfYMPdb3XyFTmPFwNKdf0nRJ+lWJT
 6ar1ee5ylm9z3rR3KJwKIMvyI7vPRiH1dvS5GsZ8HdXI3r4qLIbGO2K7k+V6tr8d1vATbtvDkMo
 opoozesWqOhRJ6Dq8mvdT9P5q5iLg6kCuwoP0EC6yuTsghcjPadW+MU8Uj5X4g7q8b9SK/2rjlU
 QvakHQYHio7HarJwudRDRM0ndzMn/E6eHk0Bx1sZtkrBbdHI4Zv7MZ2AGV6+5weZ8kpok24wg8c
 1Ojy3uioNAZXhWcnuHg==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b32150d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=qYjGkt_71eyILH-5Dk0A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: AWnhXGJkGhKjW9FqSsH66EjuQLkh6vku
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXzcAAm/4pi+0w
 CvVxYLWf8BGT4JnBqZ3QateQ08ClOPoDI4GlTbL792TLrkYMmpMJfxIPsZqf+v3NYCz8q8gEgQu
 VYIdE5uzubf4F8YIPmTbomXrwYETvRE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_235142_771956_20995C3C 
X-CRM114-Status: GOOD (  19.57  )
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

Fix this by using struct scmi_chan_lock for chan_lock: it is a binary
semaphore, which may be released from another context, when Raw mode
support is built in, and stays a mutex otherwise.

Fixes: da1642bc97c4 ("firmware: arm_scmi: Queue in scmi layer for mailbox implementation")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..2b83dbf58818 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -35,7 +35,7 @@ struct scmi_mailbox {
 	struct mbox_chan *chan_platform_receiver;
 	struct scmi_chan_info *cinfo;
 	struct scmi_shared_mem __iomem *shmem;
-	struct mutex chan_lock;
+	struct scmi_chan_lock chan_lock;
 	struct scmi_shmem_io_ops *io_ops;
 };
 
@@ -221,7 +221,7 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	cinfo->transport_info = smbox;
 	smbox->cinfo = cinfo;
-	mutex_init(&smbox->chan_lock);
+	scmi_chan_lock_init(&smbox->chan_lock);
 
 	smbox->chan = mbox_request_channel(cl, tx ? 0 : p2a_chan);
 	if (IS_ERR(smbox->chan)) {
@@ -300,12 +300,12 @@ static int mailbox_send_message(struct scmi_chan_info *cinfo,
 	 * messages are queued up the clock starts on all messages instead of
 	 * only the one inflight.
 	 */
-	mutex_lock(&smbox->chan_lock);
+	scmi_chan_lock(&smbox->chan_lock);
 
 	ret = mbox_send_message(smbox->chan, xfer);
 	/* mbox_send_message returns non-negative value on success */
 	if (ret < 0) {
-		mutex_unlock(&smbox->chan_lock);
+		scmi_chan_unlock(&smbox->chan_lock);
 		return ret;
 	}
 
@@ -320,7 +320,7 @@ static void mailbox_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 	mbox_client_txdone(smbox->chan, ret);
 
 	/* Release channel */
-	mutex_unlock(&smbox->chan_lock);
+	scmi_chan_unlock(&smbox->chan_lock);
 }
 
 static void mailbox_fetch_response(struct scmi_chan_info *cinfo,
-- 
2.43.0


