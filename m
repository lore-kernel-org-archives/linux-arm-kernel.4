Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFEB606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=POjU4FhT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F2aHe2tM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=; b=POjU4FhTTPGrqG
	myw3/INDvsibpmZu4Zm74MPuh3E7LBCI7TVs6+HFn5Y8yxhbSu3uQThf/rLO5WON+5ohptQ0dBW+U
	WBcHkPHHCDGR9LIEngLkNNHO4FkjyGpJnyZnK91GTPBUY8OtpfrZJaRRZ6GNK9A6tgiHu8WwRI0+F
	R5I3A6cc7VqSTYNVlR9SuqgWHERAzCFegpHg4YulFhrCIuqkR+5gFmEsr/ncynDI+VRP1tDiWGAHI
	oq+MPP7T0OlZqizw8DmE+ngbY2YIwOWI8+THcc2w9PHApDcEqyMTXIJWwejemb54szuMmcbssVeGu
	AEYAjB3pwoyccmD02BhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQF-00000000IBF-42W9;
	Thu, 17 Dec 2026 19:45:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQ9-00000000I7O-1asF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:46 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJao8Z1575309
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=; b=ZGBKk4eIixmCU7Av
	HPPOSuWPIQn/MidgBX9xoC3VtyZAWjqjp2jsFrV9DgRdtUD555SesBY72wO/i6vy
	lCA/ffMLpeOpcA+tyVAIzobq74cq0KR43luZYkaIqhZKKITq/K0ezl42X1WmQeKY
	DKtM4voibxF4Denw+xrq37ytZX/lrr+t0cvhhCw10KVC43KcvOt3ezPafyC8OEjI
	Cc4uOEn/rRrg2wsNaEiF0p9MAjAQ+S246Q+G2VIzCxo442PnVFxBJ+RY6q36iYo+
	iyn5jPGeS5Y57ObzarNxeWfaXvLK2ku8BbSOrWz6YXCwJwXVX8HiURY61LytL56V
	b3dEeg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310krf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so183760885a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536744; x=1798141544; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=F2aHe2tMbduZiLFLBAqjPeVxHJJjVW3Bm4OHt7a9SF55NADmdACoQl1557dxvZygCU
         IUoFndfWXmY733wUuxFBeYSAYMkoOCORRkB/nzrs7guxhalHTUkvnGWQ/dULef2/6si5
         ZArGPZKv+SFKtHQIKIfPENhz1pfbmCDqkWMeIsX5gTtowr4EKyxDqMyCfzBF/dpT18tF
         bwzIzpdIiCjUTX1UKmNNCn6dvl6ILij2LzLBmhpTwFp67m1JLsiEPLg4bEAEBLopkWkp
         OujA+V1SJcFwcAKRWbOKEqbsGesrIAR3rCfKvvY3Ca1z5MMXHQ0TCddhzU6mIFHSWxl9
         wfdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536744; x=1798141544;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=06r2SwoqSIt2NYylF7aA3cvZwFLwuYhD07v29+BAj0/f9k4oOhI1vDzhY/onyznGk+
         tR4euGMb2Dxrysedc4Nx4Fx377MTAec7LEGatltSE+wl4A2trkUet2VPnUKhvwt4wljm
         VANxGzPpYlr7/apxgVcnddROGptZyPEv5BqCxAf+bTlWp46kyC9GlhhdmSZF411nT2HS
         Zv+4uJkIShhCdk1G0wtiT0lQZs9JGvR1DNXw+9q6SIyzhkSLSKehNAy0QMTOI7e4iq0/
         YfnOENGWRHPpQJCGaIawOL8a4YBo/U1gSUGTFCOVn0fbOUykvrmWTQDGdkz2m8QbL1DL
         FdfA==
X-Forwarded-Encrypted: i=1; AL+hErGf/LRg5nx/tM/kVULlctRk20bAvh8GHZuenMIpYiHNbXoDNVRnFbnWnrQ0B0dWQtO512eM9DOPL31lDxONFZih@lists.infradead.org
X-Gm-Message-State: AB4q+uEPuP5UtnDfBhRkr9s2ioZBA+oXK2cMfeMpCBJ3R1I/N6TA/v95
	/G/jAMg2o5QFE0bhzps6BEbSEvujSmvELxPurwvVsgIF6DpO+oBOq6LHHPo7uR7hgeditW9fTHI
	wASN2SzA1HXaH4RgbPPseIWxmAn0+CJtfpiBrHjd+UjGwTZ9oN5sXm5cYXQwcxi8ewMMFpy2LsP
	1o7Q==
