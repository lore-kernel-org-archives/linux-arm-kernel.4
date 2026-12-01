Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CA6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NI2s6Qhu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L06i2+iF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NI2s6Qhu/AP1bY
	hKbPMGpdwG4ZUjPGjdFsaewPRu2UUY36eAR9Y76NVyM2Wwp/Fc0sl3QXqfbGgwOVEJB4hlVL86BPM
	bmPa/A7cDmtdyf2/Rvjo5oQZKRg8eYLM4ty02qxetKoJEoXVxY+aQUXFw/m6dYP6J/vwh/WrG9djv
	zRSkZSDqDBgZYsvLL3ZyH2FH4LHonRHGnX/Jmm9kQUc3+k9W88dZreeGXMhtTca9PIOTM3HVRfORE
	bA/lswdnCkFflPd4L6Q1A4jjXe0kybDkCGWFq+/O9ic/yuJfslppDeLIaRvOi8HRvsMcephpf6wn7
	ovIK7P6WeUMGZLgVXqOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrk-00000008aKi-2RlQ;
	Tue, 01 Dec 2026 15:34:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrY-00000008aCZ-3x6Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:58 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F88xQ2103068
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NU0r9RA+KS8MuYVc
	LVvx9ffRNpd2ii/aF32NZX35QvC11tLhbJY4jpHrQ5m9XwgyUkAhhlLofDx6/s2x
	PydRGzW7qf4ozMLt4aPz+C8QWnqf6+yZXd+QTL9M8PQCQB+08LZGdV6NWiOTEbNT
	/lGZRBUdr6fNHSeJ/kKfx5QtCT6WfsNA2bNDDLKUPns1zQcbkN3QMFUY6CLe80G5
	S8TFZnL9tqDCDuzhajPgeeVfdd9LtaHqWV8xcF20zWWb/TaiWW70ViKe0frS9eLH
	J7jEKJxbz3Skbl+Wu7Eix3p+f9zsDrQ5aCUqTGYaWaNypgBkD4qmh5XEddu5Vm5Q
	ogXjhQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tj18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so7284374eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139227; x=1796744027; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=L06i2+iFdrNG3pf6m80QewW55dF6FzEidR8EjK/86yrTMzeG60v7Mk0KEJY/w38QJz
         jbtJOI6KEFc9KWUDqsAp5441ZlrrIzMAfpzYUuiCzwJH6mATLdcC3LDOSI9kRgwIM/uu
         dNkL/HA82jmZRuHy4xS+Vrp3BCfqtODLerb0ziHI6meSL8wwYK0P30D1Z1ZtBfvFe/cO
         kH9uGkmhFoxlFC0mndriSezrdh2H/NWeFhm4bjvWeBgSX2mLOJp21wJ1c4JZA7oKG+uS
         fBP9rLnx+JjbNM7sIs0GEJrqbm9FqOf8SwLpFlo8evZO09SHYH5aJEqRLhrCIWVpVidY
         OekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139227; x=1796744027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=IoS1MWTXPqcwt0fNP8Psxjy6L413TxRwN4yViBR64GmEI30B967bZlUCwOymMxIvxj
         ZFnFX7TZFNJy3/zq/Xw2ajnfbj7xhRvhl4Py1Q/UMkc9JzBSh1TH7cypm5nuNtOCqwJr
         UdwkugjRN4MdybqiL4TjbXhfOHqB6w8Gbpz65Cd0ODjwf9HSL8WMTehqhJlDkdtaWSNs
         14UmD6UdRbWZOlW2eP19Bcv0/QLpvzPJem7nHCTZng0M8Q1IS8OWxEB0fXCoJo2Wj3Js
         sOCj7uMgTot1Jsl4mSGMVTA1dXjtBk1UkmdpARa7YZe8lW0Oyi/U6U+lkNjVm3Gwo6oA
         QGGw==
