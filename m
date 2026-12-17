Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA8A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNSN24zz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YX/qjtAG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtyX0mNZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=GNSN24zzveYqu7
	FfSrxJfyA+VgdGpW4ia1eD9lJp0eOC8qm+jD9fbOr1wMRIkvXYKDGP2lg/+wBBvQdaAG8BM2+5Lrg
	2FAY+4F5L1aiPbmDGscoG0155p4kmtodSZ0K/R8+tEta2aLm+JscNh489gPGboLoUBAj49HR41Gvn
	JwenJ2/TtXXeMlJaxUfNXo/dPmeNz+0bv81Qfxyn1qEf4fyrKYs/KqTKeffsIqWHLl2+QapwUwnFX
	xl0JUKglN1isIr9ALpV3FjZ53vnhAZIRxPiRfAbjvZrOQAOqLGemT9as9T6DJWZDA6gxo0/lfvWaW
	kEtHaGAIQ7iOcLAS0maA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Lg-0000000GMZI-1ZEx;
	Thu, 17 Dec 2026 10:04:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Lc-0000000GMWQ-2ejL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:31 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c7sk2772923
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=YX/qjtAGKjP27KCZ
	cu9t2IxVydpSqIoASHbPFXeqEOjyPORhGRKSrjO+1jXhRJHM3Qj/2CV/ESV4gl04
	t6TbnMzU1qMNP6CmoMRtrAyE/g0ZL5GvuRXg0aDQ078hEjgjD+RQ6BlymtXTnNoY
	EC9bFa+Q2EXwkS1ODOmX+XsBi5D4Tyd2yo904dYexXKs8bMtSYS7DQLRNyBaO18Y
	xKDlUo3Z3wt62Kx3pApiRpu2WukdaT73v6yOLvL+EZYlJmp0KaAQ3wtUTxU6JAI0
	Dn+k1lp+21YKlsZNOFp9pXKYonfTohZRLB7cbZt83EKJQQmlxEUygFmSDzB29PKm
	XmEGnA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3c0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso6896585ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501867; x=1798106667; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=KtyX0mNZIZSLYCem1hHasGWPmPtlmKXWzFPQ0QKvHM3sA5BCGUZx5J7l5s3qVUEa+I
         +scjImR3VhSyXXm7RfIL5Ax5bKsOnv68MFz8tJ4qQt0dF8r6GH179mxKxxUdjSlt1hzg
         E8BNNTbtJn9EXY7/qofSMdSBBqstwJ6fxJP03DUsEEhjYHDIogIH3Qf2ORmIA3hRXK1N
         42rch0VVhGQfRLNnlg37WMrQvslquCe/LS8Q44cqQLdp8u6Lp1V/fVOneeESbajXuuRs
         FJFPVeBoisBuuULiCsRmlOKQb6ThZpP+4wE7Ob7p/GT6es0+qx/DaLHAoUlKRfEYQuZ1
         tK8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501867; x=1798106667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=mrJ/1HHfOfUsUS1PRoR48mZ5x+CLRVNGpNpjB04+mQTJhC2O0exdS8lw564Zg8SBNo
         Tg/V0uoPoYYoJWX+qT+GwhrN8gO4UAfnQobQSMP+5AD57u5Zhoyl7YtCxv4GnGfyfqIW
         qK6R/kj9ZQbQLSHGiMym2WmQsfGGqlaHR88i5dypwt/1uPN+1C1LhSJsHyBuXKwqQj73
         PLin6pcVtXh/e+7Ns7ZxuKSX4xvDXlZSxICqTXB9AO78Zkyp61y0TH5CPKXC6v6eXN0/
         QQi6ZxWQK/KdolTesd9V6Ilb4fYGCY+6eARQzd9FuUVW1eeTdDWgYa85IGcwvl8pDgLC
         +gYA==
X-Forwarded-Encrypted: i=1; AL+hErHycUJB6+9KnXU7q3c18H579xmDJIsNGq6sJGXLFzxZKP8Xwnupqo5ykvMPxXyWr2uBjWBwOSoJ0UUyLFdVK9Lm@lists.infradead.org
X-Gm-Message-State: AB4q+uEMvSpnjtKKYjWyRUG1W+yKDx19Xtu+7Wz0Tjpj6SsvP8oJ73PN
	PPxfK+P1EpUI2sWzaA/SbEr2KpN+BWsTv9qoTRVau9C41UVSFfgoRgEWvMqpdcXsEZVUO3QaGXf
	j1f+zRlKZIaMbepEBxbZ4++IwMoab3UTWwCJZXwNYWuolfrR2wwNJa5kFxNq/5Wv8xQIy3pZ6kU
	ig8Q==
