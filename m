Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F56606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FctvlY6s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJCTOW97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=FctvlY6sRD6v10
	SILDvhF3MR4iQkEApx2jSs+uY8484TSc1bCY9bLqurGlexctMJDLoix25AQ2DNP9JxTIeAVun2IXU
	ZZnNOv0zlXWsAeVSCTvaZIOZqSdE8Vb/VU5TwqGhkvVzwtIVPRgesLruhJ7jA6GD1tBXF+kHxS0LY
	RBySfGlSY4ZNJhZkPCPLK6i0l3puPEtpDZIvR06IK6Kj5cnYmq8IZtGnEHaPapb2sM5E2qsk9TjMS
	G7EQJnhUYzEQawzP5hItja7150BcP2Iq8OejEwG7QeVcJl2EkZtX42rVCBa9R6LDsz9ovzjv6viuD
	Ju028SaCO58IFGKspl8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPs6-00000008aYK-3bu2;
	Tue, 01 Dec 2026 15:34:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPre-00000008aGw-23qA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:34:11 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6e7K2347291
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=UUIOb9PEjBFR0Htt
	0QJ3a1Sz3lYw7rOaMO56KpIu+BzknDL+bG5nTDQsAyngmCTjM2wHnt22F7OzmPA/
	KKgcTQehBokZgwipVJCY9T9QMOZ2RKdQkR0cyPYN8qW0XkYAZ6Hhvfz1/xkjDOMb
	ibWNSyVw53jjiNHojYIy49u6WB0d28u9zj/Q9imE42wDc0S13c9Eccv81Wmiwn6/
	O9iYXtRLkGBWCXDgLbYG2Lwo78gpOh+ZvR90hdJlAVo9jLrpHMY/UEvJhZ0ssWlz
	H2SBY2KXyOh/YWa+9ban0HGbs2gHySlOLyIgo4PmigfP/myhgYITQ0xJAsTZvLah
	6V7J7g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b592e9841bso10704618c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139233; x=1796744033; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=YJCTOW97ZKH+JGA2oofDmYkR2JhxX+/NLBTJZ8wThh9zVlaW3LDVz31eTP5blXPPC2
         eX/uLBNmV9+1ar9MDkqpSz8/pdRsYV/LvLXlRaZ59q5jatfqQybgGXzWNu4hTnTdN37g
         daB65BdPxZeoqXVONdRZfw4nLxnPSTgBf+c14Y8T+xJh0M7iRrVNJfEqIydhR3zwxuQv
         8Q74IXRVOb9BfmdmySKlL3KQXJKcNxeuXSsO4trwD9C9Uqbe9weo1Deq4EJo/tbxdbLQ
         IWpvnaCePk8W7C4lznpzdOMfiurjaNnrh4FZN6+K2EVHH9e3xgv+3dvldmwSzXIqeWbl
         k4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139233; x=1796744033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=TKISWbuf9yYN2hxzOOnzk6FkiXOjIIe2FWbHxMItIcicux3thGnTbCKegTeZ9oJMKE
         Y+UB2D7zk83Q41TIB6VVF2ls69n2pyTlr+tCkyFQzGdiCFmjLSwKxpv/7qOipEjVOU2H
         u4eTWMQBNy+maoX7wQYncn3/Z9yMOss8WZ3EiCyzFwi5Pw2npWaMdEN2boBCbz0UufHo
         gSryrzTw3fuw7S25PgVOOE9rF78cbobFcFJ3BkVUhwNmfuVXP5YcjD7cs1TRYNPHZT41
         UNOx9C3JiTmPwzpX436QZYFiryIjo7dRzVSo5dezvPuS2nQHA30LxCyfkaADOOaIV7T4
         2M4g==
X-Gm-Message-State: APuU4Z+i9JUFGakvsPNq9F6n/EJijON16UPoXXz+L2BUfOq1sNyc4CYU
	Bmqik1F7EVfrLjFDzN72NZbwCslyNdG+E28HgCcmsQCbEqFFxBwFiAhPnUju18/zo4CIWUPUhjP
	qnRcaVoqcyb/TWGKcB0Zxunt0eLc+HRwRYDM4iyhqd0FAHxy1ng+kp5qc1Ctr1I++DKaPtV+H6J
	fNwQ==
