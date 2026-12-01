Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D77606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpJGM5EQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K8GI1cQN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=PpJGM5EQUXvX1/
	C/7MVmsN95fOXbCpRi+J7rpx3j6sJW1I/L5FNznC1xPPgcDSftaowO71VZ2aZryk7yc3SVWtADz20
	HZrj6W3XAdsJCXMvqmGKU6I7bSGvm9t63I7HG6XJ5yGVSZJ3gu4wG6wkX/1s9odr3OQy2LgeJZy5H
	+vKlpKH8m7QmxTBbXZ8HQRJlSB+vMuKtc8TLK6bQDN57m+tILhm+7AaTaRvTPCFblZNGoQV5ZWC+A
	NM16UYnpWKyziOus9KXWlTU7KE6JzqzuN63ksQus2WalZsNDjgicmwEHEjdhTboSm5Apy+Ddygd9F
	ufW4WeCCwOjuK4QTzOqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqY-00000008ZHf-1ipg;
	Tue, 01 Dec 2026 15:32:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqS-00000008ZDd-1gja
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:45 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F88x52103068
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=VtLm8mmd/yZXl8xW
	l+vIXQd1mQl/m7ziMc3VA8ZXv8IjzvOt0K3Dtzm1wltjxa9939AHYtwQJMIoc3ns
	xLbujzZdpSb7vFGfzzmB2DXjBypQKUu02aUEW9PiceeKbilvlG/xWE3TPUJpzxXr
	DrrS84npmm81LtNqiTWl4IJa3wk3Tq34BUgs7ABNY0Xd5MSloYsPIsfokkS0hZpy
	pgmnsecgG5UPv9Fq0XnPlDHWJVOcmdBMmONqBJi/OVrl1aI4gQ++0M3GTWUkPAiL
	WSV9dp4TMu/qMC/O47PgsmvvbKhdTB990a/TYwfJTzUpH3J9n3giqrpOtaKQJ6ce
	yoXRtA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thrp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so17342529eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139158; x=1796743958; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=K8GI1cQNgA9+7TnRfQ1iCzmm4y0XsUEh3AX1ZpbTKIqaGQZWG7OCpS5KLvjTwpktwA
         SQNAB9S6N507+0JuEwBtWPlY2GRcJjwx1nEJCI6HWKj2BwTHlbNpvQt3aRzMJ74KcZ91
         FsO1ig5gUJT5MmO+uFRTh4sphCCJnRdVsoITY+BB1AEfQcaWPbWeuJmBRZF6z1NFgobq
         KhMZ33eVR0IWqv8ahgK+y+WhjHabTt8vmons+QRggssB+a5+dq4zhkuvH2XdyhhcxH7K
         I6+DXyVHx4hHiGAYs0rWqq8SjwXf1jEM0VMrzaoSf6wLbRIwR7i+YhrNt3RP3LHAKwdL
         Amnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139158; x=1796743958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=NnbVpleBLEIbG8gj6BT9f3b1txIZVHwM9Q+xk360uKKMj8GMGqIJPZcXILnuxMHBXe
         lWD1cKUe2saI4sDgb1xSlBVfr9w51uFl3skGvgzVPFKEO8UxcIzkRzc2BlJgwytqiiEi
         Jgeert0Xr+2msPuyu5Kg7ou0uBcaaM8FPMal6q3j0A5L4s2eaP9wFs4W8+UwUa1ObBac
         RigasCFJ7C52qHdCO3t9+rkXT9m611FSpIEXSDCbBal1O8YSRNGbymoTiQtpURl2bIxJ
         XZrPJ5f54w8IMfIs1XpV+071xMCtj7X1UiVEvVTmaMIyc3XzHKmvjcJFVmHDGxkKc9Oi
         M90Q==
X-Gm-Message-State: APuU4Z8gGERPUETdgvzRagV+5uBIQlFFotjaf6BPsMHqv8d1aR1I8TRc
	HNnI6FSuPdkW9Dy40HbdKe6sRaTSwKCB0QSQGh9w+buApD9AHZIw61ND8kb59hJYXMys29KhwNa
	liXnt2J1oi7wjSXK+q10xTamipsM1Fp0THI9QWAh/yRQW7EtcEnSC0zbqYi+rvsZXOnmEelA5aI
	aq5w==
