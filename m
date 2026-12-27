Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N3AP1l46;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=axEVs+7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=N3AP1l46tvofHR
	nEFf4z6qX5mYFHZF0nbUda+Bm9B5ieh5uLcRe+KeWq7IeTnh7NCbT8i6w9DUG8ae/nqqISGxxw8OB
	j6Zi/jNvNhNvx52EMhDBKuVrIWbNT61AdviEP/VIFM4QXkA39VUl8fadY9/wrQektIz5pvggK5vNT
	aZQjvVmghie1vcfPt7KRVNkLhVmdylaYI7zmf5a7v+3ZhA68sfplDoaXiFy7wTmnClnpz4I4m6GuM
	oqYu4ZRHIgtiyv77raMNnMTlc0F0zPbe/eTa6+TcH2LpGjlPRYobEX4vs1Im0954q8sB6tTGT42Wo
	8uTh5sM67hxPSOE6Dkzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjff-00000000YPL-2lZg;
	Sun, 27 Dec 2026 08:32:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfQ-00000000YJI-04eJ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 08:31:49 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vD7B218204
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=gY4avGlVamyRAL+7
	L+J7dHEKBGeU1uIxnoano7km2wabhgSG+JdE5u5C3kWJNvqPRa3DFQLCCqx1uNws
	6mTitlksqeUOfXu17jzL3H41983MfZp96riu8RfvO+tW5AEjo9UgmFEsWtwYXNhW
	oHnw2bdqAvFUX5SrnIygXBlhna/M2Ntg9Vv3fnB1az7j2ezLfKxBUq8i1jI8F7bR
	dOGX/F2IAE7uvGlZKnLVtwJJY1P2FUqGYzmLxwn5vIWlOTBSwMxUh6J4TcDMI/aB
	JBaxWPXwFoQknkRXNM/CIp2nmrZj/E5gsPoIvnizr/BUvKiE0j7LbaplhJMSUZUS
	2f0keA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrj92n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95452706a02so510059385a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360307; x=1798965107; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=axEVs+7+kfH+kh8zsP6lJJrQAPKgC8Yd/rb05NvmKsJ0vkrks95o+UQyKbU6VsIg4+
         YhIFBYHUjCm106oXNFl+sXVMRrEZBRWLJ36emhoS7va/itzQx4cHnjc0iqJvdBU/3y1o
         vNK6pnHevVWR0FOX9afPkvgmGsfj8/ypkBYk35EoeMPtN7UltT1DP4d0SYu4TvGPk4+g
         WxJzDt3zQONUcg0HuYGgkECjAlXXgccCEL2BkiK/2u6sCAu6AD61aps1yoToEyuwYVD5
         wUSPgERvEp+7xF/M11Ke9k4yDmMGZDsB/LFbgMuQo8wRdDQVlJ8M7TqQm/eLtD0W9eR2
         ovEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360307; x=1798965107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=aN0DfVvRhFWQhM7edcC0BFt5xeMIYwEkA9NN75ytKUyZ7EEuzodo1X/h1cDp+OuP3T
         LUfpu5Wdwbg41iDn11+CoH/JFgLsBtbkBP+izMET49nZfmmGVJAUu7MhBzCQtBDSrk2X
         SNPV3hDwVbo0W2dimxFxOkBqZIZIuuBLUc4igKjOOeJ6voqm7bho69nmNxNDE1awru4/
         nm6U+tUURBaJqcb7DX89FLnC6SubC0EOot5S9kUxQffySiN49MqxHf6TPxmUdDICNBpu
         rME63+kW1Axbsquw47AI1wEr/LvfXoc+LerHVa6x018C7PZluq2pU4Qa+VPWS5ElAePU
         iW1A==
X-Forwarded-Encrypted: i=1; AL+hErHP5Oay+p57qTdEclChA+U0Wo5h4inetLNZZy/9qP7jV7Qy8xYPDoQKL76N/a/opEQBOfrAxAtkv+wKXijChq7K@lists.infradead.org
X-Gm-Message-State: AB4q+uE0xgkyI//sB84j2DSY+XBlyMHb7c86SyYJ1ohKpn3qhJ8ENfUJ
	FEhPEqIwXiO2y+OxxXUEIGxVzCzO2uJhE5q5AgWfUnsTiv2sfi/TVKOTJs1mUrvI8BLAvND9Ygd
	ZreKpIpS+415gAZxeWbMmDiRLSyVFjet61NVdjgdymzHFX5hc4QCbPIsjKp0gXhePXEyo5nFEUS
	BhYQ==
