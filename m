Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF45606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nGWQ8jed;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJmhYgps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTLT4k+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=; b=nGWQ8jedz6v5+RuH87gIZKx7GP
	kg3oKrZttrvF6KenZrgBHyG7HUU6DWu7puGdhfmJqiC9NiUvakDxgyX+WGtztBtQSNIN3DrYyoqYP
	ZIh9Rjj96uanDr/q2HAsdTi+xX9LoPxJaIXGcVZN1xWNTQP1vMilagxvpG+528CFFeKnBoFM2Noa0
	cTCsC8GjnWOq71D7C2al1esJlM4+vjIo+LNBE7MMsg6A+LrDOhM+YSrZQfkVFOxrI8NGvzhQRa79E
	IKvNlcoQQKnMbRpcynyFxWHqXT6c9H0HCzy+z4EQCzFGGl7hnToTi+p5xUulJbjiU4JlP8y48b0YF
	BYSgWNcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjcL-0000000BVKU-1K0e;
	Wed, 02 Dec 2026 12:39:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjcJ-0000000BVJz-1mR8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:39:24 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5IYl4159919
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 12:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr
	3bRLpj2U=; b=TJmhYgpsePzmtOgCjmeW91lt0AQcyjy4w4j+ZZI3ULkjYQrqqDs
	YWJoBPwdj40RkOQZ8Y5I5j0L0yTny7Sn2leX/8RmUZ68VHXmXXT1tBo6Fai0IIfS
	rBgO705Tz03WCKNj9uPbSBK+nATn6EmFWmAuszuV6TfOerRHlyB3VdSH457Vqg7+
	zhrc3Jw8TEmi+R1H2YFYULJrjuaesHKchTAiUKvy5nazNrN4mYWOKUB8C3L9KOWz
	ccS2BU8Cus92XhP14368KpxNvnrZzW8xjXaF0NY9tS+IQSr8gVxK041OHPxLtMA4
	MVeEu46dhaixefmLfDbNIWfgboG0pd0A77w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0amw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 12:39:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso5154799b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 04:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215161; x=1796819961; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=PTLT4k+BFXHfi/m3Vtpgh22+/S5q4mNnu/YXm7zsR11X61n/tfO4INw2UhS2rLYubU
         FhbpunRCNYD8Vs4/KQgOUhBpS5oCXik4Wr4Om+ibPWPXE9pRIFP2N1SrY+czVEkXLGIL
         /TcYbcgMc2WW56S3ZNn/dxR3LT416DAimnJI+AqFI9rK7CL0qNSiVJntpqMxDzze/xe8
         CSSj3RhCMc0043AE8nMt+Oq6jeUYxIowRVbORUt19JJTd28Jk9pKY4guUBzmMRZOidvc
         9m5TiEcmSunmjm0cwjJbaLSbQM36FPF0GVnSU7QwsqehnMSVxCd8TFfyjU7vlgdK/JZ/
         HVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215161; x=1796819961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=HyRk6Y2J/YWvkHkIiPORwbY3av3bLeEFWa8DUtYwVX43gaEmZQrcTgxBNwUgiglkyr
         FkXsQ+8kORDTqCOfQecq5LCtBk/IL3C2AW3agrG7kCda4EhMLAqqt014ZCQn61VhCnhb
         JbKlARX7Vd+26CBT+rUNGyI/7iY1D6Au8DOTrtfZ/2ZKuD6FVe81lcswh+OGSpd4vATL
         LtIJbeM6v66PLODisz0yzmKFcuxpB5aIx6sNCwHngZndivCeaFwdAVgmEMrZh3m6SBop
         dCEuSc08z5WGxmfbnMttaCK5FuB4p2Kc97aAXOpfIaaI/uHbZf34eYu0mvM8M4X4tT4q
         IRSA==
X-Gm-Message-State: APuU4Z9ZJYG9GE4MbCeEfp6w5Ywi4oxMqSgBNSHvA0Jc6H3i1LXTXHl6
	7QTvDiP70PjInsLwi3EdgmdyhduYVjUSu4eRHIVuEH1MVj9RX3u85vIvRgYIxZG4oM/UE1EtyKj
	sNdoK/wL6W2X6grnPigg03XAhwqlcXH/Vkw5uymeBuPpjZa8gSaeu0DjAve9bd9yv0U9Pxjvtu4
	kGSA==
