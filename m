Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884A3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PyAFh35B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBmMWOQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=PyAFh35B3UmBLv
	lcE5x7755eIoonoCjzU2d1teRoYXYie63qCX4u24SFkIPBvelRFYNWddBG1XiDmGdYi+n4L20NjVa
	O7z9EGE2OSLc+tDCpM7fc8MwgPIxee+Rc5ky7Vg0086lKKEj07YSHGjlUzf9khJfBg5xvmk05wgc7
	xsS1iVI9cCxh5kcca+anYNovI34Ewk9axdJydGli23KELdVzBon/dUK9R0N6YjhhwICiCwLaVvU//
	1Y18OuYDSsmC2ji6FDey8spyfmWiXsg9AmHkzXrP/t//wx/e0FQzuNj1mPGcOhNQTTN7jFm8UDnf9
	589Na07bpKjSsfz/z8lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQh-00000000IOa-1vbY;
	Thu, 17 Dec 2026 19:46:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQE-00000000IA1-2N8p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:52 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJasBS1236872
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=XG8IzPU9ev5DQfCt
	iD/OrGC9ePSTeGopC7irIX+WNx80qsDuX639cEFNeV0B18WFYphBAQl586pPKFkw
	icXQWKO8U27rtiHti3NPidvFIDrfFxpXprGq8IeVUNfZG8B8u4ECmBSJ6ovEIk3a
	IJvIpvmydMS++2jYhJDPsOH2oAAk6Au1a8S2hT0bzU+RSrdTlk4hRW6o0SBp5M/o
	Pw5ppPShZ/q8YDVaIeFwUMw4/8w+UCbm4RZZDiTmp0NY8C3CjSkLXG+KxqMtLNMc
	LfjCnVedrQXyq1xN6Oy3inHBMmzPcqTjazv6W164Refb5ZgekF/aZYCjwohC4Ncc
	ZihGWQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s28bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so221317085a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536749; x=1798141549; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=VBmMWOQ4NrKb6xW6R9W/54LBkU0aQm5o+/DUCmzuGbUiuU/ftq6BcEcKxVEY6jEOSB
         Q3nSzF1bmE5JHufBjRzNrcilKSdv5+F/d4+1dxgEv52YAc5hyXEVTZs+9Wbfii7RPja1
         EYXiaID02Spud0k8TS9Rew3wWuUdn3KdaqkvTvVFdUq9xGcXMzmqf8t6HnHViwmiIU+M
         1mk9ObjmcoKyjKjAnlGY3F4JAuyiK7RkGBBn67DsHDFlbRu0HY7xsyfblXsH3TMpDFz2
         ae6OhsUVqE/gbST4NHq4TqbBauNuUBZsh11iQgqtXcgzBDassFCzMWgefqjnEtx2SgSb
         J62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536749; x=1798141549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=ToBdRpz38eQ9wIYwvdjww+6NBFdtypePY/DY9ujkH3KGw4Pqfm5esf36mZDq5Ftw5i
         GwzJahFfs9wGnBNhmx9HcHW4GnscNquJCFcRfnKhsdErCleGEbtL5lCijgwMcIuPJS4X
         nflC+YikbNutm4AAHD2iqeh/KnKitVUkVFNAD8SAI0800hdvX+OrAHeJdiBfkmrfmYV/
         ozYxHx3p6I1NwkYX4MOUNUQFeh3f02gBU/W58Ez/s8svk4yNJTAX6AEVyBg47Gf6Y+E0
         M0B+cWYEyqqj3Ygc/62wam9XsF3c6erGQTWxSB4lGMLqTctQWIr72es+wr+UbdlFhK83
         hrWw==
X-Forwarded-Encrypted: i=1; AL+hErETWWvNZPLEUbxZSn8uPFl9Sup8kAtgEUht2fyb5CWG9xVVkj87GPw1t0fPR4uGFP4893fwfAT/xMT2mIGF4M7O@lists.infradead.org
X-Gm-Message-State: AB4q+uHp+/Ac8en/xoxuVl3O/RUmRa9UBm83IcvuW3TN2Pq5c6KKacAs
	tSrur6xx0mekrS30YhYiKpUaUnz0kSkiRHv5PlrMAYT9MSFx9ETcTUlqxsntTILgKUP3g3Nx+iS
	9N++W7ew1AFZlFLA2wvKILbQqth9hwxSILuBDX7bxM11g3BSCnspN7He0n1ykjPCx7he6RXmFTd
	ZZWw==
