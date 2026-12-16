Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A465606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xZBsD8Y;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ak7XQwTh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bBHOLzAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=3xZBsD8YbAg1py
	vSZFR3Qeu6suMunW0p627YAM9OkVlAnI0OIyW5TRp5H26BLCXR2f4juO65ugM8UwrA5gTRLsd+mmP
	FNKePQltisZNnraoXEIomrQD14IEWR1gTpLI6bqCZ1w5UZkHhOKJRHzgYUkgK0HtuoDee8s+2Zsl9
	LO2gHpOcna6fdsWGCorFDjLELUZDRp91Q5CxwXtR6WFlyuaPKROevlUkwtBIotRrLT+BQylBaMkV7
	Bgd7zfcHFWybqwiAF0JF5ksEc2Svbk0UJ4bTEt3qvWRIPvnCDEiO6dHpOPFF1UPzvJOc2NHRVg383
	fyWAR30KD5qyIiy29DYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQe-0000000CSFl-2hIW;
	Wed, 16 Dec 2026 05:19:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQa-0000000CSD6-1VoV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:19:49 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKBj2549616
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=Ak7XQwTh1D1YhUDM
	P7lvSdrDHqADsU7hwphNoIx4I++9JzPUvFqPRPTESEUme/8sB9fae+JMk0ZQghEt
	Jg5qj190qQ2B4lsLza3/3CxhMdPdtV68JspAXD+7u+DT9CI9w7DO1fB5hXtJJq16
	GRdiHXzTuGE0HacLRm74wc5Zuo17Ebt015/KCwf/8x04CjVgM3otNnjc1rQPnYvn
	rS+sEQQo/8RSfNld0L7MzKIZHvNzCE79JF7PcENJDLymazIfZ17UiLe7sL/3VdN2
	9BlSgbLM249XqInmtqfPSLcUyvEe/XkiTIv21Cokbxpx2cALolVRH8V+QyQqSU0L
	iwM8bg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0ucv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1522514a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398387; x=1798003187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=bBHOLzAonzx3Tb81jHDRgsc0aIiF7n2vMzw0eGKtXawUzGkK8BLsaXIZZfuZYY7OOc
         gXQGzex0NeL2YAFiXRjNCQrUjj5FKfN4mk0A8XNwfnd0+uKmBZedwYYgvUozJJr5blYu
         w1xJymqyRxJ7ED6raOoyrOIQilcKfAPEChifdzwr5+O7tNY8G4exFfDNe/xxMim97aOW
         UQoqUTsxZxVUvsdY/hak6y8qLgEflRMNoI2FXADx8H+yk5U4u4C+xeZIhbSHKoHPETCd
         KVkniNN0ehFOVeolvsTgYc3C3vJN3zpLQOkEXu99noIyuq3s8ERXJZUtHOWqA+fChNhe
         3Vvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398387; x=1798003187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=Vus9zZ6RR5Q2wh02Mw7p0Ks/+b/cIefuGgyLi9yoiVqP3wfAmq3QH/Xs5y+L19rfSu
         2L2NCq5ydwt0NETKjM8TdbBE/fCYmLy6Q7yyRsg0aWKEd+fiuBcpl7ANRpkZC1yNcxYz
         ljtdN6bc6/c9b9C2rhwIU6lVrY1wTOwdY8YGHYzg+7DZHQqc143KPlPamm9kSECzHmcj
         xunN2gZV4WB3TnUqycr2kk6izbKDtc0qTibwBGrP2GPWptO1cKKUt9v+N8YE1k9PUHoD
         YlweMw2Y7gvFNgfy1YV2bEA9erwSw4QgVRpqZY08TI9TyKWQkmcdpnPQ8tnyD21pjl7M
         R3Bw==
