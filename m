Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CC2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pg7v7nO1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdoaAOza
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=; b=Pg7v7nO1iPAilR1CdWjEVW+jM+
	brBPmcYtjMlR5O2jG48vGUTgQDGESAyqgzz/4z2TSKIalf73k0NYSTINf1fCA2hQEygPtnPemne70
	qDxr9cFLi7dxmMG2f/yNujdqg6ZLLtPBTnpwyNAL2pJdb0LuUYSAqBwIwtWXyCYuDntXwbmwauZsB
	QnPevN0cpgyvb2EcWbQYrVCvUcTCiydLeIP9g3npaBkWbwLmjyQRHLnT0eJBReWMi8VKG4hLl+DGY
	OINi8PpeEKMDz7rndupQhN6BXF6JAYgsSeDEwbCrXAnbvsCw9RXv1SxmpUsQXktlumMwVuZli/xDi
	Wx0GCGhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReK-00000001MiK-3F4b;
	Fri, 18 Dec 2026 06:41:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReF-00000001Mfj-1pJz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:41:03 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6L3Pi1694012
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b0+R3JuIMhw2dlzS+TpMlv
	BM6PjUqA2Mo47Ev9rHjjM=; b=YnyVF4LHUMB5DCwNHnBsVaEWjKnI4bntE/JjaO
	zolyRcWuUOmzE3zrKGvoB2mlhrMnffG8Sr1sLInqWOnJpKmPSY+iBK5ceTDbQXhN
	7WD1zPenMKCIvqp2Ojj9eIxcE24HMiG88AYHU553zPggPt4rjBcwKvfUiWCVWZ2R
	fqd5CqURoJmqYxsgoeaHbJm0CvghKbxXZkL1xFemtLxqua+BNaPDswsf4IZxPXoe
	3oJXSQ26qV4HNj0HpZUpqzzLVV8Td7UOmbitM/LCExqnWfnagldvL+dtie2qJijd
	tfYKD6HsvZ84wXvB5CoqHeha/uyC5CHTznjAdIZa/F981/OA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp02a9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:40:55 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso304521a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576054; x=1798180854; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=TdoaAOzaCYULwJc47/7SNuCEFtDmaC80SUxirijC4g7MuXQYkMXySE+HcyAYGaffCM
         omMINLJoxj2R0+r8jQ/qkcuGhLNcRqo+bDoQ2pyXjvtP5ano79OHZsWSpijQ8aND+43J
         Cjbi9pl0bT/n6gBYKndUgHlxW723zZgyeXt7+uopDas0eN6aoixmaWSZweU2J624nk2B
         m2f6dIFxulB0b68vRRItvUbduH6l3KLjCr6G48suhCPFcvqijqazjC3UbNfBocbsiHBr
         9r0EVet9ddX7kLltzQoW1HfNwup5Cci45HlNb0Lz7nTWJ2Zn3nnRo+vTxnIE+56Bsbno
         qu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576054; x=1798180854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=N5GCW7u/8BaIbTVdcCYpGpkDFkLmMMvcWP+FJ1Yc2xgZHSDYTNyOtZyKjgdaurMOz8
         SluHhEY/5l9A+7Bnq6Dtww+BLk2CrE8fYSXO1R+1XjOga/lzlZUoG3FyFmHWs/JijEtx
         xdCme/QX7W+zFU+vyQo2POKrjrXQmie5wE+61TdNEcitDIwwDtyKAj0ySn7c8OKQF1mV
         AjOw8Ne8B2JpH4j8S9sH8C8RzT6byaJJsyulgMpuQOHxlt/egnNWyvNzVJr8SBOW2zGW
         xaiAYApem/B/LWXl9f/KpVwHVCU4/QcelYf7d1niO9cEgMQj9P7dLLc860Up1i2c33gk
         Il9w==
X-Forwarded-Encrypted: i=1; AL+hErFZ5DsIQBu/bCjwdvVOvDBmDL8Rvjnd8B9EgkZxyIUTUr7To7X3zeW/ALyDqhnMLdCcElKjjN9IKIVs5YQhekLi@lists.infradead.org
X-Gm-Message-State: AB4q+uHSyA2EU1YBhMFkVF4X5g133p+WY94NbZ/Yo4pcpTl36e06Xfeg
	6oBdJIDv6/ioWkDMCXc1g9sl2dmHH3BjsmXy4WIGBZgHko6L3h5VT2K1U/rZ4nOkVzUjxBv9ucf
	qVdIs6Jax8H48HjxVmMYe6JlFWtUmpksAeJDeAwx3VAUMiKBRbBUNyWJ2JOKqOJhIAu1o7Ncc2n
	SXFw==
