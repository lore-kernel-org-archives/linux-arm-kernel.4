Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F420E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0BW07+QP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Feqei/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ms7c5mrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eYucPGfkCDLw53grC8Qr7aTXRTvaMSws5kgSWrWukyY=; b=0BW07+QPS/YhMq
	/deeCBNMHhpuAMCJXUwseXYSTPfmwQqO2D3BnTB79cR+jg6GxXmS5y8F4DD6P1zNvbrDc8b5PlLkV
	k2Qxo9YvVe9Zj9UEgnGADK1y92nNtJWARKceqlh29V9P5CUQEN5RzYhGpY9BbedTSIe2JcmDa2RdL
	p/Yi2HZqSWyCdsdGN9GOaFOK/k8UEgzTqahn/lKgZiJDyaYk0WFfwHj/lsPPNw7KDsgcCaThVutIP
	mFd2fu/t6KevYCssKqHOoCsUll4EAXWwc4gReaNlXFRu+/PNFFmPO6OKOwzKKmsrLVg7N5DYw9I+7
	KjD0bHsfgEKzaOgIAtHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCce-0000000H5c6-0NmF;
	Thu, 17 Dec 2026 14:38:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcU-0000000H5Yb-0W6w
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:11 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQd1N3463523
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eYucPGfkCDL
	w53grC8Qr7aTXRTvaMSws5kgSWrWukyY=; b=j9Feqei/of4ksjEh2EAqY3UR3n2
	hytuBx+Otqh0S794pufwQNL38L+p3aiHe6cTomeNgwf+Bvav6vE+zRkh0GkeWvD9
	0IT0QSGmTYOdWF1a4a7g+vO+zq8OhhQFDF+Kvk+lM8ajZwZC19m/ersYuXgIzG3P
	+qx1hidsj+l9aukmXAFiklh8hIlkt/47hUf00gpVV8Oh8Cl2MqsAn7qABWuK3f16
	mI+kyy2xs5Dp1cMzOewgodfUo83EI8yZ04ZfaJJBwdLHeUQnNNkMdxPB0ijhNhNS
	Q0VX7coJEIlHu9By6Tp4FY/9fm8f4QCcTGM0fafJUHxiPs+f9ca6B2yiHbQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjjm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:08 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b77be1cc6dso873754c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518288; x=1798123088; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eYucPGfkCDLw53grC8Qr7aTXRTvaMSws5kgSWrWukyY=;
        b=Ms7c5mrto9Z8TUc64LcpqgOvAND5egRin+xySDcj/c3+dx6BGj7jPVVV/ETYY6tSgl
         K4XUbIbkrBMl1+lh2c0Bs/SejlbwW7qVcX5sRmdJcJNM0RgOJMkad3/Q+z/WjzCrtfnJ
         ikTJo0VwM9sKAjYVmg13Aa5tBLGD+Na+PHnc7CbkMth3ofONoHCcaQAql4ufRxJvIXWz
         yO9/bCZfvYAr4/2NzC++AlOE88gHuAt+weXQi3QiwNECEdAn/c0nYZMxXq1QUxP5KmAy
         Kg2iYcYBD3TKLRO9NemM0s3gK9N+Cv8rvHso0ItBrh+pUEMClgmOQJgJLfLvP5QLqhPs
         Ejgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518288; x=1798123088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eYucPGfkCDLw53grC8Qr7aTXRTvaMSws5kgSWrWukyY=;
        b=vPv4y9Up/NPM4U6Pa46v0S/7udk5eMDdCNDXnH+X4MD0QJqeG4pa470OMoRVhyBJEv
         Su30Pu+d2UZinv6NRdhKJpqoaHDEf8LsKjwUDQUTwhcOdWNrs/7g+Ac9XWC7R8gE0ukM
         CU3z0ch686SJrANF4YwQ9hCJZgy1WowPRoiCckBellylZKjnh5z6szwbQRYGYhAmSV6/
         7MyJVQxTvJX8ozUJmbLaE7P4oL5vWCyt9pgsSCPlKdpt3Etryh5lbIKZ1tXk5M3EUoCe
         /UFxCrsbBHxkAWXk5kPNd/LeK3k+Ma0jEj0UUkVe3DXotvAO9ogYU7I90ADoi5MpHgOK
         pVyg==
