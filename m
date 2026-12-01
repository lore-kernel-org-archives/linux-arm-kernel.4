Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B71606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YN6VWtlx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z3i/hTFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=YN6VWtlxNyWzUh
	hGLXGFtoYi7gXRle8rMo7Uc7eTFpWvKW6siGmKwC4of+kdH/Ci+am5BkoywJ/CVqzT7sMf3p0essV
	rLuGXzPoM7JPSKCgd8RPDEQgHzzBf4kB4uYc+DWAwVKRI5Uvh8V62P1SXUlks8Pg+V/cJh2E8WreH
	hPnWyUTLGRQjS3sSjInh+GrwU1bwC4oZX42rGNg3vPE3cxFBNg6lqfZDjlJyGLnLXQI0X5T484kC/
	mGaPrWGEUw9Sm/BBZlDgtHlMq9EozgOvCaAVLH1zotksVJcKJNiDau5v9c+xZwWRzMbJessda8SMb
	LE3GRxMpGIMdRjtD6ldQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrT-00000008a5r-0iEp;
	Tue, 01 Dec 2026 15:33:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrE-00000008Zsb-2iCr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:41 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6fiT2347375
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=nqV06y6CbphY3Nl5
	cwyrD0mhF32cMGVycoR769uM8QwrmEBXcVSuPB29ZfRPG77L9u6nzpVPAelAXGHm
	JRvlNVcf1O4uPMLy+6fIMlnEjRaewHL4SBSelLABBgTY4NQnaKljXnOoySMKjV3I
	DPfXKmzYhG2vX0OlbvA/A9a3otxurKg0DpDdsPCbfhva3e/Svqd2gL/LthPKYkqV
	clsq+vu3kq8oYJVKAcGUlHE/49Y+9JYTpLlthFh+RU+Wrt3+OHhJt13jk/NlOrnb
	OFvf1RC8EZxzsc3NFmanXuc5lDHNrAc8rclEEkKI2lbxJ4AeSEgKmOumqbnAB5y1
	Y8N1ow==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so7283504eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139208; x=1796744008; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=Z3i/hTFzxi4EJZVsTRHIj6oAxfCBJveROR2WM/qzAKsW4vC2Y4gQH6BWSFcD0S3enT
         tygKcoOh6EnpDf5M1/RMsKdicdVxK4eWsKVh8JscWgcnw21pt5b2A95YgwHkiDngU7BJ
         9Cpt3zZIjDj4yVFLaet5VPcVgVAKUENMVGzIV9SMAIU9OegKStMfVYH/bH/3miYV4I/6
         cRBvgP5LnIWQDouPucUQNT04yOjDXQRKgBDm9oZX6G9vhsPRDrBcWIlA1fJ/bSBcnIrZ
         c+urkmke+plvyN+DQ5RUV7NfOjsPI7BJ5lEcZbQo7hDmLTC0+5r/w+wgJQEkKp+WbYoD
         MbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139208; x=1796744008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=pmmPxk6NdFBqVfuJbygpn2o1hnV6duAdgunBMw3Sw5Aa/Aep48FBna9r5hg9VghLdA
         ftYOeG+RS8L+Oed0PIQTcCiFTugS10y+7TtsFSNochPXnD0RSVLrT/9LKS4CbeLWo8PU
         swMhfHMD3agfmqoMz89ie3j7u2rFA/5ik0zQsW+0SZSIiPol7TcKrWsL1RhCrJz6hOaJ
         qLy4hdv66Wk1Aa3VAQuzDXAfPtI/aKyhljPOAiL3V+J4vH3Mm444ngipG6tS3R7EifB4
         EoRfOVkxEs0rlRDtNgmt60ymMlmQDsYXoP4APkzf5FXwIJEwIlYVs04cwuBPc7cgxxb/
         Md9w==
