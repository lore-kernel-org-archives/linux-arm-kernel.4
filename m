Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAB8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4M+y1P44;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FzlE/Xns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=4M+y1P44HZ2C1N
	Vt45Surip7LNqI7DGUWSeUQS+4JXsNHdyCB7ubTxKFJXetlzXr9Aq7DZ36PHKSQVp3PHMhL/krfaX
	q6K/fUtqOryeWBU4R8OsbOoNQzXHuBqF2bXCD2BcSWNtDbi9fYNvbB1J4knLNAc9FUqHs0gaZIgDI
	ggWV+A/DghXXfJdsgxqdfPRyZdd8GFPZz/1huamePtifL/Ze6eAt3hQs7tHmOPvTyD0ke3xtCZRTj
	Ief6O7QrmHyXgOq/1KOsv7+iYHrGg5cH95huvUAobIVUJvL/+bosCVYxvnbDuPDEGj7iZMTOGO+Ji
	MrALgejno913jfCjz4fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqo-00000008ZWt-1zAi;
	Tue, 01 Dec 2026 15:33:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPql-00000008ZT6-2Bhe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:00 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iOj2347385
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=YKNM1dPlTtyxHj/F
	bJ4IAPlkaNWjkP4UAcW4q+KeDAFwnY5bgmhzz3mAtVX8d9NNZMVjYCTY7/UGDV7B
	m0ObREG90ArFrOjUd8AkKy9VNNUpGeYBO+MuFxmRNpZgOh+Xz1WV37sTBziG7WNf
	cd29GKROgRpXHyqgYEbCCu81AIPmWv7hs6OFE3UieRW9iR3LDdSlfEDmQ5aXZ+Od
	rdGl9frayyyBqrjCWQyB3jS7uRXBi0fjE+lSqMQFp3Y7KGoRbe7BBpchWZByckhT
	6ZTzWpaMR49yT6r9+BLitLJV6RKRPqzjx6XRMhpB5Pyi3dYr+VnZuCtJTkwljCY8
	IMSqbA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so3880891eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139178; x=1796743978; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=FzlE/XnshJYmYruWV0gohb9ALDuxX3AWlXRVvwFCF63OD5DpkYa47wa492tA85JjfU
         C+YGKdy8STkrNHI2707l4B7EBzNbGdSW+uQQflUDcN9ygvmORRYTj9mgEm0UcTUGUaQs
         zwV8ZZw7QEtFyl+nJ7DT7CSPRgLpEqXIXjMv3uvkM/rpyEZVEPdmKWoePYjdveBc96dt
         f7l73FK8FcYxjpXEX2lM006DXztaXpx29wi2z0F7j57xhzMVqucCLfmhnCK14zIAOUcv
         cMVc6Qausfl4HnCp76CyUwmG6JtC4n09dHrvno/hiO5nm/wd52Cd2+/uhH9A8HAz2NkZ
         yAnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139178; x=1796743978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=i71cmF6nksnYGavMGXj+BL/Gvpjq6m5AxBu/BDWGlR17X1E8xv3qJa8OlOLkU+FBht
         T64n4/OFQsnAwxSA3NGT7oFjZDhfZXCEX0gw8FFplzLzVsmKR+1tdQdTQuBAvqVvt/dO
         AzrO0XFMyU+7UOTelV/oD7WSTiqFUcnS9KKkZ2gNVmoa5odq7AXUCygG1nvG98MG8srK
         jBJaYrn/hQilJDn8DhjcZq5rrJyNmQoP1hraGLy7kHOfErvypCoygCB+9eSsJh/bTAVW
         cxKWHtmj1GD0DmBHhmpt8IQcv8xO180JfnH0x1DHWC5srTulbmPK94n9rUBOu2f2LQXM
         MWwA==
