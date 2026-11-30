Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F55606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rESmW0u+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iiv9Z+68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOp2ldpq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=; b=rESmW0u+ZsGWry
	zT9MoG8xwjUJDGP2vQhAy4yc+Phwf0NebDMN2A6/PBZWqNrkxe3rZAYb6N4j8LcJsTCylu7CKWZAr
	XCWMIXaeSnuXldL1rVkBuQ+A07UdP8NcNV4hPY9SvGIQfSa84rZJGSehD38/8zbM5awucu6itAahJ
	6BEly9+/yexQhP5VulTIkFU/f+ve3NX5ytXFEzQvpD7Cp4tVGGQxr8JN9XLl02hi6/qKowc6q9GG5
	KRZRxFvTTZWdAXHo4WoFZ34zB5tvfIZ3NLzB9M5hPJ4GiCdPVNtzZugRCmTLxUqmTuRYh/uDd/YF+
	x/aJxMmXe35mOpQ8l5ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZt-00000003Wwu-46Qf;
	Mon, 30 Nov 2026 07:13:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvYv-00000003Wjf-1RYf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:12:34 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GiMu787225
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=; b=Iiv9Z+68gdGw+nJQ
	OXdX1XEcUp3fu+e3SFK0oq3vofqHDM/PP9mIQ41ga8eXtf6sDXxQCOlQsca8xYSd
	FqZ0a9OaCsvx8D0vHEbzet+wLMbNTw0KXKesWm80UdMKHVJIHhh+tmkIwcN71WUQ
	t5RO71A6glyj/1Zz2V/30AKT2xfpzO9VcY3kSsZTaKvbC861MjBjnyqky4VZAw9N
	uMKs1heoDE5/JpZvxc46deXrIJGoirnRqqvZQlUYH4/RNgexmIeEMYm60BT4ttSk
	FigrQOsu73U5F4uW62geVQnXkf3rOlWMek4y43EeX2rD6R6enT780fmqokfbdWmR
	eVe9sQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cxpj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso1476603b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022752; x=1796627552; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=GOp2ldpqRGd4lahDdahCxI3929W/hUoTxvwrzyOGGS4X6JdgJIe25EdStjVl9LMqL9
         9lTGZcOVT4kE4kPgMmKo3rlGHdSkQE+C6xDCI7gvn1fmhOY4AFCbyTEPxFR1ezgL81ML
         XIJ2ZuLnHp++9exAmoHAG7p03Mr50UJavs0l9b+YR2eWCNAKpspRbAlICAdWTVM161HA
         zjoYEMhLPGxupFdagDXYa33WCp18KaCcKZ1MeYKEWRzXhBV3HcM6cGFgBCYO+HS5OKpv
         dHFFw6TV0UebuIFCTl1Ndrd/BQzNpdEA3TKMCd7eO49a5GwpcrU07uanOrNb7RBcSCjq
         pntQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022752; x=1796627552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLX5MZp8x1rpfaZfQUd21QKZP969PXKxCHaOHeOkAX4=;
        b=LdTtpjc/hYcJBQkvm5GpPu2zN4DEuj4jGDnYZlgkaj77OP7b93WUwLzL+8Rkk8gYEV
         DeFZQpQeVZap+Jmf5H48DH++WDEjPRAPn3ejjhb2i3V4M9p7vd8A8E2ENbo7WNH48gvx
         +qwiGB1s6LxZCvnPYHXNvQPpxOVCOicohfswQyDGWoD9BnGs7jBgnGZbOKQcxd4Z3ESA
         J8Cr3Rj6cOxPGaZgqgWmXOP2N3gS207q3LJ02B25+7sKjo46CvKfISl36XhfSXgAyPh4
         fzLuBwc3+gkhW8TkuLKVHKGVXuMfdg9JdRR42/cMgKUz4WkwL/K7SsYXI2J87gOz63nv
         gwYA==
X-Forwarded-Encrypted: i=1; AL+hErEekEUm3kTJDOIm2ldkSCoNaovaUw2DXulRuE2wYg4a4bamZxczyflQvxLEz7Gf3XwukEZd0Nm+EXoFE7CDNvvL@lists.infradead.org
X-Gm-Message-State: APuU4Z/7gTocaa4rS7xlN9u6vde5mMffmFiklEPYMudOxsRKIRW+s04O
	SurwTGxe7kkTJf+GGilqE8xb9LFgno1H9dvh0ucnbQBBt5yXm1yvftHMVtNFGR3++fuMWJ5+nvS
	bMeet8nteAUvQ5Y+dNMDX6XpLg6igvezgo8rpgSgSPijJQP/93ef5h456j/JoZ9RHC/1HZLOmhY
	/2SA==
