Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01887606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EdHIIC1v;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+ecwKxP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=; b=EdHIIC1v2GR71z
	xt40tfjtAi8iNFNgLdJACGpxYVx8DGL/Ar/MIoaCnyHOHrPMecd0barbQOkSqJ0Mz6W5K1pg701/A
	OlP/YqGoJorT2xX/vKdT1bxfT0GQmZIhMtDJayKquUgYy92F+e8CleVPVI2/GQplHMNU0kE2E+Cr2
	vXkywsX75zyP4jmXsDL9jy0ry3TARWjNBdJ9EX3OlttI2bjiPx32mObIsvtJLXj9ejXoYQK3XofUQ
	z8pyJHewGrSEsXohWasr71i5jKymfdFB8Ro6n3LBPxuQR0d8jKzLWT/GwhRrHatjhFW+41V3TB8io
	FK2ze1Afyrsyo7weUKdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqi-00000008ZQz-3efx;
	Tue, 01 Dec 2026 15:32:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqZ-00000008ZI2-0wRZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:55 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6orw1575287
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=; b=cQ0AOCy5nj412Qh6
	R4XZdduuWYUJLiVa5IBcOOPIFOFJy2p99qc3OOtPHZ6eJhSWgZ8MAxev9GbBP9Ty
	wsm2MvdQavOdg718xZ88Wb03i8IL1Y/slLKpsBwf7wA3eaLjyozzbELloo4XfwH5
	huSCPC8nYJoKQi6z1I7YQOWxMnCGFGPow1uqTOvgZsfey64AUs500PeSYOyTCkc6
	AF3XUg74XXat0Tcosx2wUqbr/eulp9ghmVE82R4yzJZHbHGL4iMnOSP8VsdoiVBr
	ox6ftYm0UicDr3DE71j9TsbLMDhQHVJIeZjRHSJcW4uLAfhpr6O4HgJJB6zltxDs
	DFpVZQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2244h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so17342826eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139165; x=1796743965; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=M+ecwKxP1huFE2A6zemea4yzizWQmS3V6I/tEIDSeTKpBsw3gm91DRbQvPYHC28nwY
         29PFoYDaZbM1ofp9rIxLgH++5TUmF6Af9CGR7LDTzvpwFafpGJbwH7sprB1nA4voj6iL
         L4JfEngELZfc+fEoUj/1XnGF9cAYXBvKk2oSx3u93VCDTY4zcSwzWfpwJrKhamB3tURD
         0jO4kO+RtnE8GeM4gYD+CT0PZZ0qsQDT51l+FZHyzAMzM6fJ64mhQIthzFSAh0ywL26u
         AD9yYjj6oG3CiYNFIQDXcc2A8zBDk8eUBzUlr7RW438d4l8lysnN8TC6QRIZFhtPMc7i
         +HcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139165; x=1796743965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=TG+spyZdfFMNDFN4JmxbrUxk8k6zYiyWnZ/Yc9tKg62RlZVzP/QTlYDoUDBnBnHylg
         JeH2CEJ/YQ75Qb09PvjE5WA8v/cq4LWhH/PQXtfYA4SVkd1ERhXabOsQieXCtc3DTITR
         tg9VuvpaL7Fmnnd/ORGrOBX5dk22uMFYFytn3RQaeh55ivZcagxgaKGmeHpBM+aL0Fgw
         QaqCCqfvnfWkJZiWEVxVbkrN3jrzkwTpDlSRiMt4KIwq5yK6XnfJe/+h89f3vbZ8eEo2
         LBi90BOikzwWx561nx4bZUSxE4Xr/OZ7Rezs5CoQaze/Sr860IelRDSN07jygpPptY/1
         TFbg==
X-Gm-Message-State: APuU4Z+QIccXnJ05JEkPWCB4QuAorGm5KQINP+kiOVoUXyXrPieydZxW
	pSPdYa/FHg6PK4jkDXpbb8I+O13TJnA68foNFfLxOax74Q+LsiDiIwAOcuSKLTEIA2OpRClS64k
	pm5A9GwfO8FrtcM4dj0AORzkSf1i6ODirUQYasOS9huir0Qa7HxwO+PmptYd0dY7I5ejF1XP2at
	x3qA==