X-Gm-Gg: AZFdTZdhbR3gCg+Atd/rRGvWlW4ecC6Ayxo5OuYgZZtL9uGnND4lO2jhEL3FVApOlIy
	T/62x7oaZE8iDzOyb1VCEMfcvhhHGELCmXGOX9zA/BmbLknxyQAsJh43AU+pwJizyJjoyzlue/i
	o08oU5blIqXntt4jkLgq0gMdh0xvEBpHQzByHlTAVDlHnsUmUGWsswWK1YA+DPBap4fch3Rm15C
	fSdg7IWkrl3tY9+4oA9Cu1+zy3tZMWYcGmO2LXXadmpSAu/JC+lxMRKg6Ebdw/tw3Yy9wfPujEg
	yfM6M8I81orhbc9OVgTGnnsSyLbWh7l5z++ydZyIUc/0BjBWW8pcAWzxrcmoc1Jx5w+4fgbRui9
	hnLoBkQ53XwqKsjm0gCXC7xr3WHSzWqsChtDin1OPBz00hfn1/TdSPQBzz3Uao2V6ddgoxN5seh
	PDymC9Czy0tMMjS093Pb0/lrNFb9jgxfR4JNbfoFdb54URtI9JWg==
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478425ad.33.1797501866309;
        Thu, 17 Dec 2026 02:04:26 -0800 (PST)
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478115ad.33.1797501865874;
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:27 +0800
Subject: [PATCH v27 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-4-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=/YrchwZ8Dchng844NyE6V09OjHbUNPqvmJLTxy8PKHA3sQLb6BTucj4CgNzu+6aewJvb93ywR
 GtKLWyad4RRCqBiu1ShzsU4QjkEFwEdh5I6Dk2Ou0zRnEI3Fkin0g6L
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23b3ab cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: XwSsrfdvhQXVzrirUKcSlYHCkqqkjHvB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXy+tE2Q9hKjrI
 4SD97IFtPlEV7TuFT6Xe412T+qsYUNiDs4snuif6012vXv/GrlN3p3mpAUimRiq8xzhxlkRCdhR
 XYwNnufx/gjxRRbyG2jypda7uikUkFE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXwAeqGrPOk2FN
 HlVehyQ77KMyIQgg8qo7XsPadudMBx6+ej2kUnrTR5H65gdAvPtpoLDiDF7b/3IJWeWayK5TSO3
 wO29xHFifpvaGMNTh9Wqx4YqmkquRvnbv4To6SjO/VV7BeHKOa09kJsw4Vojb9IC/ffS8UW2kYD
 md485f9n35tm+pA0onlhCxtE3nAsZO3WAGFAYXHPqMsDBK4ncViHvZEJPAXjfQ6WRJnYzBzSckx
 wk0p7jgbDECU1v5gKw2JwocEp6Dry8bb00a1P7XWw6vyBbpu9L9VL/OgKxmexNDnNOe0A0xKF2R
 WhsvI0+HGz6R9y1GlpgeZ7tw2WR8FB3IsBgMxz9fcnjr6I5VDTyZtxWag98u+Sop2d8IFeM+GHU
 665E6304iBiFASPKLxIH91GoOvOZ4uSary7FNtCAnOO2tEvwBDREE6TiEfOOiggM6GFj1MhZ4Zc
 M+NInXVH2oQXGbkx2iA==
X-Proofpoint-ORIG-GUID: XwSsrfdvhQXVzrirUKcSlYHCkqqkjHvB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020429_485316_57394E8E 
X-CRM114-Status: GOOD (  17.54  )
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

Introduce tmc_sysfs_ops as a wrapper, wrap sysfs read operations,
for reading trace data from the TMC buffer.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 51 ++++++++++--------------
 drivers/hwtracing/coresight/coresight-tmc.h      | 15 +++++++
 2 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index dcb2103bdecb..976cb7958bed 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -228,17 +228,10 @@ static int tmc_read_prepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_prepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_prepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_prepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read start\n");
@@ -250,17 +243,10 @@ static int tmc_read_unprepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_unprepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_unprepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_unprepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read end\n");
@@ -287,15 +273,7 @@ static int tmc_open(struct inode *inode, struct file *file)
 static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size_t len,
 				   char **bufpp)
 {
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
-	case TMC_CONFIG_TYPE_ETR:
-		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
-	}
-
-	return -EINVAL;
+	return drvdata->sysfs_ops->get_trace_data(drvdata, pos, len, bufpp);
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -764,6 +742,18 @@ static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 			"Valid crash tracedata found\n");
 }
 
+static const struct tmc_sysfs_ops etb_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etb,
+	.read_unprepare	= tmc_read_unprepare_etb,
+	.get_trace_data	= tmc_etb_get_sysfs_trace,
+};
+
+static const struct tmc_sysfs_ops etr_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etr,
+	.read_unprepare	= tmc_read_unprepare_etr,
+	.get_trace_data	= tmc_etr_get_sysfs_trace,
+};
+
 static int __tmc_probe(struct device *dev, struct resource *res)
 {
 	int ret = 0;
@@ -823,6 +813,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
 		desc.ops = &tmc_etb_cs_ops;
 		dev_list = "tmc_etb";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	case TMC_CONFIG_TYPE_ETR:
 		desc.groups = coresight_etr_groups;
@@ -835,6 +826,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		drvdata->sysfs_ops = &etr_sysfs_ops;
 		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
@@ -844,6 +836,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_FIFO;
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 917f88ccc00c..e94bd74e7c08 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -264,6 +264,7 @@ struct etr_buf_node {
  *		 Used by ETR/ETF.
  * @etr_buf_list: List that is used to manage allocated etr_buf.
  * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
+ * @sysfs_ops:	Read operations for the sysfs mode.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -296,6 +297,20 @@ struct tmc_drvdata {
 	struct tmc_resrv_buf	crash_mdata;
 	struct list_head        etr_buf_list;
 	struct etr_buf_node	*etr_buf_nodes;
+	const struct tmc_sysfs_ops	*sysfs_ops;
+};
+
+/**
+ * struct tmc_sysfs_ops - read operations for TMC and its helper devices
+ * @read_prepare:	prepare operation.
+ * @read_unprepare:	unprepare operation.
+ * @get_trace_data:	read operation.
+ */
+struct tmc_sysfs_ops {
+	int (*read_prepare)(struct tmc_drvdata *drvdata);
+	int (*read_unprepare)(struct tmc_drvdata *drvdata);
+	ssize_t (*get_trace_data)(struct tmc_drvdata *drvdata, loff_t pos,
+				  size_t len, char **bufpp);
 };
 
 struct etr_buf_operations {

-- 
2.34.1


