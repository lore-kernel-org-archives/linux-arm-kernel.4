Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684BA606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K8+aOEOx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diFmxz4T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCgEdhzg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=; b=K8+aOEOxhtLAwb
	bzfy30O1vx0BM3DEDHx6W7naIqa1hffXvOV6kEK4VRk6qJMx8kn8yMFuLCx1ofb4uP7u0mq93T6a3
	vsTh6cFuOVo1Yv5L58mO3pK19ZEShkGNd6kL+2RBP8fu11JzEqNfkRgRWL+/PANLoPSttNqFKUE6H
	P5VUZjgAWIxOjzz5zqA0IezJKUbFj/HxaFSoZG0CsTuzA9pqYyKXRROZBdY0407mfJvMhz0Ipi3ri
	MqQCUfz5Mvtjne17SvV0c8CPi2ljHEhtOIF+41raXaUH5KTPbYccFiMp5HzfTT+rHLIIdSZkIpyly
	gF0LG/eNi8hbNnffDzpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Lg-0000000GMZ7-13Vu;
	Thu, 17 Dec 2026 10:04:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8LW-0000000GMT1-0FTE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:23 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cFLI2944122
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=; b=diFmxz4THeg95dm6
	pyFLaoSRltVFg52eTqUz1rznWZXWBJkXC4ae8OLG01FYe7G9dpWKUB6Zb0Fhny92
	xFjGBaZb3v44tRl/fpJ3Yp0iBCPXVNid5+1QNUYP2jMzFGIQbIDKgizk2TnOkq2m
	ypyR5mNiR+eYKwLuZkWGkKX1yvY5Glz06Yizi/JoeFay2dOFsmljjXlaupTT9OtU
	6Vk9lFf+m6BFtD5eiTGT7VkEaKtl87Mvbqp3pywb4t4rTChMXQRdFdaTf9LnZMJn
	z21rjbVuNA2KbhSNmWuKRbV0VciU2XuzhPP+eLHjiIT4bBLjmuv/RscpXUfsjUER
	MYWJrA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghhv8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:20 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso9057785ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501860; x=1798106660; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=aCgEdhzg/PpjaerVqkcOamF9ZAByIvRk5QeGDvbT3+7FGTw3pajql6XNKmX9ElbbxW
         f1kc2iF4f6wwN5XLO1/Lvx4PDuHPADzZJ/crhA98eXEV6M0/+JZe079zuEkcEeFe7LHi
         xUcCNiMl2jHD7xLPtjTel+s+3D09H884nbsKR0fEw/Mb3/imvvqPegeXDpApoG2pUooJ
         d6xx8i1Ifl7TvnbS3JSEi5euT2qbIKcM5HC6+Dy//Hea6eIB4AEVHytE3TfeUVBayl2y
         Ry2ZHaR1p7wNYDVy8lkibLhKYhQyUhB6PtEW84Ph4t4jciK0RyMKKOi2EiS8beK9q9M/
         QPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501860; x=1798106660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIsehe29b/ATyli5wGl6bzXolAXUefGdS+tqoIgfwH8=;
        b=j2/Ne6w3/60ZtW7BA+8bcKKnvoopFpWmSoHI3IVzjZ9/5eGkAygPr5+gBk6iqr8/Nq
         ELQlr8vMwnZaR2vTJabZqcTlk3DWul95yxK1BkrZVT+5cW3koZiN/ritsJr8rrxHysyy
         iyfgzN/dt8wiIeQU/dWFhysU0Mkk1dayvY5/6bwYeEGMapp5iuMthlH99INL+Y67Qbrm
         ZhRlzfB1q6jRmIk05PqS7ZnsnXmE9LWqZPiM2bBz2AmuPg8G8lt1YgTCmsFmYitynEPE
         DPctZng+T2d89zEtFrK46EMmx2VbpVzqaXr5n74jztMp4Zj0HMwTYunzwHhvmPK70RFf
         EvEA==
X-Forwarded-Encrypted: i=1; AL+hErFOuqdRZoNCAIUwI2cfSyyTgXReG6jk5Esvds4Guvcme3RFP0nks1vc6GNEcHn/G/0qPS9UOA52IAd7NvcC8yVT@lists.infradead.org
X-Gm-Message-State: AB4q+uFVvvzzmL2tzUv08IiKsefzUVWEhdF4aDMze818a3Ne0BrzKLUm
	xdSXv5NoVUjHeycZ9J8wR3EgW29yN+UZ2PbkLkVbLPiAN1jsWg+RvlCN94ejOoensVHwnS+kd9J
	b98eEtxhAK2iqP523v451jsRtsCVzgBL2rMUj7umcn5LbpSVmFQ7PS7/XkH9kOm4f3Ea3Kj+K0V
	MJRA==
