Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851F2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iT9qsXWu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTNumcX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7QuNCXn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=iT9qsXWuoRZpyr
	3Lsucn5r88Y2KkVIv1SPvOOiWobUG1rgQs0ZRIyb9u0qGM+DWYL7oWyo+e0X3T6GobBKHPVPxCZvI
	mJwGWGQygqh/dj07QlY69DBJkChs4lyhvx0gh6dF6eWPVWcfWgfb+25iftpo4ou8EConJucEwsCHZ
	rQo/qiCjbCuNlDuZKVJRYTf+YnB+4xNf3m+ZY6kkVZGu2V8U4RsZWBrapQluREyhWC+A8UnwzWKpe
	F9H8e41lNpHF6Ydu5CZXXv6UlGHATPcyzI6Ee7xVu2HbR1CyAJ1VAUHpmZrsXMfdJKoins161xsme
	TlkiaBs0lylztHuuyrqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReK-00000001MiT-3cAr;
	Fri, 18 Dec 2026 06:41:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeReH-00000001Mgl-20Ze
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:41:04 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6HFht2967121
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=; b=jTNumcX8VpyQmTUt
	18GI0SKP1gMTBHt8LTImJdy1MBjkLD5d7RnHKHt6wfDhNih/AMiMYnwyICK2oj6S
	e+dFEX8rDMx69KEbSaF1k6/7yhDnZ+t4/SJ0l1YIOvo82hhI8sbH6Z9Sg8puH3s0
	sJk4iW1qkXalsh+f0OFyQBO/PWGLjvFkrlqV4gC+tAzA77gIlY92RV1aCo5xQjTW
	ZO2jAXRHoKa8m+g04KIUe6woDiIyk48oWp8SF7eNQ6/b0g8eP9oeSpEUKv9cY4xv
	fME8zMrZHbeqWQnnLTtCNGV/VXtdXUiSqxEITxVAi7U5+odQdUqvBIrinGC8OhMy
	0tELlg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea82an-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:41:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so1216152b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576060; x=1798180860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=j7QuNCXnBrnX7H45kVUctAqo92rCRUV+GqbTpfwo3CjMh0rNkTObSr+zCDAljN0b7t
         a1Yc6/1bquNsmmtzpalfVoaK20KpyTCoT9kllz5awj1miN4/BX+qlH1+G8JLXQQFXpdi
         c9D5NU8WVgrJz1B1+jZ8eIVU+Cn4IPkIaKbL/4L5T1G7KiabyjrS7TS7Gc/N3YHi6kz3
         v+PwunYCyOm8LvQoZ9w9gmL3me/WTmnMShgS699pacDz5rIS6CZwnKuyqNxmzwONjonE
         OUc4TqGYkbgQP+iOKjWGtZTa/PTVEAPibmdJS7+2RdZajNG2TLHpZyT9gQZ74YYF/mHR
         Qbdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576060; x=1798180860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEkWsn2Krus5lqF2UegWBxcheHe3nswRlvD95lox8Ag=;
        b=g2XYgXyEg+KbstnpnyzJYWT2Kejs/zkdgaUs2MgBlHqZe+oJKVEnGM0faQAiKMy4+0
         7H/UVk47Ca4zXHdSbIXhMIM0Jxhj0eCxgjXzDPko+5fOnKuzIGUSLHGTRxE1TY9+azqF
         Cx+oIfkjcW24qFpPbMAVFDrF7+jMNBaSHxiWWkohfglDPO6aUdtmvpwaQ4MKb8s6xKW5
         jwqBaIGOWlGSTtAkfaLY/R2b1TeKtmQKl2ST6QtNOJgVmtiRRNCdODYUkzDiNbd5cERX
         wO0GRWUtaZ2Q6V+TZQ6fOEQ2oGc9Btl8b9dzwom2MeaiqfDnMG0xv2GHdNwDu8TEn1z4
         KyIw==
X-Forwarded-Encrypted: i=1; AL+hErFEP3C5ZEAXvhcPecxZ/p1nGH9KW2/heFhLLCAM1XdOLE3tnJOFLbCF/Jh63WjboEHxUL7uwsy43eH2Qq+Mkf2u@lists.infradead.org
X-Gm-Message-State: AB4q+uGtkQp/FGcmINiW7zhYa+StmYo8WHpeoiLWb7il6UG0VvJ92AKE
	tNJunvUlCUmsJbCYs5Oo+IcnGMTagDk0ihoDcCt6dlLQqr/RWtSY3qRu+tbCcudL71JoJxx3YAb
	sJfESSdbLezCAaOYUXTa/nH6AoxmHYCIm7hRmkwQ19EiHl8Ko/wp7v47bPnp0fopTrOdbsgqZJH
	2xEA==
