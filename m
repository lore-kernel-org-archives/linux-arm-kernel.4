Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E9606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4id1NhGl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJz6e3Xo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMCZfpNH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=; b=4id1NhGlEahieZ
	UbuCXbZRqifaTVbqm/DQC5mTts53CJj1W37fkXsvPdiThdVpaDx7XGQdSeY8y2kUicGGQBEYzaoNK
	qCpogYnJNZihN2gdfBuK2difMGHlxwS4K1Bapdo1zSQWmqxi6ibdV+5HiOtMfFmtzEbdGBCs9ewlj
	33v8nUhlnj9TKtVlI4t9JZv+CGXmyaOnlgX9w2R8jUb+zujr7Rj+X83KxTt35N/zoY82yQ8Vjrfpg
	eKwoJL2tuRed2k8XTxw+JN9hGM8xk+M+TshFEl6dl8i6MjVCjXWhYu9lgd5VBJTaLcoaOMZ0u8tsh
	ao4slpyZVnaomqWf0eKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Z9-000000079gG-1HwK;
	Mon, 14 Dec 2026 10:45:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Z5-000000079ej-0zbW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:45:56 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6sW1918461
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=; b=VJz6e3XosQ7qG1OP
	Fykjgq2vZrhknls95l9CT/VQlypfsTpX0j+PIAS/LtnDAk5+0EEsyZ+Rwb9mT2qZ
	a8zxMCnAa7ubyir52A8y8whZD5xgc3zibgdQ4IfE4AjZwgFU+8F7YaItRzQXSJu5
	l9XtyhHQSyVzGS6lJa43MXX9dDUgCDa285yB9KR6814qIYiOxp0tP8MUddYWScVj
	Y1grG0g1WljQ03C7AgyIBHY5rQM4SIHYZUwyWPflZtL7VDCjRSpMl1ytXurfIqz4
	1fag9GcpId0pXuu/WNFBAoTk/PUervW7FvtNtvihNNP3hAPFCy+THV4RuUJQOoMB
	fDsWAw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0kdg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:45:54 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1941882a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245154; x=1797849954; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=FMCZfpNHpD+nzUC0YGkh/jWJZLW/Ty1OQdHqlXu7IYtvYgwtW6VnAJgeZR3in2IGk+
         SWbvZYKziD2lbMv+l+OB2fXXrztNDADF1JZDgMmgMbYW0rWpw3089qTy2bFATuAOu1OE
         ZlUwWycVL35eCuJzLifB9vXhh1oWZrQoiMcTzxGkUhuvCmQ3DuYHgHqxDEMciAssL2Nd
         GPexsUrXiMFfDlBtwp8J9dItB61xN86h8nUTqEbsxHNq5BF8b3M/Ns9OFQHC3PHcxB6I
         3Xiek5rj57TFikqgrpPHflDRsDkAKD3O69cRiovF3Fe0kt536H3ueXu5T4vr6cAfA5Oc
         d1Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245154; x=1797849954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=L3eAD4VQcws6Whcvw2XR2YuegBv4BaukZxndzR1upMKAM7C0RFnBYijVcbzIV74+FY
         oWy7Csm6H9bKvWSeXMnKbsNWtKqbY+rDrhrAQTsKWc9DaJmmBFfTvuKd16Ee9QGEtFti
         rIfbwawwDu0/cAQhG5K1+kKEbkz8zySF/AgVL3T+VI2SEtSlTG0SPQB3VzfhH2qlNoS7
         JxZFa3SODjxWX5uCcLEljH084OTv1AqsUHNPYqnga5D/7M+hRe8D8uubUSN1TYfMWXH5
         SarwEbwabvyNW2k36Hfon8IenozmZ55BPBKvox+A/s1lnX5puWm48XjDMyx1I2/4yvLG
         1nDQ==
