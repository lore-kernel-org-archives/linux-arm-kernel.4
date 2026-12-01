Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7352E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rJcQ/UOH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JnpF0HxC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ai9OeJPu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=rJcQ/UOH99Tsn9
	ZvKrPgOSl5ZTBR9MC/LQ38iUlmHIdyZk0vY400H+k1WfdNHg9NM9f/VnVB8iqSUtG4lu4XA6Fyfyd
	M6evaw7vuU7uoGnqbeJo8vyXA2HLh54Jkq+ViKJeLFVaScGGqSaNM26ccx4MSPJXjm1VobmwLOSyR
	rysbjpqWpkZqg54F5XBj1Whev31Zqg6LQo2YbLiqBnJkatYjLefLa51h7hcca8O5kvlrhLp+z+SFf
	EDPfTkj90TKoQmrzTHBqtltlCzUl7HJnmiNCkIz/ETUCd4TuzPAAk+eYZ697OhK4NUJktkslN86Wl
	lC6VWz5rtkzXRUbMcEzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrq-00000008aO4-3U3B;
	Tue, 01 Dec 2026 15:34:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrl-00000008aKe-0RU1
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 15:34:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=JnpF0HxCYymfXX797P6Y6OZ6YK
	m8gR8DVI57fFOkVpT2BvtQNSq3EErZQmecVU3V+DNu+QxPCRgKyxEYzJaHYtCeaq3LfoaLbGNYBiE
	ZNxNz0QsAuKDiO+wCXkPv+bAoX87FL3lABNKT8YdqalREFLzxGGq8K72MLVprVXrycWhm12gEckYt
	4cgKKBm1jon2banuK73o2XerrZ039VqW7RhThWcOZcJbI/tuXECLQTpw+7NMGvaV99uslcYBC1JQL
	VVH2hY60t3NpyNkmDVE0hF3H/nN+jlrKKTqNFM6sL9Xowx8kk89Z3y0PWrl6W7sTlot5tfe0XuPXw
	X7hWyWsg==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrf-0000000BBx4-2ttl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:57 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7MYM3650082
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=Me9wcm7zzAFMbV+D
	NRIVpfVx24FEzn9X9Z9VTGXnGG1hZwWm747fqhYwsf6yIiyFmc9z9JDujwSx7fcb
	KwraPvMyZSseNLOX0Qd+Pd69pX9xLncIBr+ZsY/bbrmCg+TbBM0Ocv9SZIeEbRxC
	j+323Zk0tvB5cRd8N/m4sghwD306ylDT0JCJjZ7O+NeYYT7sKqJPBUPkg1+nrFlh
	xpo4WXvv+B3MfmnZiquROvTepcfUj96KjBhsa/tKFy2u51cZBGh0bOlJ1cqAg9jA
	J0pSn92qZ4YmVEY9+wOoMpUcynMdTWKpzBUvyz2ZjCDQeyC2ziyK5SZVC1Lqz8ad
	zpo6sw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1htx1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so11470145eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139221; x=1796744021; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=ai9OeJPuB8gcDQxkOJHJg8SUeXtOZqpG+C98sVglyPtIJJs+vj4cDPsBPDo/v29q2p
         i7z9KRP9SJKOWrG0BHgyc0kLIdiEsfoz9EZntLovcWml7G0qW8nJ2BzOtv7SXL6tIbuT
         w6jVzLxNcOh5nAdGn4BQcXXwq8mLq8NJT7VLvWSHRvO+4U3zFgRZmUiqoK/kuX5UKB6u
         TbVOM1+hs62hvBqLE1AW0QG1mQCf+CaUrHid3MrWoKG0tH0ZTI8fwcc9aYY9xUjDXsQw
         6rA401Z+rc9dRMPjsnFNJaBnWBRrgu+P7gloRcRyC10q15gEcnlhxGVf1emUrYQsUew7
         dz1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139221; x=1796744021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=0KY2MywgL3tKorofc2jNbFKxNbEntMK3uu3ewHwSdRAb0y4CxP4I4debCRyRahtMHq
         ILQKV7Z0VxDTCdCRyUOqqa2eI/uqzWCI5l9VSjT7SckTBkAuH2CaQSn8WjOMXWH9wO4m
         6ymHeZXMe/A0hXa4g5gDgQhFX+iFOplbx4GnJrnTFVmsGnxzNCBVbMeV1Zryg2ytAgTw
         M0AOFSdgKx4+TaDl/XJt/7XkltMJMLdnWAK5b1bKWxlSDzIjzER/Q2fdP4r1oojjjwqY
         OO8W7Xgpo2Uc0VRfZLbufbjmYWBGC3DwjWJcxPtupE9Zvn8cN9Ad1VVBtbFDLMnEBi6m
         lrrw==