X-Gm-Gg: AZFdTZc102METG39LsCgSKlTj/QqMqDGNbm7mLGgv+uDnWg6xzPylv1/MQisix07TzD
	aJ/7UUeh96WV73r4zydFedKmh7B8f0qcba7MW00T1Q4tesT1w86enNd/+Db7vqX2u86/HCZmvoF
	EToEbDU6ZVSSud7JQ0Vd9vSmSuQjA0dHcEbOfTvW8MSwGbZgcSkJVdgWQohsN+R/vjDfEi93E5D
	BGgAbS1YUvXMRMQyfZlzrlkrFJ/fCkIy7YO7PUW0JzoS5heRH3VAKG4Afy+9xrB6ICoCiH6+lu7
	CmtxMkA6ikDk+u4RR+hHngBIQFQUSaQThgLAT/Mohx5Z+VSn4PxWKP42PxqAoaFl6KSbT+bgDwm
	BgZR0K0bcST/heY3vCsrMMUz1rjM4GXmVjXFXzLNglGEpBVR3mxvDgON0Z/pomUS9/EWe2+olwz
	DTQ/gPnAqSnDmvKQ6cNbP1auG9U04oZjhQy7U=
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238319b3a.34.1796022751548;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8c87cb46a15mr30238300b3a.34.1796022751032;
        Sun, 29 Nov 2026 23:12:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:30 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:31 +0800
Subject: [PATCH v2 3/8] coresight: tmc: factor out common ETR probe
 initialisation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-3-dff9ae87327b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=5940;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=OaUeDFlDMnOQ400hBbHqihjFwmjEI3LkX1J0k3ptzKM=;
 b=9ElrM5s5plC+VtqDzHtw0CnVwxkw9+qfzUVwjF+MLsVGJratSfYPJOAXqQbwgF27GFIqX1RXN
 ZJlvv6zqkcnBmNPRxDtokC2hUW3eeyyxw3dR78NX4/u/p/tKqjvQzLi
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: 570ZAtAwfiiQ1q1oSt-FsnWrV6eDaZRR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+sIKffr7QTze
 VwNnB5DEvQpPevipgJM4K7l0ZSJZQjHEKRTACpP3JyD+1m+N7hYTYvxF66B9l3vT6lBeWl6qu3L
 WbCKR9jAFKYxYjCXRIztM9i9vgQ1YIs=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d21e0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mLp6BA_F2S4cr3UhA4AA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX0CvZLSqFkMW2
 zrFvLNHLz4r1crA8C0Xx7K0tlcPP1sDGIs4oaOHzSr9gGPLxWCgJfxcQP4kxd5B7oxxjMTbsFzz
 0yVc4gR1GSlWKA9ineAqaj2Btd5AlmsOLeuoqqD+RKAxEQgjQ4eDwlU4g2Bsj24ytNymF4EZJwS
 wKGEEBLr4D21OksmSNlP1zUtvKCf/fefXzjD5pC0VdD3/rtjn3q5EnUvpiRmtjVoq/ZTRSt6tk5
 8UQCkXwh/Ifkqi6mEikXSs3Yu0zhMYiqsfIUVWyZJ39npKptaGYLPIKOzuTSiOofngrncxKCNTU
 wBcCSmzU2//UnMgnb+KmecXMoxrCTnEfQ3yAxkG4AUF28BwGKszl3m/OKVD14w0/u9Hv2Wcp25m
 uYmKNkvamY2QCgKujigEPqxRTLwLZ9G7vLHqrA6WnCUeXysISahm4hgLcBShj2tYa6fDFR8+OFh
 MXSZkGLkHIiiPltRJGQ==
X-Proofpoint-GUID: 570ZAtAwfiiQ1q1oSt-FsnWrV6eDaZRR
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
X-CRM114-CacheID: sfid-20261129_231233_413983_885218C8 
X-CRM114-Status: GOOD (  25.58  )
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

The TMC ETR probe mixes configuration that needs access to the TMC
registers, the AUTHSTATUS check and the PID based unadvertised
capabilities, with configuration derived only from DEVID and the
firmware properties: the buffer and AXI burst sizes, scatter-gather
support, the DMA mask and the perf buffer IDR.

Move the latter into tmc_etr_probe_common() and leave
tmc_etr_setup_caps() with the register based checks only. The buffer
and burst sizes are now set together with the rest of the ETR
configuration, after the reserved region lookup, which does not depend
on them.

This allows an ETR whose registers are not accessible by the kernel to
share the common ETR initialisation.

No functional change intended.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 101 ++++++++++++++---------
 1 file changed, 60 insertions(+), 41 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..ad2c99eae5ae 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -601,7 +601,7 @@ static bool tmc_etr_can_use_sg(struct device *dev)
 		return fwnode_property_present(dev->fwnode, "arm,scatter-gather");
 	} else if (is_acpi_device_node(dev->fwnode)) {
 		/*
-		 * TMC_DEVID_NOSCAT test in tmc_etr_setup_caps(), has already ensured
+		 * TMC_DEVID_NOSCAT test in tmc_etr_probe_common(), has already ensured
 		 * this property is only checked for Coresight SoC 400 TMC configured
 		 * as ETR.
 		 */
@@ -676,12 +676,11 @@ static void tmc_get_reserved_region(struct device *parent)
 	drvdata->crash_mdata.size  = resource_size(&res);
 }
 
