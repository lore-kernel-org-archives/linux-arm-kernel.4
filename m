Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857DD606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNq/weDp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l31PINjX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNA0fqPl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=; b=QNq/weDpTElAHB
	ROcwIxBRecVMcRUV+5rs+j+r4EMmo2+k/Jl8u1islpRuxXqMVtLFRmhD1rJTLuCEmuj1lWfIpWtOx
	C3dcKYkgGUtU6qTq3KyFJNz1VqVcCbRipQPdjRcBKtFSBD5kljN2VjwFcVlEQYZp8OEOyMJ/UIpcq
	TqcS3SfQcvQuqQu24pXW1vt0A1OmyTAmF6fv6/MgMFFYbt9M9Z6LoXp6BAuRRQVPHEvdJdMY8tn1g
	vSVumiAIg+LiZrmGXr9yy7I2MdiHZUeHWoTp3KIMAQEeV8sUpqvAqLztvuX6VCcxp1tSR0BAvVHTQ
	NRW09kv2HSS+yVtgNhHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqO-00000008ZAp-00hr;
	Tue, 01 Dec 2026 15:32:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqC-00000008Z5v-3seS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:34 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oBk1079481
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=; b=l31PINjXrvo+lxQB
	0ouMtVgbZwWMpBSvUPYNyD4w09lNGT4rz/KgRfucXWY7M6CsMTA8W6ZVo/AV1HhV
	HTZ5y0p59VwlPtx78EiHe7TPukmZ5US+x8DZogroV9nQ6EEM9LkkBP1tBoVWYCj+
	6aWFqb66t/iMkv4N0cKfwYIt4Jm77h0LrmH+22DfqH4T6jXm6rtq/RMJGHEllg2o
	qVIn7pjGxMPxx2wDcWsJ9pXI2q2YpBMWVxkY51H+/ZVwIbK16akJlQ0QAZf0HDC1
	GEjYqOEH7u2C9jdA7VEI0qagwB/pABQbTVarX/Vi07xmoiB9wGEDfCrmajCvSOBD
	S5nfNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gn4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so7280412eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139144; x=1796743944; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=FNA0fqPlXcghEAA+4Gq4ERLMrD5yYGUEbgG/Az2mi8Oz/7eQjOzs40haGfQ+V+ibRd
         ygKuy2+TPQOvxDoEtAaiAh13pgr08M7Hr26XJ42eH964RarWJLwhZ7G4hHMjl1d1w1Di
         OTg/Lz87ZlJlpzzgu3hbjkYz/buM91VyJem8JvaVDIM31S92d3ARFNsnwzPJ2fxIt4eS
         7scjcOIu1uiPi0D+6Vnzqi4C65UNu12uFueA7b3+B19dOaACm+aoFolu2YxKjBjrClZ8
         etvwkIKwqMOkRgbAkiVVb/pbhFGQq3abEYyvyBsRnIBZpgK2r9PWRcUw0J3/Lb8ogAoB
         SlUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139144; x=1796743944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+yTjCrABu3ceuDKClulmWfO/vOGovLBFAEZ70ZyZFs=;
        b=rGn9Nlg/NvNkNzaz9N2X5zIUJ1ayINOjSKmw4iB4tlFAV4RKTQSlKBG0SpToR7MUfX
         zHzslxmwVwZgGyD5bx5OmFgw3TnY2kxeE/bsNdf/RBhNX7rPfakP66GDcyKXoWVFrioz
         6gkzCdS3hpoUrPhBbkqJoz3OXBNAnjOR9VobfzMM5LBXqfvY/iG2LhciGHgmJiwJmjZv
         mwzohkRyEkrZf7GCQbifaLFViguDFUTlRIVK26YgkrvIJc25sa5xAT/dDpDZoQBjyKHu
         2UhEIenI5iRoaseL7YQTROpdU4GtQA3+gO4DsqY2fa4IGXUmKWlnUrRZ4qUA2h1Psvl/
         KfGw==
X-Gm-Message-State: APuU4Z8LI/GRhFXaN25V3AmeP7yrIEZjOWghisdG3kDFkr1cKAfcvvJ/
	VJ/6dkaMf+Pf3qqTI9lEcHf0Xr+f4YGQD0TmcgFZ9GPxPCHPNlBftFrbZ88pprK5+sTTFO+Q02X
	FaNa6p5LlO0+atT3U2ASmmFqPH21wTGrwvpunLQyuWS4ZYSutnx/zsQeeD/mp9P3P4Hfoc/iwt9
	SmGw==
