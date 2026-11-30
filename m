Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87766606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDgw1Bw2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLzqJ/Ew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DelVJttH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=; b=BDgw1Bw2D6vMpL
	oy1oGA8Asdy5WZsKqAd2/cbSdlG0+yUCv5HwHKqWq1pbtQoar2B2u6k9SZrjO6NWiqfQj1ZEhVb7t
	uUpi1/rXEu1MaqJlJbPhBLSTcagF44rIBlcvlhp5LQDHq0Z+6oPl/O46sgvTTIr863LVGwg9eYXce
	eh/J1BaHcHuVJl0If4rYYdV3GAW3fyx+rQxfO8mqfHlRQVNmuUdvrJkm9mginVZI6z1t2RHKENPqo
	CaLmXgUSDcmK5jqKrDO9wK2i9xs55b1+xSn43DbDUmsKLX3xTx/o0bECE1OI43Cae4diAdaKTIBJ4
	HWpJRB00x4NjHzmLyDPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZu-00000003Wx7-0O3K;
	Mon, 30 Nov 2026 07:13:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZ0-00000003WlL-3SZf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:12:40 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhHk787195
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=; b=KLzqJ/EwGU1818YS
	oQravTHIvj8j/WvlMD8ZkEipSnM+etzkpW/sS4uyV/4em8ExaEJ70OFdroLiGO70
	lhP1SywKMdzN44+RsQ1qJzpvbwvpHtm+eVDZpPl5I0mD3XmYm1rBSlL5+QHe8Dyk
	2SBjCOx5dHtjkAnIoYRigJBKcExMmJmM8m10wwnoeXl9Ai0TbS1e+XRI27IbJfRq
	o0gi/sGt6tDkU+15isGn2UGWZ37pUuaJCbEJbXRugrpADTVTz0WCVkYC/81k0sFL
	rH32Z9klZ8bz+6qb3uRFPmK7COiZzlwQdt2v+AOtQWf25ywn9EO32y6B3sBzhoNJ
	5Xalyw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cxqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a073778890so7544783b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022757; x=1796627557; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=DelVJttH7EIEUJxfX3AAjn+ZburtCvyUlidVId2JUvTem+NTbwcbQ5rw2EHm3NcGfv
         eM5EwhXnWQ0iBqUlarAS5SMiboeEQrmlUjsSRBdnep0JpbfOUtDIG+pjbWvOvDyWmzLS
         hq6hI769Y8raCstPEubyAJT96iYsUfkVtoMj37AaZ+ZLZceWym6NNbtkzhsRZue1ZvbS
         T5Kx/FNI7Ss+vJI769fSHkBJTfuwtOO0m+5ZAP0ScX6d0pd2ma/m0n5vrye6z5ZNUSRm
         idepjsK9s8QlvXeu+j2QIPUhvc2InxGo6O/8dfrMPx7AjaBpyrS2cSCedYL5ToYU22xc
         kROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022757; x=1796627557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=k7UjsmzfjOZi/rmUT1JbwKuAiA74vReFQEq69KvxcfTOFBIGSLAKTzIG3J96CJXmVC
         owCVyj+EPDeMvguybBRvSSe29E9F4XgM0sfO/gyAM5+gd0s2XT8hJceRXUa8NzZRXI6j
         /3XdKXqXUr7jCyD63IkdoTMGuuGbQzbJ85a4jeJ/qGyAMOReJuJxedfY3mmyBh4T2Kp5
         gRqdnrDGUB0oLuQm7k4hu14M+ZPh3bbkR7FYkhWnpdLcBO5DQ2wA54ZHAf1nQRLGBzX0
         yZdTZ1EMjBhRIJlggMGyKiIhtyJOOh/xKTo0jyNJ4S9iOxvlFVkInYjjPWfVELfCAihW
         Dc4w==
X-Forwarded-Encrypted: i=1; AL+hErG1Ttfwo++fwYLRJq5/cefQMwKfPLta7DMp+TI0OTJhtqIiPA6LtrYQbZiHIvbnK3ttmbglzfZj3uHCYnpTg0FF@lists.infradead.org
X-Gm-Message-State: APuU4Z+P9di2oFhSdUh6Hu/QdYPMi9U46zrncflwvIqJmZUiuVob6kZv
	0z7LR7G5yWFU6ZWeJPwfSkXQ2AxIgodUF3TLDRow3NIVwdBw9519OozNTnV6no3MJMJKbx380ik
	6UA/hwmoU6Fpfw9LwsYUrmY0qmtHOQu9N8J8Pjb5ZzGVZs/coVizOBXrd1ezoLBlKJgf2Xj8cgC
	narA==
