Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4572606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hfjw1pCy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRZpcrcZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=Hfjw1pCyWS6a8j
	07BK3EdQiwRonhP1K44wp/9siNTQ9D6a0Rb1lNqwo8/IazBsnINSLwyq8wswwopimDNtTZ6qs/qAL
	fAeHWzJRDq2CUhFGAiLQJPoO7GFpOb0WQf6o8BcAFNh8UuT7yikytvDVDTsw1UogZj08WR8Wi2qvV
	HpQEH9VXV7XJaYCbZEZs6VTo+i8JmU8tNMYstiJO+3UwQTU3KpHCrdlwhr6nAhEnjc6u1V84R6L6Y
	0QyggNise+McKlqLEZ4Mz0sPd+yVCMht2r689d6v3PGv/cGuQngqiqToH8MGT6xKiqivD5hUpTdtj
	xAu4SnhZroz/oePZEiHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPr1-00000008Zio-3cq7;
	Tue, 01 Dec 2026 15:33:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqu-00000008ZbH-35W8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:14 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lP81996731
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=RGNB+EAIrRs3qkbq
	WSTC3vZFWKoln88MXTTqFhiJr6CHvK+8jxuJ+kbG/9tyQI/wqKvYNxp+0n4TlHAQ
	JS4DVgopFMFyavYuHWI2qx+eHGgChJJQWVamvX8jca+2EurLeXerMoQT8Fd7cmxj
	A04Xp7kvf4DglGMor/fAOkRiGAVjYEH8NGNqQZHdBPxTNvFvFS0oT5D/NrAs1Er3
	zLb859UHv7M4p5ymk3Xnu9irQDwprjNp/tvYKOv0kFF9Ptlkc0stQvCpsE8iMiAD
	gSFzr8Izkfc1cOZKtCGZ6FMfGsTaOTWo9bzlO9w0PnlWS/rLlGdzsExxXWpXTndG
	GnI8ww==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm03p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882687eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139188; x=1796743988; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=DRZpcrcZevm9dIEAo3gweKOnT1hsPp2i6BXDMLItSBtOsi4/64fdUiTnLIozDtN0Hw
         7DAffBqHRkkugBbSls2GxDzILfKIlOK/UripHyA0T812wRpeOSpTbtRZ8bwJ0PJXBB7u
         RP91zIh3XFmTykHu69AiAYJtLFFCCYKIRej2rTU4gEZ65bNTSxY/4XTe6hFwiGSu7DUO
         4QieTUaCrCmEpELG5WFMw280ztbS7+7oMwGhf5bDnCBibEdDjIaYX1v3pX6Gc7LM4lPr
         OhJJ1iqGmwGcs6eqk0+6MA1yaJ+/n+/pEAE1HLJmCpYkSyjFlQxEpatJNLZwusi8N4Ca
         5Zyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139188; x=1796743988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=UpmDLqxC5eCoXQPlrjmH0Ka+2ugDqEM/O3ufvHkK3TQvPj0o09IkPvOKoWjkTBsUdz
         yDMBw/eXdD3iy8rQBrYEbecQq6H6McsBrxa29BBVRuXmSN2CKJ9wkZQCDrb6n872OoLr
         Na4dv3RRz+xqB065Ez71+jNtOAQJ2iTMl2pVwkZzY/be5+5aDwREvPAfedBOn/Rygddf
         W1E8dym2teGTe50AgA7yisX36ji1PRBcR5rbEERsckHpBi06lZvEcjs3zKyrjmzL5bvu
         EoL9nFyKZQ5YeJGJxfpIN5aOdG6buNVAslgfmEfG9414ZLr628VWE2x0Q6hHMF3Pv2L7
         Ei/Q==
X-Gm-Message-State: APuU4Z9/esHXNhjMjT+tq+uaB1zvcpcTcLGkdJSyrj0wfv63WP/xRV9V
	cSkcngv662nENkTK1aWIEJcUlx/0rw9Gcl2/GIs+Nw0HiBLek/adz2XtLW9HS7Sz4xghtNuxl+D
	3BcTLxhs1NaQCu99hXzQnbRj3JiJfKD5by8yj4a8Oaj/cAUZAoosBmn1msKVhRGOd2fj4sRdyMI
	0LcQ==
