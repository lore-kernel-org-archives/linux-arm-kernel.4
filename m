Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E6C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZwtyXD0s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkAaAOxY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=; b=ZwtyXD0se1HREb
	ANWj3EKejDGDPpGK2SSJHqHimDhactYwjgOEa6RlqqmMPM/31FAycOI1fg5EgwZ2GE9ECJ6Cf0hnH
	sxCnFbyogI7n0Jg3MqUyLuDmVLhPXR35Q2W3ylWV4P2TrXHjO3br29M1nikbWJbe7JcCPBXNmGuZm
	MG/qV7mSUm6X19nptoBOqkuAOlSOfOpkaaT5hkPGUsy3RszR9HvZI+L2eGeK4GI/CZNSrKexFzJTP
	dhkDzGccIBAkvW8/x52Bco5dTI5Vs7tG2WpVHMf2CywoSZNumu8imD3lIuXCP00TX+PzqFqgHQPam
	Uq3Q8yPC59z6QyPeD5SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQm-0000000CSLy-04ds;
	Wed, 16 Dec 2026 05:20:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQg-0000000CSH8-1GL3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:19:55 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b0T02939482
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=; b=ZBrNpwvkYe/XUD37
	ZGMkxmgLylmlzWbFXR+8t9mR6FBotHFZYQKI1EcDs77tw8FQf6ucWlAtNR/+9riv
	rItQ0N2G9Szlh2LOVRtUna3tR62B1vZkV1gD+LivQvQwJcSG/zzjw3WrO3JeQed9
	lS3iJI5GaSFD04ZWpLk9pbjj7OMVshd62c1pgyMJVPhqcEE/DVAZwpqRtYQn85Is
	b6XoTP4Q/VyKl40pARjkxqExAAJIvlzSAC+csgfgopjJK5vTRGwGMpaR5tmF/91T
	0FPzQaRc48S+XK/UoDpY7Xj/h91SBZ0co3rp5vdYZhgtVWgaggmGDkJZUa6cX6MJ
	peTDnQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f22s9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1529239a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398393; x=1798003193; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=LkAaAOxYsb9V7qN1+fIWWG7MM4Qb7Of7kh2Ki7OJEfg6SefrBD6Tt//BVzyPRnSQVa
         Qv4Qo7TuEqZyibQZEPGehC/lB2ZlxIAYJIXsA/ZefYe0bpdA7EsopPp+otQwi1LrFVna
         EmAs55FXdmDXIyozKfI+ycFtKInTkHqOmHylitmWpoDH91jGJ0hJVNUH8wRwNBdasM20
         utvKP3MMx3Hc5ifcpHbiRKtavvjdt9mbegeAcN1+qvehAqFvkjyjKMC4qytYL1kVOXFi
         uAGlSq15wz5BkMvSLUcvkPk9nWCdRIykXXAMPf/4V5df5NBAIIIu49MzRyMGHr4CpIfv
         sV+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398393; x=1798003193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=pOYnwAZ/TT913c/Euozc8xTgWiFAfce5VmHEG+L7Xx28mYm9hiU7kANDaniqQlwYbJ
         HdGYbUW0X5Bn6a0E9bXiM9NKsX8xoIF5M3+ZjQjzujrbmSQnTFuBtXfrha3FfCgfK/t/
         95sqOYY2Mi2iMW0vkjapYv6QHlq5zJ5WPLEH4zmELp4GLv+dwdNnRHqKWO7+s5QLCzNC
         7M6Nw4jHZX3VNBqGRMtdjcghdsA4g58U/nZFSXmVdufpAHI2GTet7fb+Loaw+yPxVD5G
         RW2Zi21emWvOD298UuceW3QDoAt27R/CONj3QbIyQWX/0btUtHeWFzeuoCMt2pf+aTQV
         oaLg==