X-Forwarded-Encrypted: i=1; AL+hErGirhqcF3wjtoFnvRw0sia0pBUY8FmKZI3VEhr1eM030LUPXQJPqpQCvlik8Y//R8qfA42FAKuPtorfo9Vfs8oC@lists.infradead.org
X-Gm-Message-State: AB4q+uETKLOAmnwiOcSe98KkttXIW/lhihxbTTrWXa7OzIU+LfNLsmtf
	PZ5HwsevSocxPnlk24P0duHLJuHSiClHSD1RrGdur7euyZixBGi29zJTypzrc5/bkn79g4X6Zjq
	yyjMvL8EmoMbPhgH1AdAKqUw7zxXar7A6/hf/5+9IlITq/VsEe5gR4DpuxE4OvSk/fi7FEBiYHK
	0G9w==
X-Gm-Gg: AZFdTZcp2S2Qvr6CEzy7URRGswJiNDDg7XphroHVvWdmZCp46/grgUC+T1V1s/uC4z0
	pAospKIm5hPyymyJPUeImXzBJciYRNN77HebcAGVTNDsMl76PBUh/tx8sr/2EgGYR8Tp2xXzza9
	27WgepK0O1hzdL9hf9MUWbRkCh3EtrbFsd14uzZpO6r3xzJOTg/HmfSz7jOhsVqeQMq9znY2t40
	RSherkXqNuoqfEfdm491D81ZeCTwKy68q/KiRJLYfwIatTVZ7ATpQuB3n9QchSs4oyhCluJANAp
	YTx9wBpCDdxkaa6rE1KxBvybCUucSvBcBMT4BoG1O7vrTBlrukKd93qCxyeeC/IoWBd2AjHUIOV
	RbmJbrAzU2APWHU56H5AvDjAyFbuSSAya8DkQpeLZ6Sg54Y7iFP2ynEpL0d0pPXNDoJwVebpBmd
	+iPgc2KrTEBxomP4sS5iZJZs0gZ7Ig79OeN/c=
X-Received: by 2002:a05:7023:a4d:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1bc0c4e6f92mr1597683c88.29.1797518287863;
        Thu, 17 Dec 2026 06:38:07 -0800 (PST)
X-Received: by 2002:a05:7023:a4d:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1bc0c4e6f92mr1597650c88.29.1797518287172;
        Thu, 17 Dec 2026 06:38:07 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:06 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 1/5] coresight: cti: Convert trigger usage
Date: Thu, 17 Dec 2026 06:37:53 -0800
Message-Id: <20261217143757.1367045-2-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: XNnDip45BLmORc6Aa0UMi7A28o2M1Wuq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXyRBbHWmpiDR0
 SifmcC7fTzel2kB/cjQN6qXfzA7dJ603Gaq0mYZ5EGuUXArjQKeIi5yNKC8u5mp3wzUzm+Dplmy
 j/ncZPQbXKpUR1aiWUr1SqXgEhsqoPAldrs80qlQeyLR8ELMiy3HSjFwuKc4tYmKRKGW+0CEokj
 xHnD4NHgZlncZx8hmmYhN514np2Vv01nfvCwPhzh1AZsK7ur2qNtLa2/ycgVfcym6O7ojpeoU8R
 oxUfRA0wSICTfp8qk/7Grcd4C70E4Ku1opC6FSaW/1ABQNIbVBy5j7YmXhiHOkiGGnQ+3DwzSsK
 QY/qTw7uPYRXTP+Ud6p6qZ+z0WRjw4Z+70kyUXbCpU97NVy4b5NEKFhLR2BwjVKNtQ6us0O2LQ8
 X5JNEDDjmMPrbQnCvriyyzsv5cAskaEe834cHhtHbNQiQq41/JWJVCVZd0cfFnckQjkDHR8WXZV
 /yus+szvKOFFiuLg1HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX+zi2InbGVMON
 v2WBLlrk9O5yG0kCJeNpBIv77e4h/XHWVDi4LrbR7G+waq4OdsiF/U0n2n/Cd7xZvA/qfT7RUNo
 u0wqAYLeHM334oaPJ3xsliiXAmUvekw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f3d1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=7CQSdrXTAAAA:8 a=03L6-AN8r9fFBX3gB7cA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: XNnDip45BLmORc6Aa0UMi7A28o2M1Wuq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1011 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063810_288862_F9949F85 