X-Gm-Message-State: APuU4Z/Myj+IVS0IgZOZRsRLotG7/T6Ljpv2u8AXEZa97kaes4PpuRTh
	OSUBjdZO03xTdNkEIhdoy1PpZUYZ8cnH6QLSLlDWbqA3R9+CurUSWlCPIGhoSYiBeSSFI8EADpk
	mQ6+/UU1Xri0cTOPq7TNkbmrwEJHXjAK+jWsvYGfF4hbuWxKDz+aJt3VaHkkzuCyOyfTNL2Syin
	NFKQ==
X-Gm-Gg: AZFdTZcps0/LaULg3zos+eu76n+TXGW0HvDslTfVTEsUvXZLy8wBCB04bf8ghuGFYma
	3rzJF8fOPjlbRmyaCI/Rdw9r0oMF+pOmMuE8h9wggfUBtIyVawQGs+du/1IpA99YBFDO3KxL0jd
	JdThDZ0lmicwBhAHswn4loQJW06uBlSQPbuo5ITkcUCBHhX3yXbAs5ojPfmEVQHYkdRSzZ5encP
	yUZZaogWiq8DJgPNpUR5alr7OldNMjZkGhJZqqZl0EYNxZLbbsQfqhMion0wkJhy6U3rpYnRpWS
	CwGrF4Hk1u2KPYnEKK6uxKtYdEKOvNgcjQHPrsgjc1aiu5dMxGm1uLONMHHL6eRY6XofEeioYPA
	RuYyq0P0Kp7GxIE28DTKDRU1GZBhtF3JKqVYGGwswhPClCZob/dJf+tcADLKiFnWgDeDq37Qtex
	/KM0LG
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520818eec.6.1796139178155;
        Tue, 01 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520788eec.6.1796139177556;
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:39 +0530
Subject: [PATCH v5 09/21] arm64: dts: qcom: sm8350: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-9-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1154;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=NiURCZ8454KXc2nKDjvK6T3N9nTd/a9jlqXXlGdIBb4=;
 b=ZjhTU+e6gYUxktf2fF/tSzfmsLMesdVvFiwh66GC6qkOyauHS4KlWdg5JZwtBXEctNgsbgPCO
 HPcFPS+ZZTEAYuv+QKJrlLO7cEqmkhH8XWlgTKc9677X1xMD3ogFC+4
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: ssxrshFiBsNBePEa2COrChKLGf1dy1Jt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+snD3290wNx/
 kddvDdVQyS1H6cLNfBjVcEzqKaTR8IagovHZxKj3BFT1lI/u96lw9s2MQsDzPIvVxI5oL6WXCtS
 fMMPt+eTriln462utmfZlSNMkDAFkviwBDjoIulHepYTBG0D9xJN+lt1XnSDOA5d3040CVsNdFO
 +Ax/HoZO3hjIRWqiBTr7GvBJYYzuvu4HeaFn1AEg2PugnT+p5NdWm6Oe5Vu8nWhzO+3dehIpmir
 W3/2BvFONyO248qzOwMzLk2b9XvcbTaqvqsYiz5jCUyFwPna7BN2tjNc2WSiEA9DW6DOYiUIH09
 m5xaJpAffSSLTYmWieagnjdzKNEoffEPy0pVuJlf7jKV6JzRiDj5ckfmNBQwZv9vs2k35B7ikcc
 0ytsPdkSxwmf2tErpIOjMJ8sGu+fq8tFKwhMNN+wIP1lKa2iL8Aw/tmdcXx6UwBKSRklg9ApqYn
 7mR2aJfeNCHcT5AHrHA==
X-Proofpoint-ORIG-GUID: ssxrshFiBsNBePEa2COrChKLGf1dy1Jt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7wlau1xZ47JB
 ruOFUx4oXTLWZz1+2WdFMsV8GVfM47Gdg38YKU5Ggq5rqdwZWcpLRthVAfuUym2z8/uPJkkEcWB
 5EzMcKk4O9SU5h3b6ZCb9/YzO3C7IoI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8ab cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tc1TWAvYerzeY2VvnAsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073259_647402_928343EC 
X-CRM114-Status: GOOD (  13.13  )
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

On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 7b9966e8fd4d..4edcb06dbae8 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2566,6 +2566,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {

-- 
2.34.1


