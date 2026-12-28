Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C23B606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mFt0yQlu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2TPgmfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cC8gO2cJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=; b=mFt0yQluTiHtu4
	vbTlvaqNMrN7fSp92T7PO6ELsa9pthvM7dxdfwjRoh321g5R/sqfU8FXT/tCQG3YI0IJQdCLXEV0h
	SQbRIuVr2ZbkOuvjoAZA5ssxCDt1G5TOKS3FZr8XEchK3OBmxYACpOqDmoK2S3fk/1JSS56KXwKeA
	AJbCRbAOq8UcsQqN7elyaZFoFQFKP9gatyROMzZJYeyFXLiJfMzoTGsvP2uM/M73JtBG7Uacx1z5G
	DkQdUJLSyN1jgPIv1zHc7tm7n9aN+xBMQV29AxafuPjKoJD5ICPSSA4DVi9vNqtj9+Nm0Tql8s5Av
	AsH9RocrTsQWKbuYfH9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WB-00000001nKY-0Rpo;
	Mon, 28 Dec 2026 07:51:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5W6-00000001nI8-00FC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:51:39 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pVrA633583
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=93p+eaudFQT
	ECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=; b=X2TPgmfP1D0A8CQmhtMCl7wyyHR
	G7n703UFLOHOSs57J6/7mx3Ky/37wGIRc6OpTJA/cIP/OUlkpbVwMqoIZQfOimg2
	+Ob1qa+uf3tiXd3Iml1rPwRJc/zGYkWP9cocpCBBnvnvmJ4e6rP8UVw8b0cJ0pqo
	eNJ+2iDLHWHLvGPmvvLKE15ep/uL6px/hrJVWZszbxbq/5DQwPeKpJ7ShzWJBSEt
	7UWpv3L9BMDairWGJdaPpw+SIjF9mfvZCU9WLs2UBW/mF0Jy4TUH8dHltds9yz1R
	nFzF6LM5Bs/fQ6PKY9I72+PB3sUIVG406gtr9BDK9J/1t7Ik6UtwWMD6IXw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp4nyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3632108a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444296; x=1799049096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=cC8gO2cJnmy/cG6qEKRUWZrTo/hLX9h0ZHAXqzI8X2R6bVdbMJ8mGfSTCmoNSBhQgr
         Ze8Ja6JJ7zlnph/62mAA1v8UyGLbWNOu/9YVCftauWRm5rMxXX25NJsfP9APXUECizgb
         HOq6nKZlnUZCWYNEM5HdFl1MoTKGFZUW5224USHb3mbsE6IEmB1oWdMiwoRqrwcRLFVx
         Z+cGZmvifKYs8I0bu6kPtXYxxPUfKKjgKm6B6pVoGWwuKbaQ5nmts61ewEwnUZfh0jn2
         axS5XXYCkTfTGmvJ5A3HgMZb1ZzLQFMZ1UqlIh8QJCUWx9nIAXZUlANrPdddiODidcXE
         nVPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444296; x=1799049096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93p+eaudFQTECRgGRvR9t5MgmlrKQxKhuzV1W2jNI+c=;
        b=ec4FtgP1x9iM8q2ABbCTa9DxT5BUzkWbO41Nn6dLUT5aT9PqkCGkEO3DbCdDjTbfyR
         NuhlcPJLbVVk3tpsbLR9k5KRdeA0rsXKAUrTrN3sbHu60ITWxmNtCKJynZfhpI80sD5c
         Yod6cU6h4QtF+WasOBbiAcwSnbQYnY7Ae09h1zHa/kT4398kz4dvY9NTcDMcXNozBGws
         V9BO/SELam9Cb11sXNOlJY9XOjnRTBaNAFi5jSO+Sunje/Tm5Q8LTJ2HGJKtwAPG0dx6
         bqUy82mvkmW9JA0B8tf7gaY8SPjThO3in/D0r2tMqPjkGV8WckGO66M5bgzSIPolRxZ8
         XJNg==
X-Forwarded-Encrypted: i=1; AL+hErFMF5GekwX9qb8dYMHzeAKHwjpVMq5y3DxecuhSSIJy2RPuKyPBVoA7sFV/aAFVd2JdEc8LHVSbp2Aj2DSHEfNI@lists.infradead.org
X-Gm-Message-State: AB4q+uG8oX7GT7BXM0tUQOCXenhV92nfJC/mq88vMqRKf/P+KNm/MJ0o
	bR5wcKkEt7HREmssyEh4qXWmZFyC9AxSMygCWTLWTUBa3h/wbhVTvsWyRI2/TFz0h3tAwlV/Sbf
	BDwpiGonMeTgCNFZYwx7SKEW4FpJlrGwW8yz23Mh6QY0Gbk0PAj02uFYzUUO1K4gTb7p+2oPdwh
	jB6Q==
X-Gm-Gg: AZFdTZfBnbaP71kGULkCQSIOclhJOMVEroonUYGLucKElZvslDB8VSeot5BNhs9bAc0
	b+pupuC0BlI7isySbsL/hz8kyjefwzQKd4mmi24m9JvXL8nrPKbogqFEi4+O0aa186JhJ4vxX4S
	w16Z/xirY39ls2zdttIuKQpw8Tgu+N7NiYXj/zIYGLaiJne4VOuGK3Da2vttRGDHVlRW+u/WFd4
	heQc2kkFmRcFxmja0rDNTnbSh6IvwrFqavUfO/ugWTJ77gtA/UoSadBwgKyXWnyXfV9DIjJGveu
	xyKvJfLG1UtnFLR+zBvFmJG10Cc1XQF7oNM9dBZp10W0a7hIOQmGFan6zwsTf1j/7If88RXvD81
	KJdGSqt8FiBzXW7PDU/bxMD3IinT0SGK5S02mwrDjtmMwLxHN/vX2UP2hjqqKre7ws+mANl2nj8
	qQkU0=
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201212a91.38.1798444295595;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3bc:97c2:4625 with SMTP id 98e67ed59e1d1-3bc97c246d1mr1201187a91.38.1798444295072;
        Sun, 27 Dec 2026 23:51:35 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:34 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 1/4] firmware: arm: scmi: Add a channel lock that Raw mode can release
