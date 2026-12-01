Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1EA606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJBOlC2N;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpG2kc3X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=iJBOlC2NPxPsS6
	rSQ30q8Ofmf98EP+BH4eh7YwPN3UV14iT3QkcUJf+F0RWbSIEEG44NDcs48knHQ91cSdGXRb6AVV0
	MgwxkEqJGRH44TcU6/uDXWEtFdCKGn69U8azpg7J1X4Zxrd/E8hQMWt7au4fIraD5ciIk6L2dop2B
	Xhy7mnfsrGP2da6zTlzMvYUEefstO9QBSIjWFk9Iug7+SaJq8K2l0DUWf59MhRwq2mzVDDOk0jwLf
	IDE8rfa0V1OlMFH0NYvO85eNXCvYGop+1Tk9swwLiMmo2hrpYE9pfm8lTWK9+rAuZI4VkOtT4M34o
	KM/Eaxp7aFV50bc1KC2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrF-00000008Zti-1uLT;
	Tue, 01 Dec 2026 15:33:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPr7-00000008Zmq-48fh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:27 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6eOr2347298
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=Yt6uAlfBbclejbaD
	5U5qJI4wgWiDiIOSm154UaRdp4WX7dL7YcIGeW+1c9cy0VFj8ti+Md5ZuY9xwi/X
	3bHU1Z+NNzWVMwIHsFAJdJ/hjU9WanwZOQC9Nw3tWzk4xaVCy//+X9BghsGeg6HM
	/mnL30rU+yVw5suvNCKNiF+GwKqG2n7tdpVCzxGBcCJ73+tCUCmsy9v65cJXXqEG
	v8eJMwxCVSKkcP0jrDwH8iAl9acgnLf3Y6qZD/hmHnmBU/sVDHecp91zm7RkXM91
	maLoJxEOhWA87VCZYxFH4mf4ULqVAjtr+ZoYLipSI7sfQ0auFWwXNfYiTZ84kZqP
	cUtGsw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4dh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882978eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139201; x=1796744001; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=WpG2kc3XwE+5vqXAwkakHhDrsJnzWY5UQxLFfryEElGglIzk5AWbMaY7mrg3gyXaR5
         0W2krg2bkDCkTBO/ZCEw5+6C7vSBTecUIiJfYhXLg0igLH9VB5bKiGKWI/7eEgodP3to
         580om9Gus8cv3eD/PvJQF21PK57zU46HPRvEF7TkKr8iHwD/kBDFOCR9FO1l7H4lJPgE
         AKBIqYYZKTc8wsTnwwMN0lMyNIjfugoSNHz86i4rk1ItY7yFhyTKd6sHJF3MIlxGXhka
         Y9M8NuKIdLnNtHHrV/DMWNO6wb9KP02WXLVgUIJ9gzxajd3TFS4Z5THC+2semv00wRn0
         FpYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139201; x=1796744001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=A3iyS6eU1MSCmfwguHVwZtgYeBypios27J0Ag8GFNj3Wa6cMI+3/8KMf4JSoH6KA+E
         l3C7axD7ULal3yP9OcmJ7lPb8n3yPRu2MplxQoTek98ChghM8MzdyFGlkN/SorEuN0Ex
         u5QyuTXh4DKOG01zPsyeNk/Ye8+OonNIHU8HkPL1YSsQg0Bot39CeaT+2HVyebPmSXcs
         JoOYr6tQdGqbeG+8l8Y8I65nhHEkHrUzQknasKA2nF6SZys+Ti2wcLAWkihiFp7c8maC
         hUwawJYazRYvodT/HfDJZ9c6JGFWagubNZuChl46K0Yauk2v82Ko5b6oQlke9P5G9Doi
         Rv4g==