X-Gm-Gg: AZFdTZcNoquaRTGZy9s8VCyBrX8fzPTNqi74ci52Aw0TQKOWG4D9S1LNwOkYjt3ShgL
	YuFDgkG5gzt1C8EKidYVxqA8i1V44k++w+PtYnpPXQUbLnDH0BbQKoZrlR6gnAb5eqrK5KxIPyG
	Q0w4rGQDhC7rfONa4rq3a/gNp2cNZT13wTEBF/w3tDQ9n/Nhz6Qya9a1h6fSAu6uQZhOL2BW2qt
	jugW0XfFHGy8ZA+SGT/4bHKgfO4GuucwFmnvt2UAJcPG4lVLXlZPwhdoNFVq35O5cMJQnaB0Ei6
	UVkiVdFXrFhoHIhejvphIcwcQT8G0wSc75dLbObQIQzE+qkL7Kmay6pfj4OazGTtPrpPZ3CX1nk
	nfLOqNjPkc00Ei7hD1sbOVnVJhOR2ony84E6LaqoowZ/LG/kmKCWU/MmJ6tKF94iAz71+XY3VEt
	5FZHjVPRoXGJebG42eRbaqtYKwMaLBwayhiQNXzveOYJJVHwhxgQ==
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252675ad.20.1797501859844;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
X-Received: by 2002:a17:903:3202:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f548b6eafcmr13252295ad.20.1797501859305;
        Thu, 17 Dec 2026 02:04:19 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:18 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:26 +0800
Subject: [PATCH v27 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-3-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5421;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=KdXOPcT2ivXRZBRTwfKZObPBqfGraByTfbLAug+mEEs=;
 b=/MSwxxqVzmWNlg5z+DUkCYU4YPimsugMxnDmt1ETbhApBfmpvWcK3cH6+iX0NXu2qeU8tErl/
 WCsXXGygBSYAIvsmCv4yaHXRpvVuP89GPXzET+mw655ykMOnhf2WkVk
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: opDexlPzyUlq167nZy3OhiAJE-nOOnFl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX/2PjrI/xBKe0
 NEEy9qhKsYAqpBQr3j2RcitNRoEiCHhh4NxHL3T3RQbyquY9GvzjRI5SyWVAv0/QjxUwTTKIfP1
 mrfZsij9rb1rbVUDeMP0IzebCTexqmd+MtjMKkuHa5GVxCi/wQ2enABDaask2zjZSr3qZCDNKMD
 jzRgyrViFB2BotSrzORoVxMw/2v+VkrzNIVNVZneH8ZBK/lyP8fzEZqp52qeOdqPsXzVkrMYrVB
 KjucovvR3llq2ef2fXhvtn5O+OAK1t4Hw4kQUegBbEnvGCyLn5aoVgTMYZBeU6a/7UU6H9FReXf
 VFbi+us37znGyD8C5Etj8zFFASUKe01xjCQRG7NP3L4MkkWS3D9XUDAXYw+isxwGdP/pcUoiDJ2
 T2L9KJ/8BSiTvoF6PVZZ3z531rx+98SQ69t/N7zdAY2Ymt9DhN9CKT50VU4TVCwiQU8mxn7noIj
 Q1U8oaZthHvkhOVddMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX5TAoZ9rnHJxw
 kDAENqKfg9hMFn+20Ot+8J9bYq2VhFiLbP9zb2cwwgOhptf3jcKxJECRuAFzeSeRuJkAxJfM1to
 PgzsS4NrImfSa1NK55Bi1pdoNnohMLc=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b3a4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tEQTSB5ESnbNSym9-dkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: opDexlPzyUlq167nZy3OhiAJE-nOOnFl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020422_349347_876C0794 
X-CRM114-Status: GOOD (  29.52  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 74 ++++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..12384109fbda 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
@@ -1286,12 +1356,14 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 	}
 
 out:
+	/* byte-cntr switches drvdata->sysfs_buf with the lock held */
+	sysfs_buf = drvdata->sysfs_buf;
 	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
 
 	/* Free memory outside the spinlock if need be */
 	if (free_buf)
 		tmc_etr_free_sysfs_buf(free_buf);
-	return ret ? ERR_PTR(ret) : drvdata->sysfs_buf;
+	return ret ? ERR_PTR(ret) : sysfs_buf;
 }
 
 static int tmc_enable_etr_sink_sysfs(struct coresight_device *csdev)
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1