X-Gm-Gg: AZFdTZesbbwxfZS1Q2dw9/Qgw9K2eU8XbSXHSbbyxsu8DEpCwbAjaE9tDGXAZhAX86g
	O3Ns39hPKf77dh0Oz83lRRcWKin/E9gPXtHD0YsBkIEWmMd+c/Oe23fw40FtAM9imIF+vReNXJ2
	yFzKMKa+qq7W/ZW45F5coD1Z4VEnPk2MIZ6LaRS73tDaUN4AJ5mQqGyyiLi8Yh6yjNB6bvYhCzG
	C9xlihIYy+ix1+CGhYcyqIzjyAGAJZnl8TBBiXgakn6MNaBcQNDmTSpjB0F5swF9yodWKY1CcnW
	u+ughWjHrIPE1D9o/ivozc75ZehYm33kWAJQFd310Xkr7jGNZgpcVvzH5BQOgT7Euw3xs5kX9RJ
	3pnwBu5pHl/PfVXie/wE6nEcEK81c/HNL0YveiNtspYklCjjHzKNMuFPlDhvzckD7HNOZnem73a
	Ylfyj9
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609955eec.5.1796139158067;
        Tue, 01 Dec 2026 07:32:38 -0800 (PST)
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609921eec.5.1796139157305;
        Tue, 01 Dec 2026 07:32:37 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:36 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:36 +0530
Subject: [PATCH v5 06/21] arm64: dts: qcom: talos: Add GEM_NOC interconnect
 for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-6-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1106;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=HByyKfcaaRXBSAVBtt2SOKU60GUFkd8eClhCxo7H5eU=;
 b=gPA1BWGMZu/jYVVr2zFLmsMNj7d3OYmM27nXVf6RocvR2XN1MkTZ82ojtfTzyFDox3mft8pcq
 SA0gX9g9KdwAY+vzj18scRVpE6pVGerhvaaAUpyS+6HAFwle4+37DCo
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3iiau7fW0FXD
 86NYHELRZqB91A6Qlz1taMwRUGupgMeYU9P/4vfVUKNR7xr2RFGuEoj2AblfdiMh6TDV3NVqQBu
 Te8lUXUTtvqHMwHqi8eRFRom6aJ8beBYa7Nb+U34lE9klH3WsEoO7piiEZqfIQO6FB+2hHTaUi/
 5FIb0nc80FjhmWPHxzzWWV7LUKpN7ce/6vMe0shT5ErVNK/lNsbxGxN7iS13onTY1VTGsRhvW9N
 N9CUnUta4u4nj7vSf3I8+i6oq/aOFvcxLpkgVbNymLr16RKq8POJvM4CRY6wtPAeF6GYkpFF9g6
 YkHQ9UlfXj4sv8XoU8IEUr6LPbkgRkVks+qEsKIZ7wvJS3LBUMBGi6B9EHFoXxwZqlgLvqxHyjk
 UcJe4+k23lGs+dx0Cr7AzwrLj2yR/V5Xkrvlvri8xsKdGhX9w0r0qWg4T4CyPnxZCZbIKgD/28K
 phpdwoRYau0WgSb6mPQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee897 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=55tFDwK73Rs-p4iooc0A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1BZTpOL4XUBj
 LH4uRtEC+g5TAqGZkzr69owogX1cNMc0Aa6X3ssZinZbdB4FFqCjgjL6jA/KgnlN2Qsxe+Y+eXs
 OPgpSYqFwerQTSe9+dxR5fgZvxq+04Q=
X-Proofpoint-GUID: _kaeR3rP0tMAisCN6Aur-iOkZhJG2BRL
X-Proofpoint-ORIG-GUID: _kaeR3rP0tMAisCN6Aur-iOkZhJG2BRL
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
X-CRM114-CacheID: sfid-20261201_073244_007644_C05DB36F 
X-CRM114-Status: GOOD (  12.49  )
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

On Talos platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..f022a44ae5c8 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -2102,6 +2102,8 @@ adreno_smmu: iommu@50a0000 {
 				      "iface";
 			power-domains = <&gpucc CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		stm@6002000 {

-- 
2.34.1


