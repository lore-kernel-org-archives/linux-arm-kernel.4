Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E53606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pf3NMlwj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LYV7Z3VX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=; b=pf3NMlwjfRtmKg
	L9+8tIiyvxMaT7rMIeGmRBDuYftwninPV8JaNJIAsGIRMlXuts4MSu3/Ib3KtUTVVXy4YsGmDhS4L
	59wsi6ysEbpOldev4UpRsPuLbe257DnuSiBwp9cYXVvih2/o+B5kdBt54k789oW+0aTaoQ9giSRgl
	C0o2bvXL1fw9zkrLd6MgYexJagCvoY97kFYqPS8W6HDwmIIts1ZGmFLtHv6IFc26cELCDUPEGbZ1H
	bgbZmBtKOHNbuXojdLpQIk6AsmSjyXEJWOTNXs1fldprVD3dK6JBEuEG4eDqBqo5nrXR4AvGV4zvD
	LYIUWR8XmHpW59gfxwmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WJ-00000001nPO-1jnf;
	Mon, 28 Dec 2026 07:51:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5WE-00000001nMs-3hoA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:51:48 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pEWQ1538386
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LpWM7AcIjyR
	oQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=; b=P1pivle46tzjLh32sa74GJxNrmn
	TaHkfaO+3xovluWqhKOeZ15WyOe60GKUahKDH91SpqL0FHkf7m0evGRFYdgupHTz
	lM67/JEa/rr4D+Zu4Ao/6s0jug9ACWnIHdL0jXJJD9fuHRseFoxzsZbcs5HMJc+3
	HaFXc0RgY+spHV2ABR3/GS5uWaiWIdgwmYiSx0lvWenziLP8CMdfdtPmRvVqpii2
	o/12hNNbox9PfvpG1qFOkwM1e+z0OjyStz51awQYBNOqeJ9qN7PM2YKTvdsso/RF
	dfkS7mB+wN3kMyN5xZgZ+VVeV1w1y/Vk2N64ZcL7RU7FEu8rxWfaQyrBWGw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vajf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so4613980a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444306; x=1799049106; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=LYV7Z3VX1nOOxL1gUHK+tCnFNhRX/S5Xbu8tqnF0pDHh4gQv8LUBufUkIaBN0obWa6
         8C30yCDJDt4hiAHT5SlI0SkZBUG30Eeu/828GtvQHnCmmN7CYYmoEY9n5J5GdfjgfxMB
         btpisd9jd6hWQ4PIT7dfQxzyOW92jZtwQGVsgveaSzWj4knjWCdnw+dJcraPIPHjGFHQ
         xq1KduN91ZNPsYhzW1YKeYcffQkBHFAOKnwcxsKCKx7DIU+8o0tSEGnnBSjqJrn+AWzE
         nPOC8Oj7/vARmwyGI1SAnutbCOab4J1EESBY7D09EwJGDfJvo+vW55aHnqbyyQo4AdcZ
         +cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444306; x=1799049106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=CKD0u7ILx5h6fg/bzjvmXcxWqi9/UzImaZJV4OYfELwIB0isAq6RY+CeOKFxRM4m6+
         g1Rg+FrHrOv1nhBa+0SJrGfrFA10oMo5IXv0fo9EEORNqgrYXeTPdsazjpKIFxmZVx1W
         6v66CQW6iDAoFl4wsXhcf5wQX5BtBkglFZf4Gh/S2jV2jGlVlIv2sEZpl6Qfh6WMX/hW
         53QPEKedBRXQpNpSqqYMNe6bhZwTTfCItSiFH7iIavam2EKPTKt7vcfyDw96z6FKe4ZA
         1Jwei31754yL5RUox7SNkUeeuJBTf/VOpQmfFj5dqgR8SwBc+lKOGOGK3zIkSA8Im3BI
         t9tA==