-/* Detect and initialise the capabilities of a TMC ETR */
-static int tmc_etr_setup_caps(struct device *parent, u32 devid,
+/* Detect and initialise the unadvertised capabilities of a TMC ETR */
+static int tmc_etr_setup_caps(struct device *parent,
 			      struct csdev_access *access)
 {
-	int rc;
-	u32 tmc_pid, dma_mask = 0;
+	u32 tmc_pid;
 	struct tmc_drvdata *drvdata = dev_get_drvdata(parent);
 	void *dev_caps;
 
@@ -694,34 +693,7 @@ static int tmc_etr_setup_caps(struct device *parent, u32 devid,
 	/* Set the unadvertised capabilities */
 	tmc_etr_init_caps(drvdata, (u32)(unsigned long)dev_caps);
 
-	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(parent))
-		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
-
-	/* Check if the AXI address width is available */
-	if (devid & TMC_DEVID_AXIAW_VALID)
-		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
-				TMC_DEVID_AXIAW_MASK);
-
-	/*
-	 * Unless specified in the device configuration, ETR uses a 40-bit
-	 * AXI master in place of the embedded SRAM of ETB/ETF.
-	 */
-	switch (dma_mask) {
-	case 32:
-	case 40:
-	case 44:
-	case 48:
-	case 52:
-		dev_info(parent, "Detected dma mask %dbits\n", dma_mask);
-		break;
-	default:
-		dma_mask = 40;
-	}
-
-	rc = dma_set_mask_and_coherent(parent, DMA_BIT_MASK(dma_mask));
-	if (rc)
-		dev_err(parent, "Failed to setup DMA mask: %d\n", rc);
-	return rc;
+	return 0;
 }
 
 static u32 tmc_etr_get_default_buffer_size(struct device *dev)
@@ -748,6 +720,56 @@ static u32 tmc_etr_get_max_burst_size(struct device *dev)
 	return burst_size;
 }
 
+/*
+ * Initialise the TMC ETR configuration derived from @devid and the
+ * firmware properties: buffer and AXI burst sizes, scatter-gather
+ * support and DMA mask. The unadvertised capabilities must already be
+ * set with tmc_etr_init_caps().
+ */
+static int tmc_etr_probe_common(struct device *dev,
+				struct tmc_drvdata *drvdata, u32 devid)
+{
+	int rc;
+	u32 dma_mask = 0;
+
+	drvdata->size = tmc_etr_get_default_buffer_size(dev);
+	drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
+
+	if (!(devid & TMC_DEVID_NOSCAT) && tmc_etr_can_use_sg(dev))
+		tmc_etr_set_cap(drvdata, TMC_ETR_SG);
+
+	/* Check if the AXI address width is available */
+	if (devid & TMC_DEVID_AXIAW_VALID)
+		dma_mask = ((devid >> TMC_DEVID_AXIAW_SHIFT) &
+				TMC_DEVID_AXIAW_MASK);
+
+	/*
+	 * Unless specified in the device configuration, ETR uses a 40-bit
+	 * AXI master in place of the embedded SRAM of ETB/ETF.
+	 */
+	switch (dma_mask) {
+	case 32:
+	case 40:
+	case 44:
+	case 48:
+	case 52:
+		dev_info(dev, "Detected dma mask %dbits\n", dma_mask);
+		break;
+	default:
+		dma_mask = 40;
+	}
+
+	rc = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(dma_mask));
+	if (rc) {
+		dev_err(dev, "Failed to setup DMA mask: %d\n", rc);
+		return rc;
+	}
+
+	idr_init(&drvdata->idr);
+	mutex_init(&drvdata->idr_mutex);
+	return 0;
+}
+
 static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 					 const char *name)
 {
@@ -805,12 +827,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	drvdata->pid = -1;
 	drvdata->etr_mode = ETR_MODE_AUTO;
 
-	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
-		drvdata->size = tmc_etr_get_default_buffer_size(dev);
-		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
+	if (drvdata->config_type != TMC_CONFIG_TYPE_ETR)
 		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
-	}
 
 	tmc_get_reserved_region(dev);
 
@@ -829,11 +847,12 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.type = CORESIGHT_DEV_TYPE_SINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM;
 		desc.ops = &tmc_etr_cs_ops;
-		ret = tmc_etr_setup_caps(dev, devid, &desc.access);
+		ret = tmc_etr_setup_caps(dev, &desc.access);
+		if (ret)
+			goto out;
+		ret = tmc_etr_probe_common(dev, drvdata, devid);
 		if (ret)
 			goto out;
-		idr_init(&drvdata->idr);
-		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
 		break;
 	case TMC_CONFIG_TYPE_ETF:

-- 
2.34.1