X-Forwarded-Encrypted: i=1; AL+hErHPVd+yZqf6mz/tZfBmcu11acTLHAe78gyhsKEF4Bda4csY0tI8bWidwryxzaKqZwkSk557lNOpjmS13hbWYrYC@lists.infradead.org
X-Gm-Message-State: APuU4Z/gY2a6ANqFT0JRH9iQWKmLJBnrq5bxmQRoxuI3RSWqKuuP2jdG
	ztFOcd8ryjjFkE7EySRQe5ehCsVgDIXCrl/rUIF6sVWrcwKnf0MJAelbEUk9yua9odJyYPafHJh
	d+PDwYV1BEm0CUlDJ0Swxsa811WeO3rVqrWY45RJZOScoUraEmB//SR/MuktqXLr/4/+kAIaKQF
	7Z6A==
X-Gm-Gg: AZFdTZdpZ+CHQECZVbfSr2VmYyhwhOX9FBWSA9fpPS9hPtmW1HvAvAEwJLWA2WzQgva
	2NBGKsNp954m4v4VZXWQo2t+FCldWri99K7vHVZAoqsSI0cyOhWstRor5zwagITaA/aAH3vO/L+
	mcu94fafD9lc1TeDp6e3X+z32VjibMVs9s6Ui7XCfxVx2kGrhWzvSouI6jx8epiV/4LrhGJuxvY
	wyW4QwoWQcHC/FVN+1gXCpKcvkJ8VfPZIjbiKZDzWxTUkARpGy+/5zjdRP/4WgtKSf3nOAWAyJ6
	aMynZqDrQDpK0kEgiTv0rD1GUYezA//C+d6qs99Zj7Oy38SEYb54rcC0DYKAZ7Gy61KjwcSLlRo
	QCPU2yPOvxoN0LuqC1wBlTklKZ87Q4tol/Bvo+SmZHjQ+5obEURI7LY4XADOivHToNh58u0kj8E
	wz5Y3kc1o4lQ5MvNpEAGaDHUc1cdfRtvgdRrWYHN7+UBtS9bPGlA==
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354385637.2.1797245153944;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354349637.2.1797245153474;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:27 +0800
Subject: [PATCH v25 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-1-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=3915;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=3Uwqt9nIi15hYmZdsAGB4OcxBt2OFIZh7OxWXtCF4X8=;
 b=yCPoWO3eAYTxaMrrfuMeGI6dyCKdJWIqQ5oZriXwsgB0cO4gRdIOKAZRV7r0FOPEO+AILNA6M
 w0WGZMIBkqRAE4z02RVcEeUFHV5zrk7tLJNl1bVCPasnVejD4SoNf9r
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: SJLr-Q2r5QfNJRP0ixbgaKUiNZxjog_L
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fc8e2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=lyq7_Muqgj1vGRpOYO0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: SJLr-Q2r5QfNJRP0ixbgaKUiNZxjog_L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX3Oy9C1TT21UY
 TbxCXacaNMyRoHOC0XQULI9tjlXhCCl5nBLFOA6QBe6p0jTYTluONVsz7RHXvuY8Moy222p4EIF
 zQ100ObGADZAliajvKHUTLKZifB7kv8v11uF8F0CL5iwkGHT1IFX27pFiugfqgVwHZq4Z9vwpfD
 6ybNCmdHPm/5mu3uoQNUfaeMEdbvnJDa2CaoD/jd6ChYZGdW2wAw5lAXbJWo7BgZ1vG0PW7uJe2
 oi0DyaSQAX/ungcbOs1SDTleFJMdBNR8C8xPPqCqtdXq0eCSfWKElPMbS9AYXVobPGi7fTJWNDD
 P2ZKrlEnIQ9Put4saLnYmG49ToXjBLiQQtbbRfNVN+ws5/IuIXcDICUgxOfgn7LzN2J05M+u4N3
 SjCl7AlNZ76rt0yi23qXZYWJ7RjmYLG4n5pgQPFqgF5gBPi9l8koNQXpNz7b2WyZG4EYQRFs40S
 M83J7ZMZ09Mp0anb/Bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX8NKLQis+0Rxj
 av5x9Ad9oF6DHKxyEporwryTQojF3pOJVNiyQdbqx//dBdtd+NnZm5bhWIq4dBr2nUlXr9PMfMX
 MkCKsosgOfd/9C6oskHSyIRPl8VsJMU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024555_335751_D2EFE396 
X-CRM114-Status: GOOD (  22.83  )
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

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1