X-Gm-Gg: AZFdTZfJ/xCXNMJ/fv0PlCtR2Xfmf/LNnUytqjYcc6ySLG0eeLASVKKO/7yJlJYeJWP
	quEXQCx0mcITlR9bhHvG3mOewJ7+z9Z1AP7HaMKXchu4A83ZHVwQk7ElZFjsCIS71FzbVdgdI4v
	6eHpzTj+TzBdX6Ml4d9wUUrTJVHUt8VCrI8mTcXoPAaKN1wtaqqeg3u1bB/vB4xg11nHlB2wxH0
	SxC4jeprZDvuKqTm1upjDlRQ9lSSO4YPrBNqZOJHbTuQsXJ7ZvfHYmwHxkDhjRySY4ypQFwaunS
	ixrsvrDKc4ZBJZaa/fu8XdqnMqV/PIi5/Q9aT9dh0FWjTgUL+ESlaD7JeMEUSr9vb9uDiSTFXmm
	VffTXkiA5ViLcHkRFfTOvfJVXp3BXuNbnpY+gLnxw2UBtmPd9e9MPj/Jk7cC21Pk3y45Fc/1Djm
	LHIlLa43ayuOFsAXIs93RamHNn5T287qhPyNNA+JjwEfVzCjlpeFE/U4DK
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616164b3a.43.1796215161501;
        Wed, 02 Dec 2026 04:39:21 -0800 (PST)
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616129b3a.43.1796215160972;
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm18486828b3a.25.2026.12.02.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 18:09:16 +0530
Message-ID: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ItiSTpe7RZriITzr4IrLqLIhyntFdPjs
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10117a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX6XtHT/TrFiAN
 HqxXz/qnMPzLVvqBWo4ftkoiXH42b9GNZl7PfEc31DNDn/kezvuw48idf8b9n9v5O6XEtsHZhOl
 clsG7NdipPx4ia3ngME5JnF/tYch+l2tGdfg2c9+GDKn8/ydhsszctc3HGzgjdtpDKfpIqjeg/x
 Ew6or9w9dFuqUCAF+wUikacVFxXUGjJdmcsmMaqh/ENRmYjrvAWrpityW+4MaRDpP9+CH9A9ZP/
 2a34dV83quZ0fHuw9CODtzyVFiImAt97zKZr5bbaB63auMDQ1FCSW0J7vaI0faUGklalkKmnVgx
 31koiFYZ9yOKzIcJGldW7kkRXWvQlCKRYZZY4CuDHi0Ra/hsOJIvy408nTTElSEjWgNFDdABFiT
 Y6R75Z3+9cgzGXyxhOSLZ5vzxrgNt4Uba5nXgO50kBiiQPBpnDwcOCybV7HICbWFDlSYaDOPgx7
 iPc66ZcpIJX1Qnneiew==
X-Proofpoint-GUID: ItiSTpe7RZriITzr4IrLqLIhyntFdPjs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfXzqpktSiDrxby
 7GL9FzR9BnL05bj12CyezXGVEKChvgiCRxO1W5fTKNiFUfCwFOKT7KH2cyclntEo0zG+Z9uunOz
 gNilAVoPHts6h2ehTig0th2RI3EXG2Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_043923_481869_435A6618 
X-CRM114-Status: GOOD (  14.71  )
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

Add qcom,seca-smmu-500 compatible string for the SMMU instances
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Also list the compatible in the allOf block that disallows clocks and
  clock-names, as done for Nord (Sashiko)
- Use the arm-smmu subject prefix

v1: https://lore.kernel.org/r/27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..43d478237270 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -59,6 +59,7 @@ properties:
               - qcom,sdx55-smmu-500
               - qcom,sdx65-smmu-500
               - qcom,sdx75-smmu-500
+              - qcom,seca-smmu-500
               - qcom,shikra-smmu-500
               - qcom,sm6115-smmu-500
               - qcom,sm6125-smmu-500
@@ -638,6 +639,7 @@ allOf:
                 - qcom,qcs615-smmu-500
                 - qcom,qcs8300-smmu-500
                 - qcom,sa8775p-smmu-500
+                - qcom,seca-smmu-500
                 - qcom,shikra-smmu-500
                 - qcom,sm6115-smmu-500
                 - qcom,sm6125-smmu-500

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0


