Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55993606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4g4JcXtV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fN+14052
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=4g4JcXtV9sjx1r
	dNDr40/L25NrltJ2I7dBJFEFbWtxSIeGebzvQ5xFcC+u2HnpNUbFdEECFxAXnnKCGexkeDkNLsbXD
	X0As+iys+jdvmJ7kgwD0uLK3f8OK0fqPb6cz1upwcHv7e/hy8t4DZiw0OQtZeoPr0CeSbKnsQplmS
	36W1XtZK5swt1GxPJ2/3uHyLLBj4N8jJI//oX77iv3qce05JsQpWr29Qp7ra8S6Qjt/Q7OGq5QCjE
	wxhxL06SgWP8isLVoxym5y/qQs2JOEBOy5Us7DNCTKRLNT49KoLB2qxzcMpi06pTsaIjipir6DJN0
	ujfMA89oK9UL77SRKj9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrF-00000008ZtL-02ml;
	Tue, 01 Dec 2026 15:33:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPr1-00000008Zim-3MeA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:33:27 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Hcd2931660
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=f9qaT1NbMyUszmF7
	T69kxPzZPN+1WT4m2DQr3gfV5xFffD2Tr91/sW/x4fPbA/K3Og+VU31ibQIER6p5
	zIMpf2cGV80BlOS+SZcdfbBghczYp0k6MBHU3PoCPG0lS8Nwskocl9KffCq6SX+X
	FZpKYklvxJWIQyTHpiNGbpqdxWMwTkds1ClbkLMBLQH4QYWWTUjdDDgD4zAs4SeN
	EbATo/tbP0hhViUITiwNgBalgDIB+7B/3cwaVVpcHtBBSdo+9HT9u+5Yma66G+o3
	fEpA4lmjYCQGhHEPbojT94uI3lmWJOBLUj1+TwlCaaGSdPTSYePwWLJyRQmMtZO6
	lINQIQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631g2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:33:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so7282845eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139195; x=1796743995; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=fN+14052oKoOOnV2QIIAAmG/T50KPNT4Sr7OVwz8+uC7/+sv+jgAve2vwEcwMgyEe3
         pfEDNubeD6y1emTo4nSXX771t2vDCtXvIB8E3f8sztx//Zdd72vMfbKFxuEg5aGAKs2W
         SW5Fjj09lAHusV66w0YeT83xzucSA5AJ2Et7hKeT+qAnXbWv3rDS77Sxz0XfR9bSrDpq
         s6bZrBXiQdDmmGjQ5Yxb39g/x7MIuIKfb+HTCiphPqp6fbKY8FxOKw9hsUJun6plTsEw
         IlKsbu6l3UAEThbXQ835iXTF7KURVFlCleBUnpFXzXg64ocYoIhNerj1Z19kFQ6bL0M6
         X/Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139195; x=1796743995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=rVtdTIBxNCtT2AwyZAx8Dkpb+Gm6OJDviXlq+/WhtxJ/iVDczXLwkICOxM8+dQL1lN
         A/J0gov7ZvDGCkBmj2iLLFTHJgfNLfa8KuQoqOJTuVnn4mGdCbubVflbEpLbpNy6GKIs
         MmGSq44wBkkseZL7+CWoHwsTJdd/D1y/qn2zyGSrzHdU33S+HE8r1o385bSIIuBUe/C7
         j0czxWU0YpgHR/UuXaJUGfdnb4eRuqe5y+cYgK0vmHPZQwUTox0KGWsUf/NqAa9q/Kvw
         6ErNRBuvXswlVj6WV8orV768E/9DEAD403B+wLSyWZOgVQy/mPbKyHJwN1eOToMfWZKs
         ev2w==
X-Gm-Message-State: APuU4Z/IV1U0QTlYTZcg2+E1LH+Wg3bbzTDC/FDNwj6SgEvjSJ6Gl7Ps
	UL5MJmVW9IonM8smBArOZ7mPv8T0xEAWLJiOh35eO9VmJ6etkhckDQXort9LnWKyVE8gavQplKl
	qzDmCoZ+DW0L4FcTvqra+TemRe6NurRrOPPJsW4gS17QgVnrj1HcbTaA92l9mzI5oXoPF7XC6h7
	x+Sw==
