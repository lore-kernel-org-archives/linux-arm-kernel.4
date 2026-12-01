Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B043606A697
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUrOSOg8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMhy3Dnr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=SUrOSOg8WFAFk5
	TSgcnN5AX2kKcGmcKNy+YB0jzXcmm+L5vB2cMaEngDYLnnh1ebsC4YeiQpFjpPmgsskvOvRMUqZBb
	5XMZ+fM3OiJu9CDf1mE/zxT+b9JNhAzeUNcoEpl22KoSQ30NIYmghqtLfJRF5NdYUOL1jTJDgPKOC
	JRxCW15FSuCX8uuesk2G4CUgs4SUI7ljHfqRmpRaL1C1rj+W2z1Q5ioP/+T+2ei9w5QynQQ/4torL
	a+5HkO/nMOIeHUbel4P1SV8y0PxYIjyJ4DOLdC8dZqIG+ECXC3Pm2V10m8yhF+qoUAY5wNHHPogyI
	IIJrwdB16biNrtC4eWEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqM-00000008ZA1-3hqA;
	Tue, 01 Dec 2026 15:32:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPq7-00000008Z2x-3wj7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:33 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6nt31575228
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=ckRaHDu8Sd8fjWQU
	7VCpv6Fy4xmjRTuRuYWi3NvQNaH2m0ZukHjff5pwr2l/pHoE/HWEjJXE9q7GtCSf
	L63bAgzv/u5HKgPfnLmXu+ad9cy9b7NSwJ3H0UFVxEXAB+WXoixJ55+KrPVFeS+0
	q6TcIdA7ANBJNt1+Q3U553CgN2wewWuQTnTajaYDZZW5OQnF2NpQxkKKMniLj5oJ
	yq3CKmDYapY8+AfyrZB+ShwRv7TAg1hBMtyOreQP2/nk0Y7jhGZiwMJyIEZI2sqz
	1djHEW/vKkIwf0Xu2h0cRpBmpB5OWREp35aOsZ0eJtTZtahBP/pczbREownQ8FdZ
	1yQDAg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22411-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7694686eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139137; x=1796743937; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=eMhy3DnrsVQRJdZEU2zR0EwcBi9l9tzii6jP10zK2lle4dAFuoQkiDOG5LsTP/bTPq
         rOOXtWl90WYV3ESv21LO+EffkTWur4dWWESrzOP91IB9hAUosz45uQ1gYbxlTLU+u7ru
         9oPnz/HvWmcQtSFc4aJmFsW/oWDQjMQcutiRCztb1Fc9S7LdouOrmsES13+VZyb68jb7
         iICYMIbLPQtiHwcWNyM+bPdurLgFzzEXS11z9b5w5Z3NEvdKazC+u4dQFwrSwSy2rXQK
         0FeOEO1weulmN0yAe6GLb5M8fT+B+YUWMJxNUjzEWEOG+B2gApM0T6KsDuwg1rTs8agg
         rrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139137; x=1796743937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=IIqDj6b21pN95O36/CUprAi9fDkhDaDlKMXVY3qxM9xIMgGFQmkeyNwZpPq0C3QH9e
         16Dc+ppcxa8ZjvODe+qHUijuSwkZ3klpferIzMcGzRtuG+I7CH0MpBPt1lxV+fbBQkwr
         OfE5f2RY+4Rnvh7TJ/63lnXlKbAJob7jxliXYecu6HhOTFlEHhcHw4bOerE0LZpCcd9f
         nAxMx442/cGxlfQ282rtJuvZN+pU+0Ctb0wCgXcmdKgjM5x3tp+nFbMmFbQVj5iHYE20
         FT0l18wvqJcpF0kOHIW5UcvmfzEpR5TQDnZEkR9tFXa76f87CUfh8VZz0MXmymbYq803
         fT9g==
X-Gm-Message-State: APuU4Z9fyB+m7vNo1gsyvznavuUob55ECyqRRjVSL40gl6y+oR4yFIt/
	3ltcrquj14eLXGFBkAboEJntTbaIlnByJegvD10zJALggh1f6u4gJUdL9QD3japbrTVbGcN/F+9
	D1i6znGADLSFGhmdVGgLWn0RmNO2mezo9Pkt4f/1HE6puN+K9r7TClfbcBemx+/M1h9V+/Mo0R2
	rEnA==
