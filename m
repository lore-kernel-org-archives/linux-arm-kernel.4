Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56817606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ms7j2Ivq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxYEbp/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVE6OJ2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=; b=Ms7j2Ivq0/ht8PzP3+Xb/R9eh+
	XZ4M+mmDqnSwlL3bNxHcV4gQzkFW2lRiHFN8P2VQZ64c/dr1/ZA/tYPNzW72Sa9A0BLq5yVehoh9k
	jbw3OWVnsepKIKwf/Hezy5IbEGmzhXqnbup6iykBG+3HDtnqOBdzhlwrtbu7OJ79PubAMK9pxBTF/
	KsE8fTtR0/1/Pyp4cMeHR/NLk1f7bDKiQsJ5cflFXNos2V2O9aJ/Zm7urvk8tMl93FVkvu9o5MgbY
	jRkOazQzDpo8uJ1/KOq59q63bHo+45y5FZDYdecLLRNx+CDr9y8wOgsslN1h0X5kNU5dE9F/74D0x
	X293iPEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6kI-0000000Agjj-0VxR;
	Wed, 09 Dec 2026 01:45:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6kF-0000000AgjL-0MgJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 01:45:25 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkD0m403423
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 01:45:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=TxGtC/SNkSoP96amTkNyDj
	Ez1vPpWp+9izrUcn9hQ7I=; b=mxYEbp/MDe2KuNYbL12rYnLvWzndIZzCFyp5ik
	jnMnWgA67yg8OIH/EyAvnMuRvwJGhfwihzt8TOa+sSU4n3RdbNcC1/w3LvHp+Cvt
	xqFyhHiNrv2a35mu2ZQ0BTowaiv1P7Fz2y0+NipcuuSdJ//nx1XVCsiXCC4SG86I
	NqZIXyMU5k9f/pRgmJt+KhVVxqbNE57vPCAJ8Gb5DNFkn48BtCdi8S1YhBoI3kNs
	+cPLFM2U4GZLRFWYGfTuMpbo1EvP4pwlfDU2FzyEWg8hcCahcC89xxPnsq0H3WB+
	noBU+yLXR51wbkwIn0BOEieApWzsaV8KxoutedNywKiPnuuw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nbwpb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:45:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so322567b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796780721; x=1797385521; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=;
        b=JVE6OJ2ZjDqhz6AFj2vACu1qaz4GdoeysJUYXHwbrvlDMdKsqjfvZNEa1n/NMUGmsn
         Gq41RkjpI5bonJYlUZNCK80yxQY7hDDTuxNevZwYNYHnBpZwHpAz/gsq6gy+YjmyTR/6
         TqHG8y2axaYkj6nRCdGoI63LSgPl8LUgFfaDuN3N6y6jvQ674yW9e3go8Gtad9GNJnZ7
         B9J8J9jv03/9r+RLfiXYVRbjAWcDFQ4rCqmB00eBr8Vw5QG1RS6TGm2FqCBWpxDBp/VW
         uj4YReeShsDKLACIhNmLZJNs9U6dbJDFZ6mBpzkQzDqCn9eY3SSGq2tqxFA9iGPGvCkA
         Nkbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780721; x=1797385521;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TxGtC/SNkSoP96amTkNyDjEz1vPpWp+9izrUcn9hQ7I=;
        b=Ds8S/oeLrWpU72HjTQ3o8kytnIvioofrZWDfHHknbSp5yHWvDTEPv4lVDGvLTS7T69
         K8zhHFpGUYoA/PO7a2NDN6d///F6j8jgMmn83ewsrFlzWA8ZNDVdsQJnaExLtfTvyYPG
         gjzjSB4ystkr+OelBEf5MJ9Mfk4bquQk9ppWRGgICVfFaS5t/7iQJIy9a8sijl7vdo3V
         1J6qt6EyxHPBFgNphZq50nbWXc3eyIWu4eoMWERzc3xd4p04Q8/t1YOj9hd4hhihqihv
         ta1lzxDWIjsB4ab7DIZBEf/C2aiwySiTkd1jI/oXg90UC3mnUtO/YJAPIUCKdF/+I65W
         mHdg==
X-Forwarded-Encrypted: i=1; AL+hErEFJAfWSLWv4EPkaNStdtX2Z620Xeo53Yk8N5vq5jkKanNtX6sxLYeiVYuPhI/LokIRy1ZlVSzWaWdNZDpgv0l/@lists.infradead.org
X-Gm-Message-State: AB4q+uGcN1H//K/jEayigoqBFnplvtLqL1KrCEwsbjrJYX/NY8g71FS+
	MONayNnIG8/szW84U3OythEBteFfBgwhnKZvuk8FC3Cq3fjEisO74ewWBWTP1pqWdKMDSKWxI8i
	qMHFKLdre4iePAhEsgy+wzQib23U4BGb/OiMbrCQ/rxX9dlGEC/h3OttmkmuwVzIjxEJUzOb20R
	xR/ypBXen48J6t