X-Gm-Gg: AZFdTZeTIY9zXBYW10YoRDlLliaouLBLIVX7Y8fowycfjPe8Ep0fObnPWiMroslzetG
	87p0afnZhp9tpgcMO2ZeK+0EXp3R84l9O73BPe0czlJQIx3WTClqNg0UUQRqWtrnNIS6rb7pLTh
	sHkYt2a0/FEMkzBDrrlkAYtN0Gnmm75zDLTNpRh0+ELuWuoPpF3xl4b5scgusQflwtP4okI2iud
	/BJdzTYn09BRJO5oRVXOofRFbc/cLjya+sf1MgxrOvvMdYjR4h2dPpEfSCpN38yj+hKyo3E4/zR
	KjVPZI5+T3eEBsH5Nq/GxhD/HZqAsqrmMbWqOi+K+YnHRZld0j4D3pCJThXm5KtNx3BD+o0MGqd
	howEXVeaOrao8McHG4SJUVUNQ27zCuJNKYFDvG0Ebakd/fKrToQ0bOQkxZZYD1HXPO7EcVP+qMs
	OhNjIBhCa5hv46vp4Ry80ailykaFvgQjELR6LX63u02E9wegCgx0agh5/Zdacj+c/DZYKIVSz6
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095071685a.1.1798360306587;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095069685a.1.1798360306117;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:20 +0200
Subject: [PATCH v3 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-2-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YWgcI0nghwSxkPGO/3G40g1FH3XJ13FMFoGL9/Qtujw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzes1BK6t4dXYOXZmNE2rz5E3NwEMCV4fhP3
 efVHfJHQ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3gAKCRCLPIo+Aiko
 1dWhCACF53fWqTAFoU7+EyCuDBAFIq0aMVn0kuSZPaOqvIikEI22tVAN/NWdffw1uYoCBtTOrAn
 1F2oK75I2JSftbCuF7eGkWakry9YyW4WQGFLO1Q7TLJ2UsNZkQynFRj7tX4y9IGsH9CkR6j8/Se
 sLLffVNnSU/GSMrduEseUIC3QHAb2S4VVluFf0sxbyeVV0Em8YhGpgkxh1pnqTavOyQfK0etI4N
 23JrfM8Y+rsxIR1lM2nz3TZnrj6XDkWw57MjRnjT5cKVSY7lzl5QBD0CSp0KRHsxv3/E6D6O1YO
 JeAfqjIwemEnVb0u6liZZw5CLOV6Zmpy2JmrToOa4gMD68PI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30ccf3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: aQGqJ6gBVZaCvczwYe7h7nJR41daeMrG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX0csWhbnCkR3G
 +KFAXJlbjAFNJovLXgm9WgIXWeRE0w7cuSXBBvMmTO+o49axvaEUebg4g0Dwu6BIq5y6dfHLruR
 sQdDVIPLrUv1fZ8USMowXZp87c49vE4=
X-Proofpoint-ORIG-GUID: aQGqJ6gBVZaCvczwYe7h7nJR41daeMrG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+LtA4N5i2fNr
 ehaG/tJyrf4NcM2Vm8kHGuixC8a+VP8RVOXLdX/hZlYlg4k1oBbC3cnE3KlMrYreUT036dZ6HrV
 5bE+C9RpLyIVjk0BGfgUEguLFV4Z7ylpgJ1OQWX1M0vLeb+XTryJVD7jgDsbnu5T4HrPkDkKoZd
 oy8FYWq/EtUF5aPRGD7DRt2RzE/QGXLEMfMhUPuFDtZ02SEKDJJA+AIxqhVbV4q1Sil02P3gJU4
 /gaMst/37wSQJN9asbnbMPyY+itQ2mXcB/dAbysfejaAn3rDpJPkdB3jAUoQATgq0kdqTHUXXJ7
 6mSKI1hek2EW/B/SlJuWcdJsFbsS6yzs+0+tg4tIkltP/39R9ajSuiZnj146uQxgy2pgFZLuEPw
 SBIJDBLHAajqLm8kes/nPnwG2Ki8nfdB0TYRpoHoAzbU5dLB5oOAX/+2zeFx8xSP7xdut8YogLp
 IKdsn9IpatWMrB9hAbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_003148_084029_EFD64345 
X-CRM114-Status: GOOD (  13.46  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3