X-Gm-Gg: AZFdTZcMHOsaeL7zsmlcL8Br7w46LOk/d9Wr7EPr/IS9efmumYrsBJzxMfOl2GvvXo+
	Qiisw/rxhdevl7vbhgeEAnjrZngdHM/W3Wb3oCq90WJDGtaSPj3/NAeWSQ1Qm6KgHtKsjlbDDS2
	zkgkV3wbqL2pBvmAfoRyjwwH78Uf7DOHb5j8G0LS70DHExmXnuElcv1FGM4Y7eMMPHzVtt4Nodt
	vJEQ2KQrz455tx2zlaqLG2aPwG59rHHZCDMq/xpE00IDLD9LOgS4OKF0keUijQmEREtLUrl69Hy
	EMOhHcQamlBv5fx7XK3HQMFTZP+Kf797TsdJxpzv3ULpw/qYOS2+jo1gCN6A/dwI60ot4PkWegf
	hk64M59pDKTCnjctAQPOrgEtwDvkZb3F3TIKGsOUmF6kd14228JVGon5lUZdzEZHq6IyVSw5HRc
	EyA/J8
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999040eec.24.1796139143801;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
X-Received: by 2002:a05:693c:414f:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-386cf0c8763mr24999007eec.24.1796139143166;
        Tue, 01 Dec 2026 07:32:23 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:22 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:34 +0530
Subject: [PATCH v5 04/21] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-4-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+VSfsHUa4M+hcSSIPwiIITvqJV3UFKf+ur2cPyenzrQ=;
 b=m7cPA+B7NnIizkphO5MF/S65NvCk/xXxAMaD78FUSDEPcOjF67h0iaXfdPRZs/vuOUDrad9z3
 TWfFw/ivsOGAeJXKoltVc8tvmra0eDzxoMKLXAUX+TlLnfctNMihBBt
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: qYS5_eKOW5lSGzzMlwyWZKxFZYmlTw5E
X-Proofpoint-GUID: qYS5_eKOW5lSGzzMlwyWZKxFZYmlTw5E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX97LlZheI1OFD
 pL42ePkyk9xVSRk8qcVRUEu82HrbV/ynQCdrz+mEELdBzdTfGhIC05k+PRDpeZvvdPUtGzdT4BE
 Mna67oRwVsgfHba5NqLTruRh+TICepY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyKd+BTnWT4gt
 YACU90305TZJ253H93XVP1HXvQCPPjEmWAlM6nGMjBnn3anp8pNh/YuQCwZPVwzhawCMX1Z2NmH
 OvdWyRGatkZA9u2deBH8itm0O57Tpu1XNqTfb6NZFC2r9eyVCfM/GnIyUwTWYYgnAykap+aLCPV
 7ocOFJCrzwaVdDwwBCtMQ8gH+K+S28FZxMBVgkW/zovw/10BxjpbOFKHlHpB1LxPIHQnoeJDW5z
 eZr+O/U2OFV49aZO4gu1WcPy38VthOgEvcsfIUP6e30UFUykC/5WYaKXuZLGBhfYgwxIJHMYHYs
 CWb3SmWgkJkRAm21etT/JtuUyk3ILkhy6P3YtFoU+mejaGU+FwKwvMtnzipRPHqumOkM4PsTp1B
 Sd2zmYiyo6O/lt9Sxi3pJBZcYtlB9TZIL6NzEOvZ2RrsiCYofAj9sAEOPnf2BewHKJPI22OyEon
 4oknrtXKxbUad2XudMw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee888 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=l7aLko46fz8fKmaV_eoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073230_861654_E5ED5C42 
X-CRM114-Status: GOOD (  12.67  )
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

On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..18505d60eae5 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -239,6 +239,8 @@ &adreno_smmu {
 		      "gpu_cc_cx_gmu_clk",
 		      "gpu_cc_hub_cx_int_clk",
 		      "gpu_cc_hub_aon_clk";
+	interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 };
 
 &camss {

-- 
2.34.1