X-Gm-Message-State: APuU4Z+Uk1pc0I4jTbcV+ljRleVr/8wK5VyqGujwDk2EF4MEu44h/cFJ
	XGo7BBTViC9lh22VZc1u+hgs2sIZ1oAYOFWxQXx44mhWFX5lZHdGcAShhr+lhVi42VX9k/O74cT
	lyPn+rpTIcE9xNplldcSeefy8g5f5w/CoBFdPhPy+m9KtT+7KcuRMwBZPHdJc+U23KWcn1Hi0H4
	0USQ==
X-Gm-Gg: AZFdTZfdU9uxeSeGKGM3ScV2QPlVbORMyTBrfXzJCBiun7l15Dm5RpygiYrjy0OY4gN
	XL/B9Xl5kGoNZhfwwXEjY7WnoTQGGv73ADeJ18Tgir/mUOuzZ7HYqLdoSDIOitwBzfmEeI3zoAE
	Y4xuyY4stxdX+yDif8Kl/CjTwA7F18cJCGCFhyI7pJROhbRgwMS5ASIwbTPR78d7cRKFyLXP5PY
	HIHpAnIUmUMwr+rG49s9bSb8IaXjgpJVzb69RUAfFFG1P7mddbkK0527bX2j7YXXPpmDhiJ8RJs
	bKJenpEcf29IlZFiiEt7sgj22qrWdEBfR6+ZrqYwjiN4y/6ddda+Z74Cgmav1BxXi+DpDge65X8
	PfvtmsCbPxPvUJh0IV+pJK6RrhFMEaUSNWAFV4qqBMyqgzsRS18xHD8obnSI3bxeK1UUH9NJWt+
	w22Aw+
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810290eec.7.1796139207307;
        Tue, 01 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810245eec.7.1796139206620;
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:43 +0530
Subject: [PATCH v5 13/21] arm64: dts: qcom: sm8550: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-13-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1155;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=fW1xWJ4X6yPDFZqXWkIcoQtyceU7eS8fGCbg0j1UR4A=;
 b=L5SR48oMOnxRA7m5AZLmRPjHjzmQkuwIgKhTP/FAv89zmZ6sLy4qtpbIxfLCyrRm88yY6znkv
 ltopNyadausCKeNwJfGq2eSUA4rltKm4tRZeUBjR6i9loWdinwrAn+H
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: eQRYjrDoB9vmAc_s8GrQSuePTuBDVg2K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8+jZh1g6sEjb
 Ye5XjKBEsnHRh024+PrKYMtHPPVZFJd4dQkjhvPaeBNo3usJ0HsmDzO0bgAHYOKv0wbckaLMV84
 tuVp2Gwv/7NBSD+bRUk2vOAy6zwYjpCm6+G0SHFZ/MCKOtkV0D8+HbOaVv1G1AZ0HGX0pMWqNhV
 D8KY5Ix3x8l8eV1DnLcveyH5wqaogjmqbTRb2UUAz40AU6drFXeZcd4fCCKillSI6auyUgqENCL
 q+xiIGIeSKB03zVGVfyh5PHOq02c03v/TpNMnHrqsaOYnLq9gwnhOObVD63OaORm9IRg3ZBUqZ5
 z5tTpNPrJnOGDif0mtUtS6ii9JalKSxhXcSVOnYvXrVNEg0J41n6jVtmlyBR1yc+wRioG899Aq+
 /fGJBcini6BzB8CJozvfzDIi99ZN0TcEuEuMHwr23G0/6ib3FFgRUNzB7icgXV9ky4gXC/dU9Bw
 5ZbxTOwHE3DVeJgmHCA==
X-Proofpoint-ORIG-GUID: eQRYjrDoB9vmAc_s8GrQSuePTuBDVg2K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwHFHnix3WI0n
 Lw8xrG0G2UqUTgaxXRiBSj4KrTmKnNPdpvlYW3z4NAF8xpExCbuX4QKeYhUi04le/5CU/Vbpqej
 1v0iiBX36kzpZT/SqsMpK7+2Dv7USWE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8c8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=JoDS-ckYLr40ggPBIxEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073328_708740_AC7AE6B2 
X-CRM114-Status: GOOD (  13.11  )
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

On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 98deb7198ff8..88175f084598 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3073,6 +3073,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1


