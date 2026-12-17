Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04640606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o7GR5pE9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J26ZzdbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=; b=o7GR5pE9s7tymz
	9WeUPyBCfPjodtuCmvQhx9nExMG1OG13VdZbDJ0D7p3Y3GiZg4+xPleGLVSdJRnLURb8/OVHs8+7D
	NqmrNkf4uTKKVcqMqEAup83ztRkKNAXgkVigOn8CoJTNKNjAeJufKjdZlSU3HSdISIPBQrwj1EzE1
	RGJLzzTSx258llxj6/vQBQlSrmlR9EkPkLdLN5SOmkhyGN9bFJ2Mu/o3vO6RgjR1WDxUaCL96wlEh
	XNUysgIG45hq+1ZwKe2fM/lzbUolgvebT4+76bRlENl+I+wwZ94QUA8YERGdfeC6xYHKGeiwYfDry
	+/rH129VPtuMBGlriYrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQh-00000000IOC-1Qm9;
	Thu, 17 Dec 2026 19:46:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQD-00000000I8x-1Mhh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:51 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJb5qk1018020
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=; b=LWLWj4dyAIwx9XiF
	Jq7mflOhlxFqwEFAOE16fQHwunTc188ZYywFP/R3W2ftUPXF10cKFttDxVoxAaD0
	v7Da3QQJgosGEueBCxvN6asdmgWrvgbnnX9KwfvUXG0ip1pi8YgK0v3PN8SMYybM
	1hz/+bmuuxiFQTti+GuXWFJXDWXvV2BMTRVtlvIWO2LJyYi6LDZqsU09dFQLa+rn
	IxnRmU5GiEUUxB9BXbm5/5gr3GgkU9cJkOEP2NDbri25dPjSrno+AnvXc8kDkoKy
	hJY+i2Z+Dhc6lN7Wk1Vq9o+3KdkydCQ7I4Sao9oX3MxtX0cZyBm/1paAGLzHmPYW
	36R7RA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdceaefu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:48 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so211192285a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536747; x=1798141547; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=J26ZzdbCdvFRAKMlJRcXw7rz5qr3luu4vMiOAM99mBqfA6x/GiYV3QW4viu+hCUsFW
         h21/vYXkRxttc98Ze0VspfsSCNd1S8/o4lhxLSXRH852JUTFglrO0c18R4AHqMPD/lbZ
         fOR0amhAnLhd2VoVl5eUFYUY0KrnX3ePUm9pOZzagTT2jvlNbaoKgQKtKFQWfxdyytVW
         G8W/9PP1cAaBLAHRg19F76mOTppWgKgLkOToZGuessplo3xJ2K93jSAmgIznQI2Y10Pd
         ARG98Wrw0iIUWmwMg6aOzjPS0YyWJ2MXpRSHYwcdbV4nMwh7G8A8hrnH0vMe5YIAYDN1
         0Z/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536747; x=1798141547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=jd2b6GKkyk3CNy1hT86O00pjTs6uoMpvc1QwOlUOGoJ9z03N7K0Ol8t43/Hmip4Le5
         /C/5JEhycX7Awlri5q/emFOITVwrNVE1UnW1O42Bgc5lGZdETTjpGLjPs9pmuRBg4FHC
         IjPU0mLN7j20c3dFeoz2AA2XCc72qAfj0dH0kK4xGB5bym/NyYpsI8h4LOD/E6H/vaRB
         r0mNZOsSmOiilbxtrUfaya6s/rp7jLOep+viBluvutC+e0EkxMFtdAJAxVXoIifCtENd
         ckJBSBWwDnu2dTnOQXdTfulVZhNY9PP5Ps/pY263E9TPDNYV2Q+9GTz57S4K41pWPQH9
         2VDA==
X-Forwarded-Encrypted: i=1; AL+hErE23x6+QI/SmzFOqgcXVBxQ3yGctqxvQxp3Qm6wh6tOTqLxkq1Zxgq5SdceOgbcyJ8B49zn4jOvOU7jETzfKoFZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFLLpuZr34nRNGZvDUgC9C/XnqOo+mcvTF/DOFaoayGM48t5YGu
	Wx+u8hHncBMlIxATeNueRDry6O+QEbNHePzUK6rDGMhKi7aM9Z61Xl/jGZ7bvds9PIMWJiYZhY4
	KIZY8csAzReQ9ENfl7PfHg4DqJjogYu40VvizfB86LmCqPZyd9qWjQvdpKc7tF2fW+GWdpj2HKv
	n9/w==