X-CRM114-Status: GOOD (  22.28  )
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

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Replace the fixed-size u32 fields in the cti_config and cti_trig_grp
structure with dynamically allocated bitmaps and arrays. This allows
memory to be allocated based on the actual number of triggers during probe
time, reducing memory footprint and improving scalability for platforms
with varying trigger counts.

Also add a bounds check in cti_allocate_trig_con() to ensure the caller
does not pass in/out signal counts larger than nr_trig_max.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
Signed-off-by: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-core.c  | 70 +++++++++++++++----
 .../coresight/coresight-cti-platform.c        | 26 ++++---
 .../hwtracing/coresight/coresight-cti-sysfs.c | 14 ++--
 drivers/hwtracing/coresight/coresight-cti.h   | 12 ++--
 4 files changed, 87 insertions(+), 35 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-cti-core.c b/drivers/hwtracing/coresight/coresight-cti-core.c
index 17786ffa92ce..dba7cf3adcb5 100644
--- a/drivers/hwtracing/coresight/coresight-cti-core.c
+++ b/drivers/hwtracing/coresight/coresight-cti-core.c
@@ -161,8 +161,8 @@ void cti_write_intack(struct device *dev, u32 ackval)
 /* DEVID[19:16] - number of CTM channels */
 #define CTI_DEVID_CTMCHANNELS(devid_val) ((int) BMVAL(devid_val, 16, 19))
 
-static void cti_set_default_config(struct device *dev,
-				   struct cti_drvdata *drvdata)
+static int cti_set_default_config(struct device *dev,
+				  struct cti_drvdata *drvdata)
 {
 	struct cti_config *config = &drvdata->config;
 	u32 devid;
@@ -181,6 +181,31 @@ static void cti_set_default_config(struct device *dev,
 		config->nr_trig_max = CTIINOUTEN_MAX;
 	}
 
+	config->trig_in_use = devm_bitmap_zalloc(dev, config->nr_trig_max,
+						 GFP_KERNEL);
+	if (!config->trig_in_use)
+		return -ENOMEM;
+
+	config->trig_out_use = devm_bitmap_zalloc(dev, config->nr_trig_max,
+						  GFP_KERNEL);
+	if (!config->trig_out_use)
+		return -ENOMEM;
+
+	config->trig_out_filter = devm_bitmap_zalloc(dev, config->nr_trig_max,
+						     GFP_KERNEL);
+	if (!config->trig_out_filter)
+		return -ENOMEM;
+
+	config->ctiinen = devm_kcalloc(dev, config->nr_trig_max, sizeof(u32),
+				       GFP_KERNEL);
+	if (!config->ctiinen)
+		return -ENOMEM;
+
+	config->ctiouten = devm_kcalloc(dev, config->nr_trig_max, sizeof(u32),
+					GFP_KERNEL);
+	if (!config->ctiouten)
+		return -ENOMEM;
+
 	config->nr_ctm_channels = CTI_DEVID_CTMCHANNELS(devid);
 
 	/* Most regs default to 0 as zalloc'ed except...*/
@@ -189,6 +214,7 @@ static void cti_set_default_config(struct device *dev,
 	config->enable_req_count = 0;
 
 	config->asicctl_impl = !!FIELD_GET(GENMASK(4, 0), devid);
+	return 0;
 }
 
 /*
@@ -219,8 +245,10 @@ int cti_add_connection_entry(struct device *dev, struct cti_drvdata *drvdata,
 	cti_dev->nr_trig_con++;
 
 	/* add connection usage bit info to overall info */
-	drvdata->config.trig_in_use |= tc->con_in->used_mask;
-	drvdata->config.trig_out_use |= tc->con_out->used_mask;
+	bitmap_or(drvdata->config.trig_in_use, drvdata->config.trig_in_use,
+		  tc->con_in->used_mask, drvdata->config.nr_trig_max);
+	bitmap_or(drvdata->config.trig_out_use, drvdata->config.trig_out_use,
+		  tc->con_out->used_mask, drvdata->config.nr_trig_max);
 
 	return 0;
 }