X-Gm-Gg: AZFdTZduNm+P0oz2fI0z4QKEjlQaK5dWrAX4WHzf7jUnRHd1JKFhw4b+OBIW8/nMYNx
	hNv6qpO38Ly/ne7iZ0fSmRdvnN3Ahqk3LNjQ6Wtw4rSyiSbsNkilZOUBx0HA+LlP0PqEmdjervj
	TP/6P1pSX1N80Hdemqi2D2ZiIEIzAunIc5AV9RCuuKwPNNiKJ2LCKCkQkQ4zXP/0zvui1RqO+Co
	0BV79WcnjWrVydvlP0tBDDwYgOBy9yPeV3xDKZ+rht1e7//6sbAxY/UTPiwbNQmQ6nBepiMkxIV
	Jfh0TGdq/LsAhIT3i6+NPmnwO41mGViB46MSFN+B0flkuLnYresKTZhi9KgfJXkKQFN5v7i4yFd
	wQ3dHYIHtwVTagZ115X/2GJSXNnRgBqAAISgGwP7TLEUtEr94PB2R1zpTzPiJbaur48NhjRNZf5
	oKXhRZ
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134568eec.7.1796139165021;
        Tue, 01 Dec 2026 07:32:45 -0800 (PST)
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134531eec.7.1796139164262;
        Tue, 01 Dec 2026 07:32:44 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:43 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:37 +0530
Subject: [PATCH v5 07/21] arm64: dts: qcom: sm8150: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-7-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1167;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=w77IgbTiw6OORp2Ed9Lik8l7Q71GzmoIkItp1EOPtYg=;
 b=mabNM39gMjwO+6O7SWSsSg14Hi3Ek+c8heD7y/+7UMCoLe0rmj54Gd0CrK700fEw/3Jepojvx
 fiGw8RCoBGBCwjPPO9thJFhQR8NuMk6hnaRXk7g+JF6G9/gu+xDIRJ0
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee89e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2mEde68aHbpXMYUSS8oA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: E70XTIH9UgdmE5d1afafDYqDN20CDryd
X-Proofpoint-ORIG-GUID: E70XTIH9UgdmE5d1afafDYqDN20CDryd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2B3lVXpN+9El
 gmqAG5kKn8ud1ngQXkJU8WP0/mRUenEijPupgyhAPTK9bbj+6O6oFNHIiQzafbodNc26NaE5RPZ
 0nNIdaPXbD81wbxiANM7zCxrKLHLGi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0GEQopftMpCR
 09h0vlTlyMD2QxXQG4UHtUSJNqcGgbrViGvlGp7Id/pnhlkpDenGikDDirj2h2jXK0eDQ7jOEEL
 EHs/I6ZFYZOROyYqPhOxUZFTB8DhjUYkT4YKm1inIRfBmyaWWncYzRX9WyrBSGBt/eIwPpBtmrS
 Zp44/p1m5QT8N8Q8W6dlpU+qQ8uctG83TPUYRYkA1zSmU75WlCOn1CANE6PQgbe/T67CsIEfFbD
 dzjnfBUcxD1pMCqDnq2zG00CYFnkH/JEoqAFLQjRfnLr55T0/eemnyrU06zhlLzjcFAz8jk4wL9
 Jub2Qfs2CcyCKwenOivawCZ1bJoajNL51q7i+uje6VbuvKjo8/VKLQnmzooFt+yCZp4jTK8TFPK
 dnnJaua6RUyJ77v0i7gqYFmulDP5AiyGub8nZ1Q1WK+L8KKDtESMTsXfRfPw2oslSEn+w8gnoJH
 yPj59aEUx1CRnpQuq9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073247_421792_225A9933 
X-CRM114-Status: GOOD (  13.18  )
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

On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index b9846b424a93..4b2ff316db72 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -2396,6 +2396,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1