X-Gm-Gg: AZFdTZcXLrEnQWFwtsCb4eRscK2JP8xFPNq6kvJPmJCFlPrcjSVDac2ye7HvQwhRGt+
	ptIOdGaAIOPSDrv7hxf0a8tO4Q3xTyiO6oImzZtpX85g7yJBP22WiNE3wRiFfHcbPKT8JJ40mR6
	ozsWSXGjEOBomZQsscHPPyhECu/+g2sCOI/4g0FGidPMQuz0v9HUWCA458qgGSeXIyMSfp/o1pa
	JJZr1s02Br1EKCuXH8lO/QbiY8Nym9ffoGkV1mKE0mnRoqrDb2oX4dKHUyzf/Xk9Mkr/t4T37vP
	NbSPz90uz8Tr2Eij3ZRTZj/ObprbLObYODuYpRzyaopXAkxnmW/YRmOv8hrlkbAsPECuSvqK6m1
	LVHygd9ClKjuAixbqV89MYTOlochAoCadnclNhiH1nmcjwv/KkPaT+og2WMqJfRgclJ/HfeQIuO
	gdRRGISwyp81sl2Kg=
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592157b3a.7.1797576054074;
        Thu, 17 Dec 2026 22:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592148b3a.7.1797576053630;
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Fri, 18 Dec 2026 12:10:30 +0530
Message-Id: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF7VJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vKrE+OLUvOL8Il1zS0vDJEOTxCTzRDMloJaCotS0zAqwcdG
 xtbUAQPsF+F4AAAA=
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1212;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=UL40kB6F51D7y/OzGj+7zS6a0Zl7naW7MQC0Wdx8UeY=;
 b=eO+vGz19zQOagYXOypZKMkzhiiv3uLOaVelYpnu+Ewvz7QwpIcjdRqnO7a4FbSqXajdLrdNH9
 8WgfVe5YcRVBlzhyWPOBtcLS3YvjrleAKXisJMw/z10fHMf7Hz/p20c
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: 36G1wVXYG_o6Spd_k4iGhoSsBDCrPHck
X-Proofpoint-ORIG-GUID: 36G1wVXYG_o6Spd_k4iGhoSsBDCrPHck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX/LYB55/DxwNT
 BRSNisNgtTO8Bs1lkPAFMG2rn0/xxWHN1FCWVepNo++Be3Xhcb8kmDHm+/sBdssLFAGSzNfQVhh
 SdUJb+MMV2sKoz+C7eg3Oy30BB2DPtIXq5jZHGN+bHH8gmyIbyQSKDNQT6yw/d8gsFvPNTnjxkP
 JCxTtnZQjHpRt0YDOltQGNaPeO60DUSmyX3J+RwxnKYzT1G5pxe2m90p+k7k8R8MHXlbjNw0cri
 5kLwGGkkjPRbCPQXURTlXMofBQ/mQRR+/mxHEPjDJoekUjBJv+s1KPZrOBrISNqtJYysm+ZdWwc
 T9DKRJGFDWYqoy6oKdvpyfe4MqpqfZ2GE8fOPMlbuVEzTH/Y4hhxISIc6UX+l8uck8AZPPk+c9P
 jGgA/lt7FNtdMMaq2HfpMUi5Rd2kmU1p+5Gb8vxEgEKQQuYFOY79zTIe2rco1LMpx1HaaxDq4F3
 XjEbvffU584unrcN2EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX40Uv/jjHUomf
 n+kte4QdSt195CJ05FbUXePO7bmi5Cz2GWBETN9CpxljcaSdpFEU57q15kpk8RmgVmEDKtIorxM
 yblmLwtR5zSTdzjWSnwRL6Jb4r2ks6c=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d577 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_224059_604130_116131DB 
X-CRM114-Status: GOOD (  13.38  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 21 +++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>


