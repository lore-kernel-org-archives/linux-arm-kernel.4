Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B775E60A382A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g1STrgWJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbivKP9F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKWHOcwK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=g1STrgWJdCHEku
	mTUuAUslDLc8iTv1HaVnECExh0bXTFUWHl4zrCnLIXpQ/r0w1IAT84kLpgHvs34tQTTYbP0QWej3T
	mJXgChHBakrFv7KDjs+MRsl7qDIkU65odXsNXkQk3byL05rwKP/SqrSp1B9LNQXGvqW07USAnSv+n
	o1uK55EZb5+6rSNGyQCxd/BNP/MWVLIKEgr67Lkx5v6RvqlKlQH1S9rmSQYXYt3OKER8E0WoHycdx
	f7vf6dPxfTNC0g3Jj5xuxOWMSyUrZmnnMvnz8ZHy4KolJ4VC1Vy2tL7blhWb5RL1wWTdCWIzV62TP
	Kkj+UyN8xd3BHDn18Cqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZP-000000079r0-3jWq;
	Mon, 14 Dec 2026 10:46:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZL-000000079oT-2Oks
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:46:12 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhEUm1001237
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=JbivKP9F8BPGryf2
	LSUZJPAjWie6NDxE4YvldCu1iaskSuIXqlEcorhb40jLSjH1wNe+omntGZXgguwD
	36DUFDKupFSs1EnPaQSX/tvEMxg5d9KG8tWjvyh8oSiil621Ns82IznoLAIP4RJy
	Grlx39q22Z5YPXW+6UtorRQiCQQTMlul6/7upJuk76JTuP+khCqOEASnnDl3Ln4W
	sdYlnRfbeeejLEB9k9yqygK5fe8cMQzL8ZXBMF+kWFCjZ1B1ztiDRwAf3PQVaaNH
	vucYYyAv090/ZVH/8usHJ1oeQRH3C0Z9qE5IoazfSjYZyL6hUKGgZ2a4vJIAiS+8
	ROp/3Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35mcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:11 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1758929a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245170; x=1797849970; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=hKWHOcwKhLaG4LKo7X5XhN4hVNthfLkSWyl2T4sQDE2ezLh+ZuJlGZRDmmwHtsNbqw
         TccjF+ue8PirukCHgkGFpjBBXr/TKBqwHQopZbi4y8VFbM/Ui9/qXxifK6416krc5yKC
         73O3Gz5tZ0+L8fOMKpvlCtEYEty520UMb1/hihx11tSLEXa3P87hiD9DUwMI+dHMoQni
         6Zt8iVnWJ3tXqHJswUvSWyMFKOoItWw10louvfaafGmCWIegMwnJhWdvU19n6s7cPVNV
         OEeHX57i0VqPs87k8N0Ermw8eEjIwj3zTwtxvZgxnUgqwDTxikKLlT+WWr2MjgD4x8G5
         HPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245170; x=1797849970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=0mqLT+FDX7Xw2K7PZ6YeP7gwI3U1UQ3ZIji4sW0/V2WYc7bjGF7NBhtzJE/b/55Mwc
         iNMUZtJybj2x66u0geKTZRqS2e66CjXY3eOJiqB/yE41mN0dZM6xc3zed78fS7p9M0X8
         Dnu2qQvMDAjHCgyxKP8mwDEkwfpq52qXc0j2x8QuHN7e1RLyjRS/f+0M9Pk74nuZAWSs
         xxzLk1GSwChQHBUgLGRXU62S5k+CSXqU5aTydHD11yPFFhhDg6VkNRkcs/sMqzwblur3
         86rExyogIewmsPSPC611tHqjN3Mor6vp1GuOP1VOs3AfO8GhKC3Fh4ejSLs6IbWOiHYB
         Qvpg==
X-Forwarded-Encrypted: i=1; AL+hErGXwUb69XPmbDxnVFdRnZZNFePTMbzRolpw0ta944VJgGL4L30QVlE6IBz3eqLDuXpQbdsuxklrlAzcsx2/9kIW@lists.infradead.org
X-Gm-Message-State: APuU4Z93egIrnwW7shNYiPiuqqmA2MpbmtkfYkHFMakDHnHjR/v8Tykm
	14xwTfLU9UjcPmGHbb2T8K6kjycuCCZ7AmVVy3d9oxR8wsi3iHqJmPAvYmZHNoJD0Jl55lG7t45
	dvdf1RkqvxxwcnPvgOufRLZywiKrvqHMmlcCeCN45i9IgbGbuwipE6JMP2y61zprUieDpixSBHx
	O5Ew==