X-Forwarded-Encrypted: i=1; AL+hErEao8Ol4Qt1hb85N1IBCsLuQNdEVYkgZclmF7kgZQF83d9q0pU3/m1b9xENMm0OJnZQNLDya5isMoRPGr2fnSWL@lists.infradead.org
X-Gm-Message-State: AB4q+uGK//Yd+7dAJf63w1yj8SjBACHEohJf8aZ7yQj6cRT166bS5djm
	5PspSZlYdxrpVcC/WpwI5m9ngCIA8IO1vfy1JdG1f3VGZDg4uC4L+WZg7IUOxQ3cavNjUipjld4
	6FUz25zI4pgsqvv4DR1igd01AqC1jVlHEkJP+yqyrZc9HqTuHs8WXul7CKRYkUkGTJ63i/625g/
	bU9w==
X-Gm-Gg: AZFdTZceQZfNogfTf0n5XU2p0qNUToykG+6zV46Ql+7VdukwYgWFuUPQ/k0f8jCGQcm
	CwH3wJapiy2DWZJIdgR7ng7PrSW5bOrGZPd8UNrO3/+2Xvmp5gFrNqZwCbOlLxW/2Qzgbm+GY5O
	D1eIcqGxmSO/MVHUNUPRXvevrIDAXemvwY/4TQuap1Ao1OZ+xFpwD/DvqB5VjUfrKN/PLgqugW7
	IXj1dCwV3mZRaO4iALD+ZjtPuYgcKZ41grnGXcaw4j7IIOB7U1b/Y+DCqPhSCHecC+2x6WtousQ
	AZlardI3uS3jvggZUYCr/qBwqMqFeJHAB0horiqqXwCeLp0uGTENPzt9W0FbvRjh4qI4uQAnKlH
	AP2EBH278K31JzGCT3+11FhlNLA/nRnuod1NNociQ5lhnECA97io1+Llk1X8Wj/7cv1d/Iqq2dj
	WAEHXM903GZpwR+NqmbVBKNdIgl/h/jqC3hURbY0CTJGWBmSsJ4g==
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761042a91.39.1797398393148;
        Tue, 15 Dec 2026 21:19:53 -0800 (PST)
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761018a91.39.1797398392621;
        Tue, 15 Dec 2026 21:19:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:55 +0800
Subject: [PATCH v26 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=6aRdXEKlHDlIfrZPFddCCOo1sATPSExuLAVL/zD66s0=;
 b=6o03fjXHKctSkyZYyquOEtIEv6UAQ91MpumCSZ8Icv2QZRI3Qladz+V4h4j6IxluKXZMbl0Dl
 afGy/WHkyimCjdvsXZExxI83qTShdSb4TXCvfGT7gnSy9kFDOugsG8K
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: u4zVKaWdpKFjPb7I_NgTwNTw9StJopEy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXzf9B2YK9oMzV
 WoTy6iPHX2bZZSxWdaqV5xuQ5rl3O8SL1i5aZHaE6UMXRag+HtvV0p82LqEgBNLXZBngcDEoUL7
 ErpCnFm70OI1LYCe9h4LE2ffuOtZrMg9LbiVx0G0+Kg9UgPzqvQfy/8oWWQ3VHii+aGHqoSOcyo
 9fqB3qmj89RW+qDJtEV9UijdF50S187//u0GbRb1p4JKR4i21258cErUGsJhFwfDPAnDxVbrb/M
 Gds7MM1VFcR6XuPHZFnVpQxwhaHrG0XUlMSHJAiGX/6V76iqjP50tbv5aVzbX0Yrlr9YA5gIneu
 AM6FnbOE+4c6wznmscIA2XNhx3S6FEF7d8WgjxKjptRgDFY0JIGaDuHOF/Cyb08lffR1BKriMbH
 9ozPNbPhB5GPJvX3geASZWDWocc2b3mkVlgd8xMo59M6y8z7boYBUJ29Mdub/TbbUfQstfk2Mwj
 cRITrk9nOGvFYOj4cKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX+aosgHtq6dsk
 FvWi82sCqrzoJ4Y2LtAoXjcrqRcE/lB3BgnLvo7TWIGfIZEpRYcCyF6WUz8dfVeJPdx6muzyvVG
 rKS4xyA/HEWNL/yIv0sEof9vOXoFz/k=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b221f79 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: u4zVKaWdpKFjPb7I_NgTwNTw9StJopEy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_211954_374767_7BBB5C95 
X-CRM114-Status: GOOD (  17.50  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index d9073d3890a2..73310a44eec8 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1