X-Forwarded-Encrypted: i=1; AL+hErHkjwX13fRTYbJ1JpLEvT46Rz8RuxfG/MEs3w+eNDtYomhaHoMxt09JKbyaqJZvhBXEwKIrvShL5a9GIbDkYeWM@lists.infradead.org
X-Gm-Message-State: AB4q+uHWMd2BlE0R2SzBGE+hLP2MxVxHS8W9YOSrSIuxzY+cdmTytxnO
	4VWTYMuoKdFHyQAn3BYsVyZIYyO7HAkgkDjkb553cJqkvWRX5TfoymRXv5CfJH3BZtVB5rR5ir1
	VVlwiZ4M0VxwD5+ZpnTMmVNt0oaeOW2a/foWOrXbF0xrvpHSCJ8jwzYTocPAHAV/mwRS7QfKP/O
	4ovA==
X-Gm-Gg: AZFdTZevw9ZzKOV+qqkZNziFBEsfQ/PPcBhlFeQ5AvaIC2kbmnA3n3fwowpMRFI4Oih
	D4oIny3NMQLKnaVMUA9RRn5T0PNeEAnzss9fbbRKkLzS6O7MXtLT1EYmPNnc2sB4hnoOTWEez7L
	wOXOxu++TwBrvenXe+JhgAyZCQlCIO0ZZsj6djrMcmqBz9U/JQrJAb5Huxio2JD7T49kG3e2kxC
	9sM9Zeoby1ix9KDuKUaLxatIsUXBG+vafjzy7y4gze2s6WfCcMhUs6d0v1PsUA5Kj/GvqXlidH8
	vietjq3SvXXT7pmWaQXG4ZodU7tvz4bKP/Icd4h6YYPHDSnbU7r6uj3TNeC+RidNsmFk4RQUEUk
	8d7dcLzdlPVQo7/I3ubriCjj7a2nL0WeKJOCTOmuAhNLMT1PFijUF6ZHnmW+gdnFO4L6J0OlVLQ
	hVhHA=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760920a91.40.1798444305704;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760900a91.40.1798444305212;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:44 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 3/4] firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
Date: Mon, 28 Dec 2026 15:51:15 +0800
Message-ID: <20261228075119.171128-4-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b321512 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=WniqMUz2O7rHeUJTV78A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: zSIrQy5aTqwM-l__qY_bSXlO-OURSniv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXwv5K7vhzAGlZ
 LG21gcfgzMNA8PRFrOkSAuqdeASOQXfZd74gZmx679CgYWuj4hJkLuqHM9410gViOpij7L+39mE
 oaXg2ONVDg6nBBZy10RBi6eJuGFl3BfN60K9bv42fRRk75mNRlfbFpgqER4JyU2QxsFRCtBdrQF
 HI2qsQW0tKEngDJIdl+bx5pxG9yNYF8ItEkV3ZaBjxNyzmO7Iak1+Q8kQ7dTqNz+wJR1JJR6MTy
 +p1Lm0ljmO+PkUzwRJUxnbdlQR8IvXs8pmdFQZrjs69imK+VdHjPolzG7bm9w/lx4YD1rdEkuV5
 nlpoeiuFoGaj3N4SRufz46bJVwgXY8jmcROs93elbjsqLClE7wk13qW6C1qvuKf+1XaIUmhG7i/
 FL8PGCcYUszxOr253uPa6rGp+XOQXopcqeErTjBoczuTWzhXJG7cnzQNgiZD1pmcSwhioggwOZQ
 ouEP01mWpSHqIEbl/aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXyGRoskIaQWrK
 vpq0UJ2AhL8o6RRFVm+3rigvy8CePiUgoVofjQ9hqaVMUTXMhn2tIzk37+KeVe11hc1qCQKssJw
 UdOJnuld2SViIw6mKyLpE7QZvDUs36g=
X-Proofpoint-GUID: zSIrQy5aTqwM-l__qY_bSXlO-OURSniv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_235147_123531_01240CFF 
X-CRM114-Status: GOOD (  17.67  )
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

Fix this by using struct scmi_chan_lock for the channel lock, as done
for the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..9d6f38f43ba0 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -106,7 +106,7 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Lock protecting channel access
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +121,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct scmi_chan_lock mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +395,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	scmi_chan_lock_init(&channel->mu);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +466,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	scmi_chan_lock(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +479,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		scmi_chan_unlock(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +502,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	scmi_chan_unlock(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0


