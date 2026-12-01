Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4199C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x7UA0ZuK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XomeKgYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=; b=x7UA0ZuK0/nt5B
	KUhvbqdH7HMOaP9WNYlkCrVf6bAJdF1yn2hE+dbPAobdruIz9WNusM71PXt6429aYnJOmGE9unl1X
	8b63X7PZqFqnmY9XnSFtY6AknG68gpDiKEMNbY7ERQCi59048Ooqxhqqf33X7vu5vVN+ZLO41aJRJ
	OT+cPLA99/4f0CLyDoRx7nbtX7zEZ/zFg8635+egnSw9eQFJzTu/hGjQ8bVaSnmJdqSJoOUQN49ns
	2ZlC+EX3g+dWCxFfde1JDHhSoZvEZ3gZ4C9nhJa5dUpeTS3yWPsOyGhPrmLtmcpdbcJ7MX8GVaUVh
	eLgOS/ug3hiY+hAVCBeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPq0-00000008Yzb-0Nrq;
	Tue, 01 Dec 2026 15:32:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPpt-00000008YvJ-08hW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:10 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6o1p085579
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=; b=JaY6iba8pqjdwTC3
	DwQh2MP185u77mdvZ6E7em2ECJaVjF2504ue5TE3cjEsLb3qSQwPkCIvZuRPeQQn
	4RvIdjHhmwwGoaRoHgRilYahitYsTbmPA/cM3QR+/muzA7FXyC4mm/b/TC+hF8rT
	NdbF+0wDQ3m6D3mO818bWy/xY82dvjvIu6aaY9S44vC3wJFgjKGXnT4TPqOPdluC
	gIgi0W3yEBSnE6sZJoCmfQ+z71fg5D50ad1ckWU7orA3VlyrwdeeIMAF0hcXVH7K
	vwaw5qsPAqkqbtK0cgLwz7yVaKDd58U9PLJ91U6RmBHR3TP6nTOXRRnLaxoXaXPJ
	I/J7hA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7931b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386177b0516so4260942eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139123; x=1796743923; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=XomeKgYgbaPpHdkQPDydMh+NngyrKqTlYCezgJkqCtVpaHXG3LJbsGON9Mr3Woj38S
         CuapPBYX57DpLPzi/BxNEMneto+9IU6WLHCZDyVty7dmxFNaenXndId4a62G/DOpDMSk
         2fQdVqnbCyDprd1/W/+0QlXZLRWERvVVdyIonbKkh1uSdd9X5uVpIg2DPdZYd1oaaAEJ
         0/L8UmLYpVDTBRqR0S699/ezLEhln47KUXr6bQTojJJjwfStbKZ1d8swux0uDrbOh77n
         CUHoXKT+CTZLj/1DWBfpH2oZm0tUUcZqyIcJh5Wbe5juQ33TzrdOXzmB29jC0XzEVzwb
         MToQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139123; x=1796743923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=f9GUAx1WK2AV9uPYujbLTz6FJ35zCZOQySSv3LD1AA4j+kshuOlf4LhnAfLC8xa2sU
         wAMhvLfVdKnCEqisNPecpYLCX3pit9t7fD0PdyDA2FYUSlJXmummWHOURW7ZuGsfrgLc
         Uq7YPjahnIOF9TSnz4JR4JOZnOAwNhKSZA+fLot7hZplvXi8iTfCMlEz/9iXSMbGXeqY
         dxzTMjT7+mxLrBoeguEcQDWWQph/+5BOVm4fVZLCRWDFgq+zT5PjBMZtd0bAX3zgFWiZ
         UfkZO00M65pg/juamLHrbnZK4YSggxbJN4EckHX89VbsAhsACm3bTtJAzewAjI+W/oes
         rzDw==
X-Gm-Message-State: APuU4Z+lgJYPG3eJmcjxMmRvTikVnQLSWyaqT1nqaGzX66ZespSK3yQ/
	pP/30R7wS0psA0y9LBp14aMOIO/uJOsp91RykfivZFb1F7qJEikek/nxgmgsNM/76R9teM88bnI
	GJrvlNMSbSlbh25CoZQa/w25IP3+ojFOTx6q1Cctja/i+YeKt4RGhCG/7DGkOSaGqYdLoL3F63s
	R7EipRK8A42g==