Date: Mon, 28 Dec 2026 15:51:13 +0800
Message-ID: <20261228075119.171128-2-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: FCAuOVJ6lgJygW-iFjM-MVFOaaSQygrf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXyWLKkDuu8XDX
 xzE5cptaaWxfjerJKvE+94k2INYMDGvTFhD8+LH81fl8lNJfgId7gFsX4rnwXGLWIQk1wNJj7mX
 iAFtCKfaGuzeA6WBdZdAKlQxTUMxEAntQDxVh0JJbZdmBUD2YJOZGyJbcLq7eO9weKMsrObWmHo
 yEhzTEKO6J9KXDYNcJ+kzKgE6TTb+kuYDAu7hJLp5GghbWcak6gT9b17PZknBIGkta5lZAa4LRj
 rsaY+DGVNhJtu7FRYIrRCC+PcCdJ0td0o6eZhAU84IKLBExMPHaFGoFxLjg/cRaIwSOS3J3Ei8K
 Im9hlAVmfXFTD5Le9BAFdWlRU0UU7B2ceKjau1ED1VktZuFSiDfvWbe8OeDQCL8StmHXP5JAu13
 +RsG4kedmfAgYIgiY+VYVr4ppo+MfzU4Oz28VZbboWtyr38++h0LGnxK5JNusPECXAwkIUj/6Xx
 WDK3/htKm193aHCbmJQ==
X-Proofpoint-GUID: FCAuOVJ6lgJygW-iFjM-MVFOaaSQygrf
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b321508 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=b3IeZw3AGro1JLqqQAgA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX3DZhiPMNKaCw
 ucPrLUSlgUZB0pC5WYTM2NB3F7hTRKv/hEfsVpr8hnyG+mJljS13YRPSlMaI3aDs2IsLk+Huwac
 rZnzfc2b+7RQp9VEAlyH1jz77UR7sDw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_235138_156531_1D04BCF2 
X-CRM114-Status: GOOD (  16.09  )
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

The mailbox, OP-TEE and SMC (non-atomic) transports take a mutex in
.send_message() and release it in .mark_txdone(). SCMI Raw mode calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it: on PREEMPT_RT this
can leave the writing task blocked for good on an rtmutex it owns
itself, and CONFIG_DEBUG_MUTEXES warns about it otherwise.

Add struct scmi_chan_lock and its helpers for those transports. When
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled the lock is a binary
semaphore, which may be released from another context; otherwise it
stays a mutex, so production kernels keep lockdep coverage and priority
inheritance on PREEMPT_RT for regular transfers.

Raw mode is meant for testing and debugging only, so kernels built with
it give up lockdep coverage and priority inheritance on these channel
locks, also for regular transfers when
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX is set.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/common.h | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/firmware/arm/scmi/common.h b/drivers/firmware/arm/scmi/common.h
index cdd6f887fae7..f6a9cfb54576 100644
--- a/drivers/firmware/arm/scmi/common.h
+++ b/drivers/firmware/arm/scmi/common.h
@@ -18,9 +18,11 @@
 #include <linux/hashtable.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/refcount.h>
 #include <linux/scmi_protocol.h>
+#include <linux/semaphore.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,56 @@ static inline void scmi_xfer_async_response_disarm(struct scmi_xfer *xfer)
 	scmi_xfer_async_response_arm(xfer, NULL);
 }
 
+/**
+ * struct scmi_chan_lock - Lock held by a transport across a whole transfer
+ *
+ * Some transports take a channel lock in .send_message() and release it in
+ * .mark_txdone(). On the regular transfer path both calls are made by the
+ * task doing the transfer, so a mutex is used, keeping lockdep coverage and
+ * priority inheritance on PREEMPT_RT.
+ *
+ * SCMI Raw mode instead calls .mark_txdone() from its deferred worker, so the
+ * lock is released by a task other than the one that took it, which a mutex
+ * does not allow. When Raw mode support is built in, a binary semaphore is
+ * used instead; Raw mode is only meant for testing and debugging.
+ *
+ * @sem: Binary semaphore, used when Raw mode support is built in
+ * @mutex: Mutex, used otherwise
+ */
+struct scmi_chan_lock {
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+	struct semaphore sem;
+#else
+	struct mutex mutex;
+#endif
+};
+
+#ifdef CONFIG_ARM_SCMI_RAW_MODE_SUPPORT
+#define scmi_chan_lock_init(__l)	sema_init(&(__l)->sem, 1)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	down(&l->sem);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	up(&l->sem);
+}
+#else
+#define scmi_chan_lock_init(__l)	mutex_init(&(__l)->mutex)
+
+static inline void scmi_chan_lock(struct scmi_chan_lock *l)
+{
+	mutex_lock(&l->mutex);
+}
+
+static inline void scmi_chan_unlock(struct scmi_chan_lock *l)
+{
+	mutex_unlock(&l->mutex);
+}
+#endif
+
 void scmi_xfer_raw_put(const struct scmi_handle *handle,
 		       struct scmi_xfer *xfer);
 struct scmi_xfer *scmi_xfer_raw_get(const struct scmi_handle *handle);
-- 
2.43.0