X-Gm-Gg: AZFdTZfxPEaWBkbeAEzrI/A67wYCgyRp4A69KvGf/DMu9qhlpvDFtect97r+l2BNgLx
	GvX8MkCnvM/hMkQHcq+sLzSb89y4nEBxysgdJ4l8P7NzfsVKQfAnVJx3W9MMDMBqrgjnEkV6DO5
	SE6yxg0+BGROthSYUv9abm5c9QGaUTbEvUMXBcY/02bC9zIpS9qPv6uC1q3C7ESgKuj1OfMtSvQ
	2uSbY+LqJM+67O/npFYl1gLZJuG8SBaIGaY8YhrAU0jTKwbe2ys3KDg5o6UYy9uyC/JDP3yv6eJ
	r5ThrfFFPaT7rItvk8QYrs5GmxxBFERWJZGtF1/n2kebZa2lm4DebdHZfN8B9gaLlTo4p0Q9Bpu
	hnL0qrIMHR/xrNcFSpr0XEZCgSBR1YEH7vlqiG3PEnzTVx2tQqAFOATVdl/eachAgW+C4TIBYZn
	93xHErqJPTBX5345g0Uc8zo0xAhPJpBwuC1UwJMySbitrZ5RAV482rWGpkXnj/EfrniVH9ynaB
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384163485a.55.1797536747166;
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384159285a.55.1797536746691;
        Thu, 17 Dec 2026 11:45:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:32 +0200
Subject: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/ejVvuN3RT129WTBkqPPzidciSp2MtOINzQNf18jC3s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfbHHfyCLWo+oIzRLB6wA5uZjDjeAOlJAdE
 2BivWoK3IKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1byYB/sHmMJg1tYxP8mrIlpk0M5Jfrav0RBfYBK94SVducz6vMpm/BkmOr+56E6/654UrYvdE+C
 XBgC9tTlyN65jKRIV3Aln7wVGnGlCKC8SIwJesjSOv8EsAhWUzwtsIBbSUKIAUD7taYtmI6V+7Y
 smrCpD2w1nfs3eOJ1oqXgBZrzvOy/iIl+ie4K/n5rw1Twm9rb5GIf8wU1HXbDs3g2pKYkOU+K9h
 Rn/jiRoh04N5zkWvrFFoTxfj32xQOpLH2kDOufUI4w6SngVQNAabIZDcpMvAXYnFrxUs9mzG+rd
 tl4p4jorjAFT6pUnurYPeAkRajgsxgcUlo/AQyyhMjnJZBrt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b243bec cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 3-3JJZ8LTwPn7nVP-YYZv-E0IpxK4tsg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX47XDo6xxDGsN
 o0rcyO4MHaqlcXFURZ6LksAXXGeCoUroraW88InOWXHQ0A5KSarunrjIobEpJg/DUEFjjBeVUPH
 mMFgxkGYdx+EGieVybVB8YQIg6sBU8k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX93xwCMjaCuM0
 V5SEuvruvDaVEXc2WQ1KImWcdCWSSrYdmU9Jg+0EfhtCdkQiE56Ue4OyDSJZGLQvYepeNlUk3Sf
 fIeM+Ag2rk6w8ikDcP7F5BG6cbr6xpjqcUO90AgxUONgmJ4N+HIthdFDTQBwNWKASfZQfpn9i+1
 D00kLLt8jVZn+Bb5z6q+b2fStO8Ssn0P/krCmnctmmGNQCeYzdl6dHPDIlW3gVjXbIVlW39nOZ/
 LBmYF6AyFlELpw7HpDt1uwvBRaYaEJ24/xQ1+/VO4Tqv8PmJncI6EdLwZLmS6VuXZ6swbJYKU/H
 7TsgK4NUwCqRYy+wPAl757+xiEZtGNfXn33OB0AIPKG08ftL3G2xk7jrKEYR8fLafV7vYBiyWON
 n5g+YWoFAyhZyUKPkny6nKeU2anCdmpM/UWIqZyia1WjEZZwwkUe8XdSKYxBHDWYr6Cnrml7SZX
 rD2PSM3JwMDCsHBu+AA==
X-Proofpoint-GUID: 3-3JJZ8LTwPn7nVP-YYZv-E0IpxK4tsg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114549_656183_83E6296F 
X-CRM114-Status: GOOD (  12.53  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 64 +++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..fad99cc0bd8e 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,70 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4000>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx", "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3