X-Gm-Message-State: APuU4Z9C5d923DwUGdKkBVJ/bNTcBNG8p94qlx1DzgW9er5lCeigPYFB
	eHnp6zgVgwYnry4l9AmJjKPzPQHz9oEtBzO22WIRXZ8ZkBxTZi8aTGmBlgmskpayGcKXHGXC0EZ
	aYwufLJ9Jffy9DH2sbMeZoAdhIJk0HaWfMNocisLn/gCnmEw524/z3vOruhthu9u6d/YfSCt+dt
	VMSQ==
X-Gm-Gg: AZFdTZcgR3CusW1f1WCOcglZIDHHTc4IyLEdQ/JB1KMBabozASQSTBgikY4Y+ttjRup
	DSypwpbG53a99AX4qSEH1OOeIrS9sBhcigXpKVonBgsCy0Od34kWw771SfcCwLKpgdmoukSJE62
	yBMF91tjgQe+dkXa9VdBxBD6O5QRDRYQEYyOJbeLfxXKj/NV04MYe7TdhHJOlIsazKMBvVAwycs
	k0Ba20DyzDMr7It9ULC1fub8beQUL23EEpWWluSSwNYWcs6qkoNJPYI29vLTMHC8FDUZnlCxdf/
	P10MtsnGOpSUDm18jjW+TSOcYowDuOi/pvcCMgV9NJCONW39yiMuESLWTh2U1o6S15y8zpRkvp2
	MJDwQWerHy58cy6NiYUunWFX10RHI5z+22SvRxogc32zWlDGlYM7UmZAOX6/RRloJ0nNGujXWzp
	ESOdVI
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862628eec.37.1796139226725;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862590eec.37.1796139226171;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:45 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:46 +0530
Subject: [PATCH v5 16/21] arm64: dts: qcom: kaanapali: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-16-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1200;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=jNVcJkR2usr8FPA9I+RxLzPLOvphenty9BLbgp1mGVA=;
 b=xP+AtDtJsHoeD9yAM95+L0hsEk4iTT+Vvy87pweocMiV+6iVJBorAnx6CYSq48r8+5jaYVqTS
 3+vnKWa7G4+AUh/eNLWS1D/1T/kvSiYo7j/qkPzhBAzhXtKtVD9U08J
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6cF/znbD1HJ/
 t9GKDzjTzgRk2jkbVif7xJAd2EOYmd6OptVwqTANTt/l1m+QyLAJkIgZAg+4BBIXRALafwFY4T8
 emo5iNM7wGbl19/idLR+kf5Mr/SPaDn+lD9BOM3WnQS1v1Lnd2cIAAWSTHx6MkLN4E9c5GgvHV7
 VXOmi1XFgQz2pnW/9gYCAwOkMyM+Dx5vnKbpV40O7vmND1Tc+gl3DB0FYsmi3fdxXRhYuKSq5Gc
 FfY00u93ZEMXbn4Fm/pXY3QXjDX2Ya5/+L9k0zC97ggKizCreoSbCBKJr8uZbLI6bY3AEk8q4Uh
 vwi6En6SWkRLkKPIhcJO/0vtvzlZBLO5ocQ5oOU1w8MMR5nZndgL2GQB10NDx6THVEb3Qct5n2e
 wQl5gWn3LgUJy9vmTKRYr9uF4mwQRy6/XuyHUXIIfj7G6mzHTbPcVlPShI6uThtkAgy20DniuYN
 efiaE61uH8K9KKQlSGQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee8db cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=iVAGZxyPhfMzDMBdamgA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9+05F/iPkCC4
 +lk3wAcR/jbU+bXqAzP4i83/f+Fsh6h7maOScLiNqW7JLVBpXPo9IFDFhpRkM9shAT2nlCcXMPk
 s1FbBp9PNMy/K0cf/d6HgJJkeVzd9ZQ=
X-Proofpoint-GUID: Q4e9IfvseiVy78w_nLScUd2o_N668Yj0
X-Proofpoint-ORIG-GUID: Q4e9IfvseiVy78w_nLScUd2o_N668Yj0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073350_644828_D9143F72 
X-CRM114-Status: GOOD (  12.65  )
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

On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..994be9006c13 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2997,6 +2997,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_adsp: remoteproc@6800000 {

-- 
2.34.1