X-Gm-Gg: AZFdTZcMV/VTFA7VCWL/G1yb8YtWFjIOoZ5CHU/nAzsC2RlxHXneHUznMMuBQNmm5df
	OU3IUyGh4+n4OvUuHXu7iorF7IXt+83QgXovWQx9JlOauYulXpFdULBaGkD8GBTZstN+MUmDZPC
	FKhaHqmTOQezyWD2ZUaoiNJWFnkauprvrLaXu6jySiW5k4pjyOMYc40lJf0PndDPGzV7Vu1Bh+c
	9L3xj2KORHly8rgO9IjLMZ3oyhHM/twrV3+6EiHv5z82aTEBv/45V+a3oChhOY/eAq7UgpMNWkG
	WMit7xIwRqkvj9y7FVpknhVFBpnH5cxgj48G5BZ7arl2Y0lFSPGJ0svQQXLIpXaURJslq1JQpzY
	7bs4wIPeAbXukh14DNhRGSqXSoZpfowJpYZANummnjddyAupXU6xrhmswchlDA7O58QGJbO+li5
	ML6X8NieNtdwxplmwBZDjnFRqxyC9mwFW79+leU8tCsFtWF0l/sA==
X-Received: by 2002:a05:6a21:7016:b0:423:52d:9e9e with SMTP id adf61e73a8af0-423052dafa8mr5204229637.9.1797245170540;
        Mon, 14 Dec 2026 02:46:10 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:423:52d:9e9e with SMTP id adf61e73a8af0-423052dafa8mr5204207637.9.1797245170081;
        Mon, 14 Dec 2026 02:46:10 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:09 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:30 +0800
Subject: [PATCH v25 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-4-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=ZO2pyoa857Wiud+Xyeyg6yB1IunN1Ey2NhT0Uu2vaKo3Ad2RN7tQ26VuYzOcHmO7ckp67mvT2
 kitpekcw0oaDIYB9Pvnv9xpRCHya5s9y/kBX5yG68nok/7wX0ubdiXi
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: 13FclxOf_rOXJV7te3DHZ8VHtKjBpFs2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX2nuFSsjN+Zal
 cGz4lI8nTUAlew165VMXwwkXUMtiyzJ9RTxklYwkVNE2rv1uhG1+Y+0Y0PBr6NfMnsMaHDdOBHC
 oHZy5aaiXo/CZqI78ESimWOFpcYYSFwkcT9WHhEsWVkg9F0+exZb+0XsCWWwH89ASSHEHZReOC4
 4wvxWBhxps0JOekD7ETaJ6aJNIgYCIHY7R6kb4k21/P+r07AkvkZwoJuMZHhlDzJUI2LJTujviq
 WitWBdZF+nBtMrKJ9bxF9B5ojqq8tvSiz8JOKTu7vWOJeGhzeDEjilTK0PQaUc3X+v1DKacKnZv
 dmeKahCoKu5xGsP564jr8Yo/mdssKeOnDhIE0GvvPngcd8H+uwjoFl2u/Q6EsHOA1cWA7GnaP/9
 5BAMEPyFJ0ZrcmRa5f5jgDpj24JTYMtcuAcSQcw/SWbwDEEeZvgggavmYtUUO9xdLWVLaZPgboi
 hn+j9HCu4u1YhrFOziA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fc8f3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXzCk72sH7fQjF
 /HBHgLw7e2F82MVu5sBJr4v4+0BYmBHvBviuOIYnmAEIkjK3eu6lHWhy9xF5j64+/fyMGrht0Vs
 tmLMl+XRdu5c5715P0itg4J4hEETDeE=
X-Proofpoint-ORIG-GUID: 13FclxOf_rOXJV7te3DHZ8VHtKjBpFs2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024611_640175_E5D1F9E8 
X-CRM114-Status: GOOD (  17.44  )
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