X-Gm-Gg: AZFdTZe3vcmWDowSpFM97iYuVD+Fq8qElseyQaJwYPcWsZilJevwHhW+ZSsLSdxtcF2
	3zH9SapmF0oztGPQPIzV8peCSjB1hulzw1rxucnAqa884JctWQ05SnvQUoGCDmKfpIsvip/9m54
	EW6EQ5ycrANra13uqZdXN66R6KfSbpw3mqqjioU+S1cK2xpZ+XUD8L3Hy+/8nGy+3btUiFtKaJK
	uKlZUg+GIi89L6aldy8iyrhlqa22zEMwXa38p3bKBn35D6FRoAqUseAYMXt/uFSb8qh9r8C0kXq
	wyOZw+u8R+HGNtl8hdWuAhO92womz+LCmLuQ5EQnYR5LjrFGqorKmZXn3MZeVL8n2HbkC3dGGxK
	f9Tltm4h6hLr7Eg6fbLV1s6prB8cZzsMQ0DI+dWY5DuHO/Y9BcFo+S4sKr2LoYrSRz+jBzsM13E
	RPMh+3
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884285eec.5.1796139194394;
        Tue, 01 Dec 2026 07:33:14 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884243eec.5.1796139193693;
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:41 +0530
Subject: [PATCH v5 11/21] arm64: dts: qcom: sc8280xp: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-11-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=0bx5H9jEw5Va8kQnIGRQh5k3xU3zKqE0kMtfKcSXGxo=;
 b=D2G1jXuU576NtZGpFVDs/kjpcDslZy5t3QL+I7oT/7VDffO5nW7QM5AH5xthSdEKcmF9n347i
 wX60rHAVT0jBaD6roATb+pERWdh2lso0AWuVRFSuMuZX21eUo2+CZs6
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX50dG/h7o/g5e
 VDv+V1HNOSZQAOxZl5Yl5M8gJevFEh8Bz/rFTBjlmz8dN6qVU6SztrvWgb2Gs++IrL6hhsFlJuB
 uxO7Vfl/1Vu+Zvdqet5X2JxvzBnUsTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5fRT5/47r1jC
 hFViuQ+Kcw76mj2LzfZUetb5AuxB+QDfuLDz5uApLZSSUXcltV8mJJRs8egi5v6HSxZn0sFMKhV
 CQGL6IwxPBaOZQvdYR0wPUQKa6V40nmb7rd4YpuEZ8LWAO8aa6Pb6SBmdNT/hp2ITX5IM7E5wp8
 HJmDIHKNr8xpBy49E18IeflXDpIeVCivQvtlO1LZkTDZNhrxe8Xug+yNzcscmTR9JwV9tGHYPOp
 Kh24vetInJiWiXjJqfP/X1kcWcCQe+cZgr3JNogNsDQuAoaOY92p0jznyNV3gkooexsaa6QaodX
 oFKdA9IJVyBdC1ZFL12Ep7w4sxaO9Ipgij4xS5wJX43xOMfVi686bKKYNr6BorY+2xyC3aFJBEQ
 8H32tuQwOHJ0DwYlRKVuFk2qb2iL1RXb2b4O09KTV3spXl7tiarOfDVF2eP0cR11lKpk9SvNtJC
 Jd/5zaL4GJy8WoteIqQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee8bb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gJkqCKp5Tu2al1pXNpwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: J9MNwOD776RtrHErNtij78nSfDl6Qmvj
X-Proofpoint-GUID: J9MNwOD776RtrHErNtij78nSfDl6Qmvj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073319_502038_924FD191 
X-CRM114-Status: GOOD (  12.82  )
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

On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 703b4f4e2059..74c53e70f0ba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3564,6 +3564,8 @@ gpu_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		sdc2: mmc@8804000 {

-- 
2.34.1


