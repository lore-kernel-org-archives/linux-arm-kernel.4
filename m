Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED26606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SXdHI81S;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJWt/ziH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq7sHqNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=; b=SXdHI81S+CTW/ncaQWae//5b3f
	YKajZxfGF+/gOpx4UhLyGPGg493xVfn8MzWz2eEsij5IvIQm2YdD4pVtUO30jF9cICOCQd91YvlT6
	zlrpF1HDbe3K2iyOsZ0o3CI0JygORr2EB1yjMyJaO0d5uR4PiblSxF1aUvjMj/XooaXslN9yG80K8
	WKou8DXbzqGNKKPr3uu0a8J8qfGwg/lVOkJYA3cD7Kj70NpzQDGCKlZXy3bCDoIq71WHl0pqpKhes
	G2ER1n8Oe9eRM9WQvJMlaxoqOg34tlgnh8T5b1i68MyPYeJYpYJEUqf1mOFaVPg7ThF9pGQldXkIr
	deX+Re4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHZI-0000000Cmqw-2naS;
	Wed, 23 Dec 2026 08:19:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHZF-0000000CmqM-3lp1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:19:27 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pP92872368
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fr3uDmHBZ1mpgJEDhdfAtR
	tp4MjByAyc4gXYxq+9HqA=; b=FJWt/ziHMWTGotnX3O67gUweMJjwNF2IBNL1fm
	8nutm2U2Vn1fjof3rnLpkxaR2d3TFAnKtTKUJA7Jk8VJ5XvY72V+/X6tf/Bj9tBa
	Ie6fC71CHqjVcY78SkM2t/CI4F8xhC8jK7vQrp/b3MY65oTM7ropqYnJOnEaBMu4
	4U4xWNeT09jOrB00G8yszqBQV855yLzZVoZakaLB/qSsR5OqpQc+k/oLRlt1wxO8
	1C4RFTOHf6uNYplU0uNDT97QZxI1qmf2R9XbC3kPZsAm9oTPzV6w5INUKHDQFpiz
	2ZBUQgMaTGOL9KmcZ3CB1OpniFybYOFIUZM+FPp768mBeQIQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj391r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:19:23 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2283d705fso944841b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798013963; x=1798618763; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=Rq7sHqNaybSZaBRCEUAYlHva9Y1nmwfIT/3DGA+y9ixCld2KyaFHL3eCfK28cuORU8
         ow1WAsPYqbF2s5J4cpDMQRCPWvOjtHqnZHabyCjL8nycH7I0elM4VD3CgAuSrWz25MH9
         0SIGpWcYRvxOWYYy8Hf3HeFMw8opkM2NISaHAaOJUZNxAZsreg1rRxsdPqtMYgAx5zN1
         zg7NWFpwK6oR1sLymgcg0ivHIKv8NkCEKfaXwmbkVbHFjgXuC05RUUqWqadvbUy/nK3R
         fOqCpkgbc/ZIHaOHSiTG8J2Qun4tO8UjF1bQ0holyal6exZqT4V3VeFzs/D0fkDZDDXi
         zp5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013963; x=1798618763;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=2KOTa1x/kihl7m/YtDB1SH9rzKCRL9LRB+T6NkERl5APhxgg+bTLZv3+KeqlZGmIez
         LgPpyhQabW5qlLsLVgU2eeT0AhQayJ+IUKZwh/LjlAGmp8aA+DxYe2/75nZ5OJwoBdLS
         Jj9i7hek1KunqKVKMiJqxrSZBRfNTf6wG8FXEW+Hgy7iU+giKEMjIV07ue8WdJsI45I7
         qlXvm5/2RHogwEtrbRmVHPaWQhlvN4tMuMSIa0lYq1ly8xXB7ZBy+LWaxO0ecCrV9fHr
         4nbFnf3zN4RanUr0ycLHKaChl6UQe8UMJ//3oGg1ADAtztsJYFjsEBEk+cs5zWBbWJ2X
         8eLA==
X-Forwarded-Encrypted: i=1; AL+hErGlzixxjXYEuuu50FQ+onb5n4+a/Ou/Kjgndu+Pak+p2Fg/O0GFNpMznjPM00XhjxJb/nyaxFBGAhemyGPeiyqD@lists.infradead.org
X-Gm-Message-State: AB4q+uHpQMPyTAkj25B/KwlV2WgOgsdyWccAgItQ+i2oqQJw73GV84gM
	Yucsq//qOkKCXBvinP626x+rVI4URzoorMMZipFu6WaRMP01CUACODmFyIaVtrTsqG7wvez5Er+
	7KqFCQ1QX0xfD+6w+ZyOYSTFG+xJFKiBiAUsEjx94iO6qiLolIXaRonOWFQLTOB4HQFz4sAUS8O
	vLMQ==