X-Gm-Gg: AZFdTZeHXJAB66FZEppdZwlke9bGW9FRR9vjlIuqurRshAcnLBBb6rKm388Bci6+pIV
	FS16briddVYZYmFO3FvF9dsbqxyFQW4QzfKbf/kfHHJeKPC+ebCgV+2yGcA0qt0fB+/gjUungT4
	/5mTqd5E+DkiiBX0wQiUpgtDm6sYHhQoqyq3znJMg4IPkqbqJnuYUBvzglqglfFbufeppOSyR1z
	bSYuO7DI2NoHTSCrwp3gotJKlzKmO639T2ZKXM9cQXfHfP5ZIzUaoLmMmvNqY9lZ8TWpWVbZ9aC
	a++z4BNodSH4cKDfOUrE7ILwDysNBgKZ2zlL+orL+4Ri2JUM2VVnwztmVVV/Wc2Hjs0uexlaUNl
	yn6ADV/Jnd41dASvNtSuwyKMnjAmWBV2JbjOTD4ggYc7M/YMZ6LjXKBQ1/5PqcURUO2dOE41jY3
	zXBuN2IR1HLHiyopORgsj6gBXICFsmLBvIulE=
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429161b3a.10.1796022757221;
        Sun, 29 Nov 2026 23:12:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429130b3a.10.1796022756739;
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:32 +0800
Subject: [PATCH v2 4/8] coresight: tmc: move trigger_cntr into its own
 attribute group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-4-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=2246;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MIBfbsKccMiueF3KZvIt5FSi7AzfOgHA8XFBa5M3i90=;
 b=g0tQU9TnZIr3q3+3shpzinhAgTy8cw52gpIPPo5Kd9bxpJ3ABDAn+WADu6pCjBydbNyNhtvhs
 CNHRkHqITURB/B3I7kad/5UHBRqjH5a9uDRYC5jBXOpX+krlt7NrRtr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: bXC6YzrqFcuvQX4TujelfckZP5wMq7fc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX2FlK5LpZAHRb
 OciLR5bHfauUoS2uj8zSq6oJjyTzjn2udbDnhH/ih4ytvBb6VwIlFf7Ts+7ZTopbLNn5NxGh6Md
 X0EgQGYAfvd4ehQXaGvGCoAVVygRDIM=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d21e6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=DZ_xrzPcl-DwYl4aPPUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX4AUwPDZVk8ut
 uuTgi0B0RDxFQR0zdhpMTswBtjRo0ZEqTe8S79swuh1Ylv2T0fEoSpRH2djqMFeFD62mZGG1vWi
 qaPA4/vCzkhQi40TaWx97eg4TNa4uJZmp6r94YM/tdIeCVA6FAYzLpltEoEKCe3pVLwzjSKrbdC
 qh3b4h/T0RbGEW6CB3qZpTn9qa8qdDBsIKmnZLc8Xuke9M6Rwpfmc9cQ8ZKY4AwY0Uy0jpEk/uI
 SehtpuxldpSTpNn27ITQ7SDusRA39nRO1b7EIXGYPq9pPA+ZLRNnLOAyxhgRZ4EyHZWTEstPQ1G
 iNui/e32iXCQjoBsmns/H+rF5XEFeVUHZj8IupEcqSumnQUWFhiN4rzNPVGRNvTkeOFaKpntC5s
 xJf1aSe2RnB593lJ1XrBGKND98FEzsbiYZBjWcvVbb1ejN93cdN4ZJLQxbuHJElWEKew6ZRWheP
 P55ACWR8yOviMFmfLIg==
X-Proofpoint-GUID: bXC6YzrqFcuvQX4TujelfckZP5wMq7fc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231238_894573_6DB2637D 
X-CRM114-Status: GOOD (  18.26  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The trigger_cntr attribute sets the value programmed into the TMC_TRG
register when the TMC is enabled, while buffer_size and stop_on_flush
are consumed when the trace buffer and the formatter configuration
are set up.

Move trigger_cntr into a separate unnamed attribute group and add it
to both the ETB/ETF and the ETR group lists, so that a TMC driver which
does not program TMC_TRG can expose the remaining attributes without it.

The sysfs layout of existing TMC devices is unchanged.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index ad2c99eae5ae..2361bb3d652f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -559,7 +559,6 @@ static DEVICE_ATTR_RW(stop_on_flush);
 
 
 static struct attribute *coresight_tmc_attrs[] = {
-	&dev_attr_trigger_cntr.attr,
 	&dev_attr_buffer_size.attr,
 	&dev_attr_stop_on_flush.attr,
 	NULL,
@@ -569,6 +568,16 @@ static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+/* trigger_cntr is programmed directly into the TMC_TRG register */
+static struct attribute *coresight_tmc_trg_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	NULL,
+};
+
+static const struct attribute_group coresight_tmc_trg_group = {
+	.attrs = coresight_tmc_trg_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -576,6 +585,7 @@ static const struct attribute_group coresight_tmc_mgmt_group = {
 
 static const struct attribute_group *coresight_etf_groups[] = {
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };
@@ -583,6 +593,7 @@ static const struct attribute_group *coresight_etf_groups[] = {
 static const struct attribute_group *coresight_etr_groups[] = {
 	&coresight_etr_group,
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };

-- 
2.34.1