@@ -231,6 +259,14 @@ struct cti_trig_con *cti_allocate_trig_con(struct device *dev, int in_sigs,
 {
 	struct cti_trig_con *tc = NULL;
 	struct cti_trig_grp *in = NULL, *out = NULL;
+	struct cti_drvdata *drvdata = dev_get_drvdata(dev);
+	int n_trigs = drvdata->config.nr_trig_max;
+
+	if (in_sigs > n_trigs || out_sigs > n_trigs) {
+		dev_err(dev, "trigger signal is out of range: in=%d out=%d nr_max=%d\n",
+			in_sigs, out_sigs, n_trigs);
+		return NULL;
+	}
 
 	tc = devm_kzalloc_obj(dev, struct cti_trig_con);
 	if (!tc)
@@ -242,12 +278,20 @@ struct cti_trig_con *cti_allocate_trig_con(struct device *dev, int in_sigs,
 	if (!in)
 		return NULL;
 
+	in->used_mask = devm_bitmap_zalloc(dev, n_trigs, GFP_KERNEL);
+	if (!in->used_mask)
+		return NULL;
+
 	out = devm_kzalloc(dev,
 			   offsetof(struct cti_trig_grp, sig_types[out_sigs]),
 			   GFP_KERNEL);
 	if (!out)
 		return NULL;
 
+	out->used_mask = devm_bitmap_zalloc(dev, n_trigs, GFP_KERNEL);
+	if (!out->used_mask)
+		return NULL;
+
 	tc->con_in = in;
 	tc->con_out = out;
 	tc->con_in->nr_sigs = in_sigs;
@@ -263,7 +307,6 @@ int cti_add_default_connection(struct device *dev, struct cti_drvdata *drvdata)
 {
 	int ret = 0;
 	int n_trigs = drvdata->config.nr_trig_max;
-	u32 n_trig_mask = GENMASK(n_trigs - 1, 0);
 	struct cti_trig_con *tc = NULL;
 
 	/*
@@ -274,8 +317,8 @@ int cti_add_default_connection(struct device *dev, struct cti_drvdata *drvdata)
 	if (!tc)
 		return -ENOMEM;
 
-	tc->con_in->used_mask = n_trig_mask;
-	tc->con_out->used_mask = n_trig_mask;
+	bitmap_fill(tc->con_in->used_mask, n_trigs);
+	bitmap_fill(tc->con_out->used_mask, n_trigs);
 	ret = cti_add_connection_entry(dev, drvdata, tc, NULL, "default");
 	return ret;
 }
@@ -288,7 +331,6 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 {
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
 	struct cti_config *config = &drvdata->config;
-	u32 trig_bitmask;
 	u32 chan_bitmask;
 	u32 reg_value;
 	int reg_offset;
@@ -298,18 +340,16 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 	   (trigger_idx >= config->nr_trig_max))
 		return -EINVAL;
 
-	trig_bitmask = BIT(trigger_idx);
-
 	/* ensure registered triggers and not out filtered */
 	if (direction == CTI_TRIG_IN)	{
-		if (!(trig_bitmask & config->trig_in_use))
+		if (!(test_bit(trigger_idx, config->trig_in_use)))
 			return -EINVAL;
 	} else {
-		if (!(trig_bitmask & config->trig_out_use))
+		if (!(test_bit(trigger_idx, config->trig_out_use)))
 			return -EINVAL;
 
 		if ((config->trig_filter_enable) &&
-		    (config->trig_out_filter & trig_bitmask))
+		    test_bit(trigger_idx, config->trig_out_filter))
 			return -EINVAL;
 	}
 
@@ -687,7 +727,9 @@ static int cti_probe(struct amba_device *adev, const struct amba_id *id)
 	raw_spin_lock_init(&drvdata->spinlock);
 
 	/* initialise CTI driver config values */
-	cti_set_default_config(dev, drvdata);
+	ret = cti_set_default_config(dev, drvdata);
+	if (ret)
+		return ret;
 
 	pdata = coresight_cti_get_platform_data(dev);
 	if (IS_ERR(pdata)) {
diff --git a/drivers/hwtracing/coresight/coresight-cti-platform.c b/drivers/hwtracing/coresight/coresight-cti-platform.c
index 8ab2ed499a8f..ca0eb4d34fd8 100644
--- a/drivers/hwtracing/coresight/coresight-cti-platform.c
+++ b/drivers/hwtracing/coresight/coresight-cti-platform.c
@@ -136,8 +136,8 @@ static int cti_plat_create_v8_etm_connection(struct device *dev,
 		goto create_v8_etm_out;
 
 	/* build connection data */
-	tc->con_in->used_mask = 0xF0; /* sigs <4,5,6,7> */
-	tc->con_out->used_mask = 0xF0; /* sigs <4,5,6,7> */
+	bitmap_set(tc->con_in->used_mask, 4, 4); /* sigs <4,5,6,7> */
+	bitmap_set(tc->con_out->used_mask, 4, 4); /* sigs <4,5,6,7> */
 
 	/*
 	 * The EXTOUT type signals from the ETM are connected to a set of input
@@ -194,10 +194,10 @@ static int cti_plat_create_v8_connections(struct device *dev,
 		goto of_create_v8_out;
 
 	/* Set the v8 PE CTI connection data */
-	tc->con_in->used_mask = 0x3; /* sigs <0 1> */
+	bitmap_set(tc->con_in->used_mask, 0, 2); /* sigs <0 1> */
 	tc->con_in->sig_types[0] = PE_DBGTRIGGER;
 	tc->con_in->sig_types[1] = PE_PMUIRQ;
-	tc->con_out->used_mask = 0x7; /* sigs <0 1 2 > */
+	bitmap_set(tc->con_out->used_mask, 0, 3); /* sigs <0 1 2 > */
 	tc->con_out->sig_types[0] = PE_EDBGREQ;
 	tc->con_out->sig_types[1] = PE_DBGRESTART;
 	tc->con_out->sig_types[2] = PE_CTIIRQ;
@@ -213,7 +213,7 @@ static int cti_plat_create_v8_connections(struct device *dev,
 		goto of_create_v8_out;
 
 	/* filter pe_edbgreq - PE trigout sig <0> */
-	drvdata->config.trig_out_filter |= 0x1;
+	set_bit(0, drvdata->config.trig_out_filter);
 
 of_create_v8_out:
 	return ret;
@@ -257,7 +257,7 @@ static int cti_plat_read_trig_group(struct cti_trig_grp *tgrp,
 	if (!err) {
 		/* set the signal usage mask */
 		for (idx = 0; idx < tgrp->nr_sigs; idx++)
-			tgrp->used_mask |= BIT(values[idx]);
+			set_bit(values[idx], tgrp->used_mask);
 	}
 
 	kfree(values);
@@ -316,24 +316,34 @@ static int cti_plat_process_filter_sigs(struct cti_drvdata *drvdata,
 {
 	struct cti_trig_grp *tg = NULL;
 	int err = 0, nr_filter_sigs;
+	int nr_trigs = drvdata->config.nr_trig_max;
 
 	nr_filter_sigs = cti_plat_count_sig_elements(fwnode,
 						     CTI_DT_FILTER_OUT_SIGS);
 	if (nr_filter_sigs == 0)
 		return 0;
 
-	if (nr_filter_sigs > drvdata->config.nr_trig_max)
+	if (nr_filter_sigs > nr_trigs)
 		return -EINVAL;
 
 	tg = kzalloc_obj(*tg);
 	if (!tg)
 		return -ENOMEM;
 
+	tg->used_mask = bitmap_zalloc(nr_trigs, GFP_KERNEL);
+	if (!tg->used_mask) {
+		kfree(tg);
+		return -ENOMEM;
+	}
+
 	tg->nr_sigs = nr_filter_sigs;
 	err = cti_plat_read_trig_group(tg, fwnode, CTI_DT_FILTER_OUT_SIGS);
 	if (!err)
-		drvdata->config.trig_out_filter |= tg->used_mask;
+		bitmap_or(drvdata->config.trig_out_filter,
+			  drvdata->config.trig_out_filter,
+			  tg->used_mask, nr_trigs);
 
+	bitmap_free(tg->used_mask);
 	kfree(tg);
 	return err;
 }
diff --git a/drivers/hwtracing/coresight/coresight-cti-sysfs.c b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
index 44e5f26bb9ac..2dacca5c094c 100644
--- a/drivers/hwtracing/coresight/coresight-cti-sysfs.c
+++ b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
@@ -719,12 +719,12 @@ static ssize_t trigout_filtered_show(struct device *dev,
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
 	struct cti_config *cfg = &drvdata->config;
 	int nr_trig_max = cfg->nr_trig_max;
-	unsigned long mask = cfg->trig_out_filter;
+	unsigned long *mask = cfg->trig_out_filter;
 
-	if (mask == 0)
+	if (bitmap_empty(mask, nr_trig_max))
 		return 0;
 
-	return sysfs_emit(buf, "%*pbl\n", nr_trig_max, &mask);
+	return sysfs_emit(buf, "%*pbl\n", nr_trig_max, mask);
 }
 static DEVICE_ATTR_RO(trigout_filtered);
 
@@ -931,9 +931,9 @@ static ssize_t trigin_sig_show(struct device *dev,
 	struct cti_trig_con *con = (struct cti_trig_con *)ext_attr->var;
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
 	struct cti_config *cfg = &drvdata->config;
-	unsigned long mask = con->con_in->used_mask;
+	unsigned long *mask = con->con_in->used_mask;
 
-	return sysfs_emit(buf, "%*pbl\n", cfg->nr_trig_max, &mask);
+	return sysfs_emit(buf, "%*pbl\n", cfg->nr_trig_max, mask);
 }
 
 static ssize_t trigout_sig_show(struct device *dev,
@@ -945,9 +945,9 @@ static ssize_t trigout_sig_show(struct device *dev,
 	struct cti_trig_con *con = (struct cti_trig_con *)ext_attr->var;
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
 	struct cti_config *cfg = &drvdata->config;
-	unsigned long mask = con->con_out->used_mask;
+	unsigned long *mask = con->con_out->used_mask;
 
-	return sysfs_emit(buf, "%*pbl\n", cfg->nr_trig_max, &mask);
+	return sysfs_emit(buf, "%*pbl\n", cfg->nr_trig_max, mask);
 }
 
 /* convert a sig type id to a name */
diff --git a/drivers/hwtracing/coresight/coresight-cti.h b/drivers/hwtracing/coresight/coresight-cti.h
index c5f9e79fabc6..ef079fc18b72 100644
--- a/drivers/hwtracing/coresight/coresight-cti.h
+++ b/drivers/hwtracing/coresight/coresight-cti.h
@@ -68,7 +68,7 @@ struct fwnode_handle;
  */
 struct cti_trig_grp {
 	int nr_sigs;
-	u32 used_mask;
+	unsigned long *used_mask;
 	int sig_types[];
 };
 
@@ -145,17 +145,17 @@ struct cti_config {
 	int enable_req_count;
 
 	/* registered triggers and filtering */
-	u32 trig_in_use;
-	u32 trig_out_use;
-	u32 trig_out_filter;
+	unsigned long *trig_in_use;
+	unsigned long *trig_out_use;
+	unsigned long *trig_out_filter;
 	bool trig_filter_enable;
 	u8 xtrig_rchan_sel;
 
 	/* cti cross trig programmable regs */
 	u32 ctiappset;
 	u8 ctiinout_sel;
-	u32 ctiinen[CTIINOUTEN_MAX];
-	u32 ctiouten[CTIINOUTEN_MAX];
+	u32 *ctiinen;
+	u32 *ctiouten;
 	u32 ctigate;
 	u32 asicctl;
 };
-- 
2.43.0