X-Gm-Gg: AZFdTZeGZR0BV94EwkV+K3EUSqxGBA72tWH/HSmk5urnJj5s+ZFthFJrmDvN/fnBGHp
	QgcYD5G7Fukwn2wTxcrFJI544xWIN1AO4QfqUOzXP2uxjcNPP/cUq46p8QB6SiVsRwKJsg8o8yl
	pJRqfoLuIl9TtfoPUDEysMjyNnsqywD7aFGwbWomSV6ZfD8kRcqrOpBRQKAdPdEMQiueXnYozkV
	jxyxaGFrWsB1ynCtUjv7hWRRX8V0K8AQirmo82nUopYBbVaA+K7lDRKEKWspEbqjM6rGcnDHiXt
	SIAgSWFxLXTplWZIF2KRFFgTDWPsqLPHG1Flk0yY6BzZT/j+9qLQ7xrOzOV2/lpxEs3TcKGR+Cz
	DYMEykpSfftQiaLpjSyR1AO3mscPdsSkdadT78MhYfdHX88yWvM1HSKwLcdtdWvmcCvu0/z79CF
	xBkIPw
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40581006eec.5.1796139122539;
        Tue, 01 Dec 2026 07:32:02 -0800 (PST)
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40580962eec.5.1796139121889;
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:31 +0530
Subject: [PATCH v5 01/21] dt-bindings: iommu: arm,smmu: Document
 interconnects property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-1-4d22c4b85e30@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=2417;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=L9ZDNV193MgcYYJuTHrN/Rk+LSdrA3XbSL8eIPKsLAM=;
 b=ZqnYqDwiR7PmypYG7ZJAv8eFPq+XnMj3FHWEFlpmpqoWtEZjujRYpkaGmHHF4NS5wtLsZekCH
 t8X/Lhum52gAI5h5KOqLDsGTPeivgZ1F+JbTm80oqtibQvMAvmbd7uU
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX405vd5zeMjQ8
 I22Ym7NVCQBRjajtkBk1+UqBo7J8LcwQdP0WZ5olW96o82ow1UltfTqqti4cuoOCzAuis9TX8CT
 gjFTVfesj4nIS7zjjQipoCLY6nNSqozPwSWY8FcPHXLe+k9zCYrbPeu2+5/Eh2FYvCIPHmoJZyJ
 7Vw5JTjiOqUdU946npmIXD4M1AIiCjZQ2KLj04wFH9bqZ+f5NsW8976OboI1KRz72iDNYPqQANA
 kdU6Fc21MbKbQaXjNRCQqKD30hvlUapm0QNHgM9RXlOa22tsEkcmsiTP5NrHSa/l+5rzTMpi1Vo
 AM4Wz/QGu2G802J4TWZ7F00t9xnQNnOwdMSezxQmWgwYfmosCzYwRyW1zEY3AQrp3ho3B41gxo4
 /2xt3ZDx35Kpl3KlRQ6SuQqjztIKW8R5KGhXzJZ1+ZpflvoO4UDqXcjH88oFfOY0sEWIt70vl0k
 TL18taj1s/8uQ4gT55Q==
X-Proofpoint-ORIG-GUID: BmlXLYlrQLgKlLEO-0_xkuG0KY6l9ERN
X-Proofpoint-GUID: BmlXLYlrQLgKlLEO-0_xkuG0KY6l9ERN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzJoo64gLKFpW
 dO3PCPc/46t2Y1KwD7d0H3/l6K6YiL7Jwytid7fCv6aP4G/CkVKNPcrQmN4BYf65ud9Xsv90/Gc
 ErAxQygeLM27Q1BE/G2LrafjvdL7B5c=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee873 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LIGS1bie0qojq0S7pNEA:9 a=QEXdDO2ut3YA:10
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
X-CRM114-CacheID: sfid-20261201_073206_964620_432A5BEE 
X-CRM114-Status: GOOD (  16.77  )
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

On Qualcomm platforms using the ARM MMU-500 (qcom,smmu-500) as the
adreno SMMU, starting from SM8150 (Snapdragon 855), an active
bandwidth vote is required on the interconnect path before the SMMU
register space is accessible.

On these platforms the GPU TCU is a separate hardware block with its
own AXI master port (alm_gpu_tcu) on GEM_NOC, independent of the GPU
rendering data ports. This means the TCU can be active during wakeup
while the GPU data path is idle, leaving GEM_NOC without any other
voter and causing intermittent SMMU register access failures.

On earlier platforms using QSMMU (SMMU-v2) the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

Add the optional 'interconnects' property and allow it for all
qcom,smmu-500 + qcom,adreno-smmu combinations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..ec0fc5f7d4fd 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -252,6 +252,13 @@ properties:
     minItems: 1
     maxItems: 3
 
+  interconnects:
+    maxItems: 1
+    description:
+      Interconnect path to the SMMU register space. Required on SoCs
+      where the SMMU registers are only accessible after a bandwidth
+      vote has been placed on the interconnect fabric.
+
   nvidia,memory-controller:
     description: |
       A phandle to the memory controller on NVIDIA Tegra186 and later SoCs.
@@ -656,6 +663,24 @@ allOf:
         clock-names: false
         clocks: false
 
+  - if:
+      allOf:
+        - properties:
+            compatible:
+              contains:
+                const: qcom,smmu-500
+        - properties:
+            compatible:
+              contains:
+                const: qcom,adreno-smmu
+    then:
+      properties:
+        interconnects:
+          maxItems: 1
+    else:
+      properties:
+        interconnects: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1