X-Gm-Gg: AZFdTZd5zZ0p5jjx/3xX2zmmErYGUWZqgXfq4p5eEoORs3YBXWdWOytGBMNFoy2eF6G
	GPBgJ0V1A36jDAo8tmnd5uNXIJjAuFpb8eMQ7iPBGyK/U7rwdSUCBqsUXLVrrYEtegHC4v7NExe
	F8QRVhJv+GfyEjDmX+F/4gbKwjQ6cMnkqMb4amdTlJpJPL7Iek+40JNOKRmWkdKSgrtK+BzUtwl
	f4cN2VQ3GG1IXoHUS+csEzltK9HYkdbVs5vsnsEPAWgskYMWXcVCcW1yTw7Aavv5j9OtghXxAC8
	8KqfzvMq3SufH9BlDwwjjuf9nuLVe0Q/PtUb5bvm0TcOmfH1OP8vZZdoAj05hFbyArRb8QQE9m1
	uJLSyJJX/ql/Vy8AStRMPR9qNXOOAiuBsdWBOdkpymRHpOf1KBkTAy8S1MnKKUdoQATvnlNMD6X
	a4xrDK
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102559eec.5.1796139233230;
        Tue, 01 Dec 2026 07:33:53 -0800 (PST)
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102519eec.5.1796139232574;
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:47 +0530
Subject: [PATCH v5 17/21] arm64: dts: qcom: glymur: Add HSC_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-17-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1168;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=MH67vGYtZeDG4vbmozWQuzLgZKpDjlsggFoLfYwvIrM=;
 b=4khh46gv4+cAPCguP5E1f6V8IhBIenffTHQzt4XBFCPKnsfkPPt84G4LQ5Vp0Wa6mY/hPpwjM
 AX2Z0zTDPYhAVIt+BksK4zsHt3bvj3bl0Mf6OUVOiyD8L5n5bdZp1I/
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: qVbfYzVjzaOTox8I8Cx7mQu_TtzRjFs6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2lzjkjOOe+JA
 Kmp5kaskJ7rdm5dLKjpOsVJMIh9fsdubaxBfhWZs0zn1yQSwy96DdGgKq8JsanZ9/8UAChuQlBI
 7f7jkY7+SwdSz6KuZVsxGTtnqQ6Bc/1AEqvTdf3G/ggq14BNOzKkUJsP22Y4HtA0L3PL6eI1bzI
 RBp7hsCExU3XKG+AltPx2pE6xSq2DYPW5iF3E3WheOAqXmYXntqctu9zHoTzS+9/hc09R0JFIIq
 clXnopUbivwV61iGHPIfjCg1jEr8Ex1qD/9bNVe01LBWDWUhwbaJX//CQWLxgtUFBTOD8627ATw
 E8lp61c7AhbUOlOd7VqIfcsT8662wv5gcguPndY5AQjM15MGZ/STNYyFvcgeKsdZkKOt7wi73Xk
 6xwJlejVxYI6jau97VAH5WfSUG0qjkk3gL3Oq1wZOpA2CbbOAcnV8dUai83krKtWA3zGGyCl3m4
 Bb64DUcR9i7t7P4V7qQ==
X-Proofpoint-ORIG-GUID: qVbfYzVjzaOTox8I8Cx7mQu_TtzRjFs6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3ezvF4OYHa9d
 wovqfLfko5EvGnV37W39KXef82Ba3ZPavRPyJ0PkjSadvl+KLcAZTHtmQ/BkQNiduI0D5yP+sMe
 KacmQC3bqGzTTzITE8TqULcL1m4LDbs=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8e2 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=a6KFA2mGowSrcUvabvcA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073354_542999_995F7A10 
X-CRM114-Status: GOOD (  13.14  )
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

On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
interconnect bandwidth vote, the HSC_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..eef46433f674 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4497,6 +4497,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&hsc_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipcc: mailbox@3e04000 {

-- 
2.34.1