X-Gm-Message-State: APuU4Z8NNAFyrFA+D7uDcr+9q8GYfJwxQxceFjrTVafccJ+ghj7A5f4+
	m+TctehtrB5bKGM0oeamkI49elIrw9JGfoVkc6cYu1SMrEYrvI4pyDWQ+85bIy2eoP76fujNIX2
	u43O6o5bO6a3aU2s78qcS+/iRM1NPqGFrC3nbuzs0jKC6qIhQW/ve9zPulu44FB9qRms3DeHmRn
	LjJQ==
X-Gm-Gg: AZFdTZeutU//Ma5QA/kYJxPbRHO2Cm97ZSR4EAjknAxfg5hGHQfQwxZphJLiBTmUH2g
	vgm7lVGodNw6TmBB3pcqXaRsevooB5RMyKhZXT1dZz17FAciCntranplLK0zwpe/LRHUvRxPFxN
	4REfGlbSQyUVa8DU5OJm5HdiYMZ7xmhPwuYkcfXBU3TiSZqVligJf6joyIm041tiP+bkgqnQXZ7
	OffBUv6CYTRHmxq+4/RAy7dm1ulkSUQYHT+aOt6ovca9An7tahwYPttfkfkJ2831MMKZfmAIc2U
	cuu13Bbu433Y0q6xdpZz6FYrBn9UzV0ubqh4B/ni6ewB5qvB8Yj3CBmgnHjI8aovgCfxgZH46ll
	DW0KkTFlPRheqjGXbSnHqIOesdtJGXxxO+bN2jVegxaV/v2vwUgrYtKDUAKMkpLEB/lD0tS4V9S
	+FXcua
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616286eec.35.1796139221099;
        Tue, 01 Dec 2026 07:33:41 -0800 (PST)
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616174eec.35.1796139219531;
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:45 +0530
Subject: [PATCH v5 15/21] arm64: dts: qcom: hamoa: Add GEM_NOC interconnect
 for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-15-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1163;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=VIQW3PJe2+yQkwjAtWtzgm0NEMFUtYJKB2rrTARAoPs=;
 b=8V7hK21Hlp3R6cC4eM/AD8Z5r143tPJSPoht0U5BzCnAUAsYxqL+296H7JvjK1BzKByzS1nKu
 toeGIyr23HUBEhJv/D4XxxmbIG4kJj1ypJQI1P6Z7NGjEwMsewz0PXd
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: oAQ-ZReCOm1i_bQTDuJ4Vex00kxyDyRN
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee8da cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=WAcSZy-hVgrt5OVmuNwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4RYaJaQ+AzPM
 MNIjVoFMe4C04gY5AQXhpAJAHAQEyp7ZceTqcZA8uycfJgwou/3T0MMekD5IsFukyDNJTP+oun7
 +kXpKvszTdrR22+zIgu4dDNstQQlmkY=
X-Proofpoint-GUID: oAQ-ZReCOm1i_bQTDuJ4Vex00kxyDyRN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXw87kuzSeAJnu
 bWipXfMJ7htZlzleFnbC4BGRQulSayNAsFj9EBJ1nV2cL7VTh7fK6cQjjsc50iRbc6iF0XOJc5n
 MXcaUgEDEqhyp6UAsp1B02LQIvnR3Iv+zA6i4sfKDwAQyZejKNiRaOCMP2rpRWOrHlZA54FEzyb
 XgNJYgEzLgwJzZlIdEterTRqX2a0eanLYt4PNXAyZP6IWol8hnxn5wpL+nNKn0KKcg2Q9ZOuB1P
 oJWTLmfiuwealPNbuZuEGQbepSAPK3lo4Hi0uEkuDl9Yfq22VsYZ5rAnldrUxZMviGCNwR0xVGq
 n2FCUyptRicgM5KGXwGaLfRm7Q9OttUvQjn0xLXuPA9Mtc9iM1foIhFFyJZGFBPc/UOxM2oo49s
 fhc2JEGDHN2nQA0zZvss+X2C9mIcXC/vn26QjaohMMO4FOVFVp8USokyLxAI2Km1eb2LZu4vgRD
 okX9zqSoY9TepH+2K9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153356_272224_7B3F4C45 
X-CRM114-Status: GOOD (  14.53  )
X-Spam-Score: -0.9 (/)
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

On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..f5b720d73a4e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -4289,6 +4289,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gem_noc: interconnect@26400000 {

-- 
2.34.1