X-Gm-Gg: AZFdTZekksl1NuxjQzYYmlvP2FFglq+Q7AeodpYAtd6wqRQgHB+Thp6Shnog0S453AW
	uiurUgt52K8zp8/utJVFIAcIsbOZgSJXfcfDIX6H1QzgJI29BbwB3T1XIb8WjYhfMGaXy3GJQ8h
	rILFbeQJ64+DBn3MdSuTcmSTo2ukOzvBG/KJJFs6yxwijnmfKf9Zmu9af/lqd0pp5v8fdDl/4C/
	ZoExFW6cyuXvE2psaia0HkpPjFggEOSOwLlMC7jZ+kZHSLjiKJcsRNZZWPQK0vD2bkHCjFYiM8J
	og8VyrrYXTkUcvUOGp73p3heafifPwjSkzQLPwp7Y4JbvyIUs1aodrp0TPuBSlU/kuXNJUzFdfs
	gDEEo1ZEzA2U3FhSQyLKpncMX8mZ5gHHx01e5XmJDDgzNn0s9d4LTRdpPdcI2wQAwNaSR2ZtwOm
	G2p3sHbc/CYAUI0ibYtUhVTsqKvbiy8HdEP8a5B0kURQGNvEWsEW+XJ3nuDE8ByejE+sybaIsV
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378415385a.52.1797536743469;
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378409385a.52.1797536742890;
        Thu, 17 Dec 2026 11:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:30 +0200
Subject: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dcVZ1dxFnHeREUHTdDMi9qwpf5NPTonHHTh5uSai3k4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvenqg21FV2mtETgrYkCe4MRmu4lFTMS/gLJ
 wye1ob3TSWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1bc4CACBZkREWAlP9h4Y8cbiQ/4O1bSbFXK8nc/W7rPiuOnI4SEJrJV4qQuP7g00h2oNTOy42hD
 E/sR1TANxR+9PaioIaJd4sYmEatLZnk/2yGwVlY0pSRjgCaihoudNw+jyMmxx27lSQFC2X4IYtt
 CdQpPT7XwT7ZPnIGXrQuykUUDvgLw/k6vvH//3hDyg8tlSfm6jNUtUwBcDgTInxRIZwg2z2iOYM
 PD1P9hsuRxKPA8x9Q5f3YQ77Ssu25ewtJPIzxGKgz27dvLkw65P5cipkNSEGO3auGwZhMl5WG02
 9ff+Pgxap/Pr2BGqd5SsjiHIy8V7ktsLdXkdYJDm8yibX/rY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXw4pgr71z7v0l
 5KaUWgKM/qfAPcqiAOkCbF1J5oruXFlhHZ3q3dnWivYcxqJ/ySxzUw7Veoe6FlqIp1fsm9UHZsr
 aayD9sG+fpo1PpBQs7R4pSGyQbaor3g=
X-Proofpoint-GUID: GEbHBUtXV8heJY-AZcP0rhwORXJD0Gzu
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b243be8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX2uwjlDe+AWB/
 G1lHN7f8KLlAqwe/pj5O4JAkxG4gzZntG4dPbWsrXMIwRVxJEhVDkcyLKyEZ6zR9kV6Hxk5ys9k
 9KSj8mHSLPVhtdl29wLluHWD3ZaSbn2NxBgugrGLT8tiph+v3Kf280iAZmcHqAys7oLvZu1e7iT
 xNWDLhSiIOUZnZEz+TqAJyYr/4x1Za6n1Gpy4nys5zKg3Uxm9HsdYEhGBU0iY8DcZ9EGKI5+xTm
 SZrC2mOAyBwLiwbXwh9tDgksWR9069HrwABMBBYJBxXLqKEmM/4BnGBu1g6TOLPooM2TokwehlJ
 IzDpZp8/1drz/0Dyt9hcwCAWenC8qv8F8U2XB67mhAPqPblMEwx8a/nFVD2DZVfm/uGlhuKHCOX
 3pPoAMH89FDbApsT26j9eKvF+dYxIDadgekv6jv0oVuqKMvlEMG1cvskb4QAxxL4aLYaTNaHCGX
 0doPQBN6YVQI78K7JFA==
X-Proofpoint-ORIG-GUID: GEbHBUtXV8heJY-AZcP0rhwORXJD0Gzu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114545_549885_EC53F7F5 
X-CRM114-Status: GOOD (  13.85  )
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

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3