X-Gm-Gg: AZFdTZfEbtDq+i5bnsKMGAf40ncB/ydYhFeEvYncEeRtzSqYPtmx1j8QpQ0/iqbHQL5
	YjiOtJcPbMP1HoPiz+SPsW1zZs7o1gp2Ls7QGax0nLwrbyNvzo3op5hvDJXvwsNJlkeEp7Fqwrl
	D5I9p74ZpnRw4sMyHA4q1B+Xpjtk4qGXIzeRmxUr+4aUilcoGoTZntasj6TX3VH8/EUBvOYVFFk
	O7qiE3BFFxgnbGPOBOtVIf1AG/d0D8vttlfqDSx2BAVh3NiJc+Gx1cGktMyG7200dpIRJNYsg3h
	MLNsllT5xuJXJxHiSx/9B6oD/HKDMs76KaCtkqKq2Hlm5MBIgBHpicwgfU8u0244KeZdH3ombDv
	3nD0+N1it7tTxMzASBj9zrUPTyLW3L3b8+ejSTyS5CNrXfPnNcoU4f4PlL/AvzV+YjGL5jqPrqq
	YDx9+S9xaN2Noq3oo=
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259751b3a.48.1798013962808;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259731b3a.48.1798013962084;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm10090631b3a.40.2026.12.23.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:19:21 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:48:42 +0530
Subject: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong
 impl struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOKDK2sC/yWMQQqDQAxFryJZN+BkVEqvIi50Gm0KxjLRUhDv3
 tQu3+e/t4NxFja4FTtkfovJog7hUkB69Doxyt0ZqKQmEEUcKrR53lB05ZwWVU4rjvLBEMO1L6t
 ITR3B9Vdmn8902/3ZtuHp918PjuMLCn2gb3wAAAA=
X-Change-ID: 20261223-b4-smmu-interconnect-fix-1318a0432653
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Fabricio Akio <fabricioakio@gmail.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798013958; l=2211;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=vYLGuQyurHvPh48dQaxFHMa7uNF1RxnQke4jw7aaoEo=;
 b=LF7dDwz/j2lnjrjtvuPrfoJMaoV3awT0rykrpLoIubIVAIAaaeA2yDRReqH5Fk6dEsKolRBOY
 +Dr/qtTCXJADwsPAR34QQjVT125ltbw3eh0A6TnFyWW8JdSS7owYXzE
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b840c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=iSlDzyHLOBV_Snzl0N4A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: nsb0p61mS1pN-apta3hOkX9frXQ-wXIQ
X-Proofpoint-ORIG-GUID: nsb0p61mS1pN-apta3hOkX9frXQ-wXIQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfX7SLr5xwPYUox
 uyUYQGCwf/TcNsfs+xnZhhrwI1wJtY7fIeRpWanL/bzB9x2STl0EJFIyllEOZbDJ7q6n6OpxR7U
 VWIuneeQW5+bXpJJGwDcWVlHuLOcWHs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfXwGVfCSc3oF3T
 FvsE95dRqjunE1Yq1E0N25xMB9wOFG32sVwCsPw+gKWNY33+nsSeKN8v0nZUaZ+3wyzVIiaXRzc
 X8hXIhgPAGazYfJnJxd+mbaBmkenqrPzCtejLyPvrSf2SIk+m/okp+XJPGcOOviu1zCLqXfj5ab
 kW7Ygq+Uks/ATGfkKiCA31x3dgWRttoPffBjTUFC8rXiEV63jR2AVhoyB8DQ5tcakwm8JxbPLli
 NA1dC1JzFwsX6cwiK26zNGJdT5PIsW8hW7AXvzPX6u2R+Fec9r4DKtlnN05MBuDWhSu4FmowN75
 0nfE71KWkM3QvjW5CKC1XHjUR9rYeLd7M8RnqssgJXMTrItgXzqRX3RlwnlwSCMGAgTkA1+QTL8
 YX1zu4hf3fTTD8jLGmROoEjSinfwlmyall30d1A1Dom0apqSFvmOKqNObXj9zLQ/AS/+0d89g8G
 DAATmg6bmurezd9VDWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_001926_084897_B21E034F 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting
support") accidentally placed the runtime_resume and runtime_suspend
hooks into qcom_adreno_smmu_v2_impl instead of
qcom_adreno_smmu_500_impl. The two structs have identical context
lines for the hunk, causing git apply to pick the wrong one.

The ICC bandwidth vote is only needed on SMMU-500 (MMU-500) platforms
where the GPU TCU is a separate hardware block with its own AXI master
port on GEM_NOC. SMMU-v2 platforms have an integrated TCU and do not
need the vote. Move the hooks to the correct struct.

Fixes: fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting support")
Reported-by: Fabricio Akio <fabricioakio@gmail.com>
Closes: https://lore.kernel.org/all/20261222015853.1089366-1-fabricioakio@gmail.com/
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..2ea0daed70d2 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -726,8 +726,6 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -738,6 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_adreno_smmu_runtime_resume,
+	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-smmu-interconnect-fix-1318a0432653

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>