X-Gm-Gg: AZFdTZcHIswMUzbYrKHuJ7t6SQNv0fenp3t7s/lbtaOoFoskxkqeNsuYqy9ytW6mMSb
	eR9V/KosR7ascqcG2TLrJ3jSZtGtcO0WbRZFYOvEmuJXATBXP4MXSy0Q41iZPReWmMYKBVAFNt3
	93ysXCv2JlTa+Qg0lIFrBH/MukLIktGj4Z3IoLfKr5bFFA17DiiNmcLFnPIvZBTlSBt3Yky1Xv/
	2l/KZYHWdRivSCGIV/7VOuDJkYenccO7olFVZYjBljGhcx9irkf43yyRHdQy1u3pIch6y3BUM0+
	QD1W1VYrhseH0Ln+aVLnGsQclS6ciXNDwkHuaU49icWrmDDy/Dm6oUGSEs400x1V050xMR2+wje
	Nd6XwWte5WOeJj+pGLCpz4+b9ZTk+NH/F6tSDSb99Ap26eQUOHVwgPMxuxhjFBly+t4UaSfjnXl
	eC8PJj8sUHnTwXkgrFOQjhgKhMEI0czfrOQh0=
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f42c53535emr12748715ad.34.1796780720725;
        Tue, 08 Dec 2026 17:45:20 -0800 (PST)
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id d9443c01a7336-2f42c53535emr12748645ad.34.1796780720246;
        Tue, 08 Dec 2026 17:45:20 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm4794575ad.16.2026.12.08.17.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:19 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
Date: Wed, 09 Dec 2026 09:44:46 +0800
Message-Id: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJCyGGsC/5WPwWrDMAyGXyX4PBXbdeIkp73H2EGxlcbQxq3th
 m4l7z47GewyGLsIfgl9n/RkkYKjyPrqyQItLjo/53B8qZiZcD4ROJszk1w2vOMS0FowPlB0pyn
 B7C1FGH0AOrtPBKVQcquPHHXLMuMaaHSPjf/2vudAt3vWpL35Y+mr4hBCtJBXIAU0NHsD1+AHg
 mFsuawNWmmwX0RhDxgpn3K5uNRXMz0S7ADJWVFNLiYfPrbP8kJxfc/VH08sAjiQaHRnSLe10q8
 +xsPtjudiO+SyCRb5L6jMUNV2shlr7DTZX6Drun4BueRk0ZEBAAA=
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796780714; l=1706;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=KjGZl3e+vHdnopiM1gmwYbi5x0vrdeiNFJU6hXgzFbo=;
 b=Ps/E1Tb2gAV4QcPywJUZh5MIWGZRWPWhM0rJwih0jMQPu5sTTZfRIxRWcIsowzDZWDrhFoKf8
 kOzSGcjOdICAkv3hRDnA2oSptaD3DiGtZj70/0e8fy2ke7K9ed9HNQM
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: cWBo6I780U_J9du7QOdLHiL68Dhr3Jc6
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18b2b2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Pitd1UQUPAqnyXy6cy8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2yEja/KBHPd6
 sJwi/c7BR24t3ZyD7mILibjdsmKkLVu3CrosnrNM1hvUPPIQ/5jqjP/JS+X8weem/WcawZntRb/
 EXhQoRqC+yNQYTyMvz7n8ethGKVkH9Y=
X-Proofpoint-GUID: cWBo6I780U_J9du7QOdLHiL68Dhr3Jc6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX9DxfcJVWlY7C
 qG9XLhGdisHItGRk4zp3jkG2za1yxaqSBUlW2ZaaKCv5H8LWEJdzf1X6wFqNzocgDxiZYzvcnCP
 uhjgDw3JFmpy7pfCvOTidieIzu7Hzl73hGNtbMQBK3uBvYL6IH8ZKvxMWJNVx7dvFPgtdIQrsA2
 e5uYmk9gnDxmerMunm1eKt4lCIRzWVoeiZ3waTKqX8Svy0j+XKi2j0RuPj6QhBR6QudN+h4wW0d
 ozFinPGywX7hGnN19nnvGbHZGly5GVLYXRkjiHVVQESTJh10rhB/+3IQ/fCIXpOc/qGc4m8UUXl
 u9nFKXEZ4ZjDZqwixNPnjYpdOzLoW+FMSfUrnlpjlRq1cVZTzQrE0UslZbQU8TofTptk32nQ78x
 gd5pfJ9Of8kf2eqHUNRV/sfRFghjK3Zqci/h4RikKwjV8YFR7wOHOph+cNSVvkhRjXUCI5BFZWb
 eeQA92mQsj46YKszhvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_174523_270918_503915D2 
X-CRM114-Status: GOOD (  11.95  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DT nodes to enable
ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
devices on QCOM Eliza Soc.

dt-binding dependency for fixing the probe issue of the TraceNoC device.
https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v3:
- Collect tags from Rob and Abel.
- Correct the placement order of the tpdm-modem-1 device.
- Link to v2: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com

Changes in v2:
- add qcom,cmb-element-bits property for modem static tpdm devices
- drop port2 of the wpss_replicator device as the dt-binding only allows
  port0 and port1.
- Link to v1: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v1-0-e1679ce78547@oss.qualcomm.com

---
Jie Gan (2):
      dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
      arm64: dts: qcom: eliza: Add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml          |    1 +
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 2137 ++++++++++++++++++++
 2 files changed, 2138 insertions(+)
---
base-commit: 2c0da72bad5631bda9c70dcfbe3497a0ebd9f936
change-id: 20260902-add-coresight-nodes-for-eliza-44a20d730a78
prerequisite-change-id: 20261118-fix-tracenoc-probe-bf8025cad2ca:v1
prerequisite-patch-id: 1a8b6c3c6cbeffe85cf7e9ba18047b9e7f93a059
prerequisite-patch-id: 3e735b506605c095cd5145cbbf6d05e52865b923
prerequisite-patch-id: 54676cd3a27d629eae2579b3f806765d2d2f4596
prerequisite-patch-id: 90f74c034275c8673d6c5b44692297a4899e4bfb

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>