X-Gm-Message-State: APuU4Z/Y6E57GXlBYNG4UxSs1r6d9T5NW7U/fB0gSnQvPDx9gigEm54z
	rThtpeoFqYpCeXSZlWTqXMkaCMLFx4DqWm+YN+0bVbPPif6scINBK6xL2Lt1rUH65ZPxavN3r7t
	DjU4rH39hgHHXgN0T+KpNHdkq4EHrHe0b5sivIc/uPeu+gNt9Aoz9Gtm+kXEo3RKhP0KQHq5lMs
	2bEw==
X-Gm-Gg: AZFdTZftOR7Pv29i1849uQMF+1OACwRXOIg+QQWbdKWgKd/MjgLZ2hUUG78ml9Q3R5h
	N0T9qdYKtLHrjScMVlYTI9SYKCZNWEP9I8IPRzfy9J0F6Z97lpDwg3M7p83lWkTGpYLEp00IEX1
	yqsjbMUCurSOJyg+u/WodF9jyG450+hLz5jlmFOgo87ooohUt7xYVu9wXz9BZmGgWBPYoab+c2F
	hY51A81vi7ojM0/eWrSx8o2fASjffb4iTZCYn7UCzNjbZfnIr/TGCxZ85jLOskCeenfcNvFaKc0
	3wHePiT1DrsuvFVVVmUzQ2OKxh4Qq2MMywD52FwbqCE++lIvLkYziLv/umQFmqAGe6UE8niapMn
	+72TeMxOxrM8jODa19nQQo70nI16LhX4RXre5a2u8PH//8IoPEpBnDbpnMqSFlB+AL2/LGHVr8D
	j98/9w
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528889eec.14.1796139200786;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528859eec.14.1796139200170;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:19 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:42 +0530
Subject: [PATCH v5 12/21] arm64: dts: qcom: sm8450: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-12-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1160;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+WRYxc+6EkGOgAYxMa4V8qcIFDHlHQNmK3ntCNNeI9U=;
 b=GA4Nl8++lUGz0+ECswr5WDxHvxhI58RaN9zVnGc9+tpnXxduBdcQ+oKPDtKPNTUiZyII0iYpG
 vEaLL+kh2amCRJMPEcByJxm72ORREgKEnTfOphAXGfXQ87CpWGTyOy3
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: SRFirGEa3tePBOi64xLaB-z1RO168yeF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+DXbzJVERIil
 QPeXC0hGn7ItmXaHKWS9boQDh+lPknS31hrb+329INq/lSnDDvwZbFm9RK218fuVeXkZnNsS6xr
 f4wO+SHBKhgF7N0f10nua1+zrmTQqSaoEL96qdq735S0uExmR7pfMHteZFsXz2xBZagQHI5wmCC
 api0QO5++Z2bXGz4Mtnvzks8zTGaz/rrDGcjlEuLb2GMKFUaHtNRR/mlv2KeejGU0OhxfzXhj0G
 y5rgEHTPmRQzuqSega03HVb8gsJ53366yDqJmcNZPQV4jk49w9xE/65fa8E0Hktimhesh/Qf0Wv
 cudx57AA5EwvN414HtyiHbRnJvKbDVDnVQ3uaHTWuf+KC7zGJOa1cUL0Qj1rVGzIKpxLLCIq2MP
 keqhKwuz2RntpUpqzo6rIBem+/SBUk7bp+P6SpMfz/s2Z71g0jOQjSUwJN1sR2X4qu9TBUlwgvs
 GL+jQI6sRqwtrhHf4WQ==
X-Proofpoint-ORIG-GUID: SRFirGEa3tePBOi64xLaB-z1RO168yeF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzN5aWDC9Ut7w
 gvs6UW2tKcnIagPQhn/6fONfR9VTjvaWZyWZeTTg5d34EcFlYjbGUsRc8mxTrvRv5yIDyHvWp3Q
 NyyO33MQBuYWc1MP6ee7jwzuALpE1PE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8c1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=fzENmhSgVi5qTvzIpAsA:9 a=QEXdDO2ut3YA:10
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
X-CRM114-CacheID: sfid-20261201_073324_801847_C15FA97E 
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

On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 8f84668169fd..f7dab346cc70 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -2619,6 +2619,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1


