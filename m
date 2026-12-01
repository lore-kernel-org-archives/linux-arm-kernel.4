Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0232F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PHdsVzH9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L/2/X+YP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZwLl5TJI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=; b=PHdsVzH9F/PGDa
	kNNhnzfdH4vyRKWUob59wO/3ClgtlTLkXuzsAml0RIGpGJ8n+pvITKMPiIDnTATk/6jjWyaVKb5xz
	KvX3inJkvkd3oW2fSy2wDPXyb3tRPChqkgk+42tS3HTObV+ZrEeXDTsQX2bvMm9bZfiNz1pqRRVan
	yhozdFTsEprBzp/GhtxO5A0tTIhpijcoVKMDE+BG+s/pZVVudu/qdOUbm8xVTOwVXRzmp3NVx0kA6
	rUaBpbKjZboZVKANZPAKGlugUtBWv9DHP7adZjGMQQtuQCQKwbynADj61K7R++Q2h93Ncr4xaTgog
	utV5EKm/q75rXQvwg6KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqm-00000008ZUH-00nR;
	Tue, 01 Dec 2026 15:33:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqf-00000008ZMi-2pcx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:56 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lxc085479
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=; b=L/2/X+YPD8JJ+o7H
	ueh+KpguQUWn6pykUvkh2bJPC+S3GCaueXsBbiMFnFY3xcMe1+nTRxFj6taRHlyJ
	O9zJMBKHxIeOI1KLrwyK6bgZUpCqh9VSijPhs2gxHaxDtlnwAjwgQ4ctFkTh/NN4
	0x2oAdE9aGF6oTAFZHieVAobm57tItfQN4leOgDmNUK5iChVygOJ3whDDSxMJzZe
	Vt6z1Rw5dca4icmshLAFE/zLYt0bMCCjLW/UMUCe7GjbyWoh+8xe11/moTlK4aVL
	a+jOQ6/yMiFrOys+PFDa4AJ5ch+ad+mhBU1rx8Baw3ktf5qom4kn1PxfoUTyGj4q
	cc211w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7937r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso11594383eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139172; x=1796743972; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=ZwLl5TJIUD1mzUHdAjfEj4ybLRiHzz9yIryqblhdw8r0S292BNg6PvEA4rQnYUyPP3
         Zh+xEGWNa5YWF5MMW4v8RBuvuM/U/mQ9LHBPwDHfF6gPw+kqWKzCl5myVORODcJ79x0r
         EV4YSbq5T821vugKYHctV9uo4HcjfZFPDiBbNVTbohK5sNsggb5RuvOWTIeXYVn54eYs
         LmRmUmlgfdoQ5xZVg95ddFjfocr+tWu6w5py0Rfykq4sbYR+8pTbVyUiiccrotGpXNCS
         TQZ0wzSe86INZPdjX4u6TtNqyzdVaBpzgQZ7bOmRhbkDu+lpgusr4iAAMTEBDlKjQpgo
         RVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139172; x=1796743972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=xMZ7L5GWRqC7M6cYE8/1sEDNaoL8U9QhZ7qU0oDgdjpvBDYJs8UtCAiOJIqK1IfDtV
         HNJY7Bn95kB08WXZT5+rV/YJEHxZncyhVroQQ1Rls+FFylNK8qszrgwfB+TPb0HqsG/z
         LjdW+Dl5RcY29KXNVOM5QLXjmvOdq+uHsnKAwG5rdbDypgfh/qF2dBdR6TkULYxLW0AV
         5/brzcaxi2aExUCWKAuzZDscg7ofNb7oxpOwumkVVwRnwJ3gpbjQwbwr+yv/MA4KOUzs
         Ma9ay9gYUoZsoKE78i06zkvLMf9iLCXPYekb2ohxZ8l/zt70sZbb/MnkZOBVRAtBJE5P
         MN8Q==
X-Gm-Message-State: APuU4Z8xEWtE5FXk2cdX6J+VW4U9DRqQv+92AXi13GN/HUTrHhqmkZKj
	I/J6I71maV+me5PPuWLDcRS0wpc6k4jZahKvMLOKy/KzyckYu6m+e0p8j2qXX2a4iFoIiOYq1ce
	HRMncw96dDxJYpTjpuS925EELpD2fczA1Vrx0w/WJfnEJXYrHr7xzpcQbPWW/C2ijEwHskSV8EI
	+HFg==