X-Gm-Gg: AZFdTZcgVpgACWoi5m+YRybXu78wfATtZn+5M3PC1HOt50bL099o6MkC6LpmYnNZ2sn
	ymJhdcfg4cyp2hw8URxsNBJ+RXbI3j4+oqcQymCNCqNDyCfXJWNRPSitJYb6FfOFOpvmw8r9+TM
	WgqC6sgGmcxOYJcTjm2HUNAQVHXlC4+tlfWkn+1s9FOg0kj5ZlNgBDK4oMNbsiEte7iC5OvM3Pl
	DG62T7FPYPDHUfI+7OhL1w5zADx0PUiQKyUGryZIFZd2X9kupkqhmef0HHA0T7Da21wnGwFgDTl
	zKrt/cgbzPi2dEengJuYs3ZYOdNLgvBsl5Mhn3Y8TpBVeI2Q6KBvKglGoOx1A0FYXkvddJ1ac3h
	eS7srKpEd9WaICgqy2bDZO2Gd+BUc0alr5TP6Q6A/8ryREjEBYalaHI8YxrYlUV8rZdRXzLF5fD
	pFH7Iu5nU1eGcrUwi8HqpqMIhXpANTUEPGjdEGE07c4CxsKpO8Kmj/qapWtXFmx31tcZMbHTc3
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418822685a.43.1797536749163;
        Thu, 17 Dec 2026 11:45:49 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418816885a.43.1797536748557;
        Thu, 17 Dec 2026 11:45:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:33 +0200
Subject: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym/dcc+rWMp58cOVAKedM0VthWj0XtcQ4l6dOgRtkqQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfCFsqhL2/yO79qV0bdHhCecUHUWKrjp+Wp
 JK7V3UyobiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1aTGCACmU8h6fJy5iYMeyEm9mUKjHZ2FdztKSCxte0lVUMelTnhRPOh/V3CBUB6oxh3+WdL/+Gc
 T9wJ4WyUgYxRDfNpYwKDqnxD56nA46fwfQz43y1uP9tUDJIUcAloMcLs1Daxt9BtZ5A4Z/GGNyZ
 OmYVJlMGBjR4XowCaya7IIwiEV3yaEqlAzlF17S5b/YfJ7hLQutQiS/ga7zH5RT37jlZ2dGvyN7
 7BFkl+5DzQirLxFq/raG4JyMh/31bvAosS8Qf2Om/7HPgnsiPZG+as2Slgfn/ecRusfvaCaMBZY
 FKFohAdfdedFxagorvcZT9OFVEsmRJgGmVJaQb5MYZ662aND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: LG5IJGUszouURZfgfsGXI2XokwgaDjci
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b243bed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: LG5IJGUszouURZfgfsGXI2XokwgaDjci
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXy3fmTrENtvC+
 VLe+BY6Y63AWhmLMhn+XviF5sfEq+dSj62tet8VB+kaRM1MTxfSJGVr356mGT2i4z54N9+9lK+K
 QDDxwcczu2wlx+FVduAYP+l3p5hRcaKdUsUJa/HA6xdYY5hzxmxA7+sHQFxDhjrXKeM/Ry3VNBm
 rckZlhMpAZMGjcTXiKUqKHU2a5QJsVlpp/c0aW8gEw+qRCOXVlGdFA6RJySEMq2GEYR1rwvJXmA
 fey3qpqJussj8n3cCGqu1mysdWf2ehlF+4ZhIvhSqcedfD1i7CennL1SxYIpww5+GbZrEgjAzse
 d+QFd21WB03yBC5PMfrfDsh0jtYc//HDvhpfKxmQuIP+AaaOcCOnd45PprzvkipUSv+a/ebitda
 HdPL7/+sqsTJV2eqlt7jmYxr+UiGdPzypga7hSrLkfPy+ErTB6t92jt66Dd/wQJUV2PdIvlBFAg
 HMrzLZK74OlpXsAFdLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3dv0EHlzWFzL
 Ob/aO4OQjryxmdrj8UdlXHOuMlmNi4BmeQ2QOdqDeHCcm73WVerp8GucP47lcT+fQV3Dxgo1UjN
 tp8bN9eIOxSVdmG/AjMoeuPbZW6TgLE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114550_775842_79113008 
X-CRM114-Status: GOOD (  13.10  )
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

Enable the SLPI on Primus. It needs a memory carveout, but the firmware
is relocatable and the Windows packages only ask for a 20 MiB region
with 1 MiB alignment, so place it in the free space after the GPU
region.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3