X-Gm-Gg: AZFdTZdHfSxorvplP1liTPakTVU4w0qhwKG1K442b9FyaJmIbGfg20ejI7vCdFfrMp+
	WuZi5lFkZ0f8FYPBjMm74G5OnKxPWDnKFnLr48yQIKE3FJLzCdz94cB2cjHhghQtlsrWy/yHSU0
	iJmsFdkRWKxc/AsAbFfnwUhBReSsCcIdKGUno1P6v88AJKJgA1zReBTV72LMU1wLDdNj6gGYKmx
	nkWGp4N5Zix4+FvfXRfK0YjJ7FrhjxuP0Z8FkxkpLgylMMN0Ah7C+6lTwvwI4rQ7Je11YUaaHwE
	6z/UblGT1HgDhB9pT/IrM4pMb/kW4D+YWeB74CrySx7Bo0/zCbsRZGoWBzb+ymNabW+QEAp9nnV
	/UMRBGh+a7RaydsyDzqz80CcVgiuzQ6eDhUXNsYpOYRcRwp7SUjQUvxoTQ9/Yo30kBg94nG8MGH
	18kwAs8Qh7pSO/WBs=
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312855b3a.58.1797576060327;
        Thu, 17 Dec 2026 22:41:00 -0800 (PST)
X-Received: by 2002:a05:6a00:448d:b0:8ef:10cf:da85 with SMTP id d2e1a72fcca58-8f210f10bccmr3312834b3a.58.1797576059785;
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:59 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:31 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=/EYCccsJEw4D6H9LNK0if3lO/i+GZiw0za8DN/eXfQU=;
 b=hLVDf07EYQjGgDOFqHaoFq4Ww7YwoFY2vXVykYAlzpaTpbZhDlU4CRmL7Mdj2iy9GXLYuJjq5
 gc/VfJSv9mhAxkvVPLy3eCZAyDm+LTrfJ4aSvLooDTAOw5YIHkryAQZ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX3I2e8J4X4O0g
 49sn8bi8lWKUzqb4aks9T50Ek7mV14l/VXUsRwaulquZzZ2fc2wV/Ny8jMUXCQ3I6D2waCLjiC/
 5ia1mX7KC0Ti0fshOZSKygNqU5vME3Uxm1XuxtoDcy+1QW/lgZTbaavA1b3txDvNThi0A4cm6lw
 5AwpF2gEa6dNWNvFa/8v4aTW+jfP4v8NqNri5NwJ1Wu6rc8foS9D7e2ACRgfetBouPIQAO1pT2J
 ZGqGp+X9Rk6STZCn5IwwsYRJ2xLDFYdeNxGE9byfJoe8N+v0SEsamB8CH55ohw2HCVYlDzL56XB
 7G75JOQa+xOwdbX9eK0vblbbwqcthpbx+7qONC0LIV8nYiAFrigEqPYwWz4E2nq44dKLbzY3+H0
 G/uT0T0SZxRaafRu0aPSL7JI7ehGyVxe7DdqOTFwfwz0qwglg9eIqlNy+drydFbbUjPpH89pAyq
 KwQGbZwDv86SX/CxQOQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24d57d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: Atv-OEErzfAqxuv3lD3dAvdL2xgVTghN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX4hIEQJVjq45v
 lqPopbPd+FL3owOiYzec8u6ZWQh70KHRLDpU1tzjZIezRKL1iinSY8vd/NM73NtbNUtsNDrJHbO
 dgGJFjFIwYdcDdOXSxWYKKv0jmjFujM=
X-Proofpoint-GUID: Atv-OEErzfAqxuv3lD3dAvdL2xgVTghN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_224102_367357_A48AB9EA 
X-CRM114-Status: GOOD (  13.11  )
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

Monaco Arduino Monza exposes three flat camera connectors, each with a
dedicated camera reset line.

Add pinctrl states for the three camera reset GPIOs so camera sensor
overlays can reference the board-level reset pins.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..4315cb8f9eceec980263d867904e7b559f09127f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -729,6 +729,13 @@ perst-pins {
 		};
 	};
 
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio64";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	gpio_keys_default: gpio-keys-default-state {
 		horizontal-button-pins {
 			pins = "gpio69";
@@ -743,6 +750,20 @@ vertical-button-pins {
 		};
 	};
 
+	cam1_reset_default: cam1-reset-default-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio82";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	adv7535_default: adv7535-default-state {
 		pins = "gpio93";
 		function = "gpio";

-- 
2.34.1