X-Gm-Gg: AZFdTZfTb0xXRgkD8a2jDK0uLIVrdC3bW5HR0JtGquzketq50hHSUwQTKuqggrR6Tiy
	o941/zuLBwcvpq+uIzPRgtblVr8hsawGOu5E3J0R58buUkR4fPsV8iSi/OrqP1/3UljRDPbjDdk
	jbRaNGjK08Pwi2quNn+tyyxnaPSr2hIcDlaXPbPMrt8QXVb+XpIMOdb1199PTM7zTLq7zVqjScy
	gGdizlcWKflJD4FeSdQeV5AP6HIy1s7/JqF9XYp17VNHnWeiSC7HyK9VhjW0WdHHoxUVvHV852S
	ME0fc4zXY4H0KvYj+VjqmHGdEsNEtwixtZQiNI7ZFJL31BbvFuTrp5qIM3T+8cWf56NeGT3Hd3C
	Sny4qGIi0k4g8/XE5PGIDsY6SXrFQA3AWtM592VvHITi0DPaesT83CEwrjqyiJdrLGSE2ALD1Uw
	NCJtjS
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595233eec.9.1796139171571;
        Tue, 01 Dec 2026 07:32:51 -0800 (PST)
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595196eec.9.1796139170826;
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:38 +0530
Subject: [PATCH v5 08/21] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-8-4d22c4b85e30@oss.qualcomm.com>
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
 bh=GbBlFzcl0RbfTAgNexak/oyEDWu/ctyD5mqyQhwg3ko=;
 b=3RahCnBuYdgIbUKldEJGWwnWw7cHX+uTO5SHJSGNXbji+LTYjwAgO8ZsOfAtdzaKInyKP9C3w
 kF0XTfI3zaqBL62tl1ffzD9GnllOL6RyTNacA6EMtrOXfA9nAwqaE/s
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7J9u2+Vazefn
 7YCh3iqFE2qFarnXlOLwtxvX8cfTtfmvggriHw5VNmNZYJHDEtrrmle0GWyd+l1zy0fSWrqaeqp
 hhuaGtYD/tX9NMSH93M5BnPkKUl3DjJuVPBAP8vUGIhvhrzQIVqbFXl4ZErEjtgz15g3ghZkQHX
 wQKFPnJ+BeucUSyoDA1Dkn3IN35EBWJTlxcISd3S93L6UQRuUlkgR1vhznNLRzQAqlBKWWloVUr
 msqATOgXZmdD73lWwz6UnFLyMhRN0vZEW7HpMKW8ZO9g+mZYXRxVkia5MVWGwTVQTSUPbimXCYB
 sMh6rqp+gssuDM1lgCBVEjeoq/cbiyE7KUAxPu3/Y25Zqrt5B2llqOYNvL0N+ZFfRvYgJTt2KM0
 Ue5IBZSjyFF6VkCueiht+SAmuG05OY8Hi8NrMnfZT3r6RjEZpDV0FrBxrfscRHksmJz/lZUoHoR
 MeC8WojgUX5A03mwFpA==
X-Proofpoint-ORIG-GUID: ma9NnOcSr9z7KH-AG_2t_XM2hiaTHMmS
X-Proofpoint-GUID: ma9NnOcSr9z7KH-AG_2t_XM2hiaTHMmS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzt351gsCFqpv
 9kk8SKdgmqeMS79EA80ZGLOywiKlFMjTPGJHsS+ALAlr75nPufNIOMSNsmEV4hM/jbMeoY1De8A
 TsZ24iLwv2mKk5eSJeWCWTTyCR4jTsw=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8a4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IeQ55TmpMpvzCWFLjAoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073253_831684_D3BA6367 
X-CRM114-Status: GOOD (  13.16  )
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

On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..3a368ef7c22a 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -3089,6 +3089,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		slpi: remoteproc@5c00000 {

-- 
2.34.1