X-Forwarded-Encrypted: i=1; AL+hErE5k0iQ4rnMCecTKgLbVG+wr8I73zUAmAlWs3Zo1JxRkXUSOFu7UNRR07U8cAGeY6nY1YadE19KyzKTIU8TWv94@lists.infradead.org
X-Gm-Message-State: AB4q+uHdE6hoWBgKYED6JcUJCUolQ+CcYhPY6FQn+Fj6o0/GDLMs02iC
	ZRJgYnbppoHT9FmBcPNLC0F815nSRIhXOzjMk4ww4PE5DX1mq22XZ0pfXAZ+kgmZiJnVQx86210
	I2PX7473mhoV6xoCVO8spE9aPAJmnIl+7AdqANtI4TpnO6GmT6uXNDqDF06jlM0GjHS0ZIKMIgN
	GW0A==
X-Gm-Gg: AZFdTZdW0YAnATQ17bGjAXTUHdThhHDcUFdE6qg5BpGbZOtmR3/w4XPPLXwgBLee0Gh
	fS40htfyfA069oclFSNjv3lixcqneLtS1OfHjvX/5Ad+6a2a4ZkxIKZcslFFPcqnNS3GTLTsHlP
	jYSX5eCpJLvff9ZuPZPuh4dI0KUJ1JMjXrr75ClJh2lXzYHr1Zj+m/ip4adMN92ctRRDKuGUH3H
	ogsTVjHjC90cZOsAG126gWbkmEO526O4cazwKI0laXpGlxS7/KO8EZs/HMHSE8i2QtGA2Fv+WG+
	6LtwG+Iul6BUB7nEkOPk6PczU6HU+Rphcs1nuvgo0yZMUIJZJmr1urgLPxuwVHfDmuQ521E0IPr
	KfTGuuuP55MPuZO6eJ1inYpbQ0VdZLkxAOwmxnaROnqTPMk3pVvqQRV9dfsva7FWraCPGjRoCkL
	g3qoKjauyqEoMPt/Iu2UufQQfxbofa5TiMEpCPCzpKfvDsczYj+w==
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794195a91.3.1797398387152;
        Tue, 15 Dec 2026 21:19:47 -0800 (PST)
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794165a91.3.1797398386589;
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:54 +0800
Subject: [PATCH v26 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-4-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=WzE+DIOiRRsmpYOEGo3TfcIM1/Hcv7SQdvKbFjYsvtvAhfTgPf/d5YbGzYS35a5o7AkVlnl6K
 ch36rB/ypS2C322P8EOBlzmshiHCQ5QlKGRn8c3Ju3k2U9rdCyeY/8/
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: oE4su5OmjaHHE5EutCiZvHPJC9Psk8EZ
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f73 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: oE4su5OmjaHHE5EutCiZvHPJC9Psk8EZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX6uvj56onXHfK
 b8x6ptJDTAasSLxuFvYy/bM8yVjewvHxJdL/IDorQoyxIT9F1H3uaF3E9IF7wZa0x1Kku9HU899
 VbS9aAdWwieS/xm3ChGXubd9qClaXFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX0z4im2MUUFip
 B07rxUEKER4NuyvoGQWPzAWbcLLMexY4woqffsSzTl66HzLtE+1Qe4Lvradg5ObJX4HJJXyZvLe
 8mnMrGknUBp4cs5gxjssvNlm9GDHpIilkm2FX6V+FCiICsSf1vbtTDwXO4zdZq16BdhEjPCn0oU
 YAbg5lPXNwO5LhcPB5m7AxolLrjPk2v9nmNoVqh5eQDQvuTfEpXN+Bj40GurWH3zmSLkgWFNwzv
 PnavrFqUb2zLP+Ze4uMDwsbTCSGcrmLW0MBl5IIBqD+/qG4SIOzXNKfrh0cB9fnjxxsMxJhyit8
 XxT8iQaNfpC7x9eUh00hwAZTb84jpLRknVisI0jN15AmPpuac4rD1m05fvMFuwdBCvPdw4Ec23f
 IJNkGBmMJKK1WSuMnyE1JQPIpHb5CZLe3GkwddQNmkUKiMaNbxo3lCxApZu1DjZvyNKCmC4MJH4
 21oce7r8wsf1V7inkhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_211948_414331_2C885DB9 
X-CRM114-Status: GOOD (  17.28  )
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