X-Gm-Gg: AZFdTZfAlBpOh4iASILTSnrUY5cTAFXfMlT+dEKwo+YYZf58KgBwiX+1OhijLY8By/6
	fR8Ilk55WjgA4DPOXxIVT6qrcvu8L9F7ZU0H6aSwhJ6VDcfq+DXIlTr6+B0pVLnl/u0MlwdWhwA
	WPW8aeUI8ThfxXdHYSzO2/jtYbl1okKV9B5LyPVka4h2/AtVRAV7jJoNAj+fmZVOWkmsfbCPQ5E
	FZ1vUigoy18SYEiDL1n10g3JphoNR3P2iUp9m1pl1S6JHQRWaAVZascG25AyADXG9LtYe8aefGf
	AQqse2rp2iPzS0e090SP/VsAhzCjLoOGWKliukoo5sIoAjfaizN7kwT/WH2H/2Pcp45PXpsI/p/
	aInIH72JC899X7K+I9tizC/EYzVho2BthGcUqpX+OEt9FwlyToaPa0MKMhlMgI501HoqeTPoGSm
	ZBKOKb
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353918eec.7.1796139137228;
        Tue, 01 Dec 2026 07:32:17 -0800 (PST)
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353882eec.7.1796139136484;
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:33 +0530
Subject: [PATCH v5 03/21] arm64: dts: qcom: kodiak: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-3-4d22c4b85e30@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1179;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=FKUHukCpObT0gY+pOR42ZSULE/0KsOTRS/Z8Ul+SS7Y=;
 b=GqAdpTDUxVc+fLTYBPhXfOju2xcVyhvRbp5gzLU5eHB4zJaISAX5LQylp7FYN+umeaVb3YAhh
 h//hGziI+WBAAgrUOWWJRAX8C37RHdDrydvXjNpCmiwK1mSFi5Kzj2i
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee882 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=wmxX9RSyIuGEu2EnybwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: udKcPvRCJ266oHA383imxKM-PPGh_1M6
X-Proofpoint-ORIG-GUID: udKcPvRCJ266oHA383imxKM-PPGh_1M6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3yaduW3iXzZf
 dfTlYTtKgOcHHvBAqb/hqUiSIgWj7EktwPpLPyWzDZOYuD3er5g9Cch9E9xSDudUTWh1Oj7LVPV
 dwCFKHpZZkgJIKB9rFAGyRQGrdykXBA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX89pqnL3+/rTH
 X7nsy2XaS4sQO0tM1+qMLQ6i23zeu1Umk6Zc0Ks1c9ZDMpE5Q+ar95jIj0lZFC1LOXusw6DXYBs
 dXxuTCkeOdDoyIjCp/z1PQhROmr9RryTkcT+5694b45bkpc0ERyEOoVIsoIw7tFY/QkIbMwwJNi
 AZJt7F1krpxGoPtNl93D6vVCRDzbolkEFk1CzN4NTBbM0GiWWQL0bvlVjh3HhzJalT/D2MAipBK
 kDeBE8ErEO7ixVDSX+zQXAAnXKrAprgZzbFJrrG3ev6K2aLFzpTaznf8cMHq48T5uxpK4cPiziZ
 DeWV0SakJr+Ueh7Wz+85lVpqOQYFFWQbCMALJOJd2JZKEyFn5kUhHtIgNp9SeowvFeutt4USH62
 XkWr7Gt/bc+sx9N8L1AGogMDLtiN7EnGPe4bgyBBTZcPVnlLuAnbQBI3mXY617YGf8W9pr2TjHe
 4XNxAZK2Q/G5yCZ6vTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073220_497378_F77ADC60 
X-CRM114-Status: GOOD (  13.02  )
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

On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..c142c7cb509f 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -3413,6 +3413,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gfx_0_tbu: tbu@3dd9000 {

-- 
2.34.1