X-Gm-Gg: AZFdTZc3q6NJVH8dAn9/nrZK30VtG+Mqi48VKajaJOaQm8GoLuofz5YYqkQCnh+cRSq
	Fp5SGwryFfrU9FEwJjEyrZXK7czXhLrfStFxLSU9al/dgzamYoAu2EXEmC7QUzgAT8n94RHLDQ8
	NfFd/vFMCpedIQ8/qy8DSTSHpLuInEPV9YgByZNuQDbjEs4psyX7yOwMD/M3H5wB6heMELV/SZY
	u6CCLVM6C1xLc8rR7S8nWDoERNRFb7JZ0TKAHL7KlQUILeAg3g8xNcRe1yDFKY2/jLU+cNoQGHA
	rKWiWiv40NcB5uTb95L13YnKrkkkqaO7/eHFJjnVumnS2zdIhTIXjHpkD5NYpcnnQMdSSPsSwDR
	rnEZ915TidedV0YzUCNleki2iYxoXrkUZNujAaXYFo+Y6D928pyv7xB1CK9t/LwNh8x/DDLR8Pt
	+a3Y+0
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029302eec.9.1796139187415;
        Tue, 01 Dec 2026 07:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029256eec.9.1796139186728;
        Tue, 01 Dec 2026 07:33:06 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:03 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:40 +0530
Subject: [PATCH v5 10/21] arm64: dts: qcom: sc8180x: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-10-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1173;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=KCcMjr1u5LE3+jEq63xfrpSFdmElofczmGLFTFvjT8k=;
 b=vwFbzvNQAKWVRaaI9LG9n+K5iyD4Tj3dgIwt6yjrb+IiHF1zUCsXFsNjk2BdA10lzKKqx3cpJ
 iC/c0DWzM19BywDCnCPuQNbbjZh33oKmJQiZuNB3CibKE1GejAxD59U
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8b4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=THzGGTBd8XYxRjXI8TEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8ofrdLi0CnXD
 9RrZHUWF3dH12VtXR8HhQDVEA3nms5Gu1ApwqeUS5UTtvZa13USWVNCkIPzh9VKVTefTqcUU9mc
 F7r78ofTa1yn+473j+kf1+gBkQTojog=
X-Proofpoint-GUID: usL_Us_vy4FcOTHEOE1vfLtj2kcFB1cL
X-Proofpoint-ORIG-GUID: usL_Us_vy4FcOTHEOE1vfLtj2kcFB1cL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1JbumbiZB9qm
 DLAOnzHGC6+ZQ2azYx1URgfPFGcg4C1KfunJ5ZF+xa1pCO9i1dXz6pleuGjsqPsbpSrmn+RTV9F
 7C34mrelgnZMi8jCjxOC2jzzDmknSs1YWWNJDxHxQjmaSU8cwR6kUABfaBdsA98mUOAE2iRWe2/
 q917DY4/062aqzrhpEufCmz6yq+DLbDQXUhLGy9r1vQmkKenLnZlYTwTXMS5flVdwqqyAj/pRuM
 0LeQkxmDTss2KNsx+hLsIJqDazmQHAtkvTXQ5MIqKClxaiDfw6/bg8kV/iqAQzvREtcNf4o+993
 9sVYGO0s0j/+sJTKjEDNPmCLx4buBeiAZmBq5KulZakT/Rfhg1Qz1TDp84H4oyR/aZvyzTa3fEc
 Fy/8VZbmZuErWK7NnrTrRw+ot5blI/TaKEqP5onkV204zNntZVaBpwGrtvJTH+jdv3APjtCXVBE
 zTfOyElTHhn2JpSHy3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073308_954650_38A21149 
X-CRM114-Status: GOOD (  12.95  )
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

On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..acd05eac700c 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2410,6 +2410,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1


