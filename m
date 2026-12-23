Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hgtyu6T3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RQ3e8BUk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOkZtMJD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=Hgtyu6T37F2rcN
	mT1r/BV9yP2u2sRxSagc2dj6p3+0P4J5HB0yPD+ijVwWDx6DBar4kleuZDDh2yapjVyQ/RLBFlQwT
	hvsJ865Pl+zFSQxrjkqzM7SLYlxiF30xFMnlO+G7Kqw2VtNFrICWdihxAMCOTpxwhqwMYqD3IpTAf
	4yABv7c8k7CbL626XF8m9rhGqpysbzcRTY/kqvW1YSn+qAYl5DC9AWHleVUQWgyM4WQGUdzwBnJhr
	EZfAlQmIqjI6wthM/CFYVJPIl8ZaGADQGuZcYhP0HRR8wLGDMvjY0MZ0UGuxU8/8lcCgVCNSJxfg/
	vvduf3Oba+xg21lpkF5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK5J-0000000D1nl-1JDM;
	Wed, 23 Dec 2026 11:00:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK57-0000000D1jo-2RQG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:00:30 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHoX1864195
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=; b=RQ3e8BUkM8QmuQut
	spzOT50HVXVs6oaxD9wp4D5yqT+hiDu53Ycne+U0F8equCD+l8tHvSevOYt3xYtc
	vUPLn4zkYW6sAvQvE9/K0CseMYk5vN7UG6WkJYQ2sUxvmFcrhMr6bTq9xMz/Sd6t
	EhaaIhODTPmlX2jSiaG22hLbx+WXOPsMXLYyF8fLozA4+ZuSG4OLlTVNjED2dBfs
	zsQ1gqx9Pza/35HgZCMmh45Nu6xW4MsfwJPvrthtNdoxbkNORaAKtCjijeRPQwru
	nP/zhwaP84CjQ/Lln11LxU9oSj/QsDwkHTGtpczfMvMEdn1LcxjU9/C51MOmMS6+
	GiP1xg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bganr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:28 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1501434b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 03:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023628; x=1798628428; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=WOkZtMJD/US/mTn5o+yRtDp7Ixki3TIToZWWypZl5dxYVWAXDjFe5VAwE60pr+4wMc
         9lrfpuYYRSU7ILyH4pkiIf4hzeJHujsFpbQkV7moILdoaC4om+mcKxzSUxb4pUyWDUvF
         VA6MNBYFTq5doVhghiXSYLlCnvuxt9MUEfcl9klTB+zygjmwu2NY/P2RKSZfElHp9n81
         Q8ptxHI8QWgunKz8zQS5gNq1I5jpCXGaCveG6OdYoo6LGK6H/N2XIm+zzMSsH6ntL0Tb
         BnNbWlB6wprYyXPVQ21xVdXBDYhpxAAU4h6IvuxE1VwRjCL9CYZIj/AkoLW9/Un8qjMv
         ObAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023628; x=1798628428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvLyza/ZiSP+IjZ3bQCsh+QlcQnrCvy/kTI691CieSE=;
        b=s04KXiXCabONHQAGLkkn8KA0tLUbK1eVeXnedDGA0H7WmlMXw4qTy/4bhnXzEYb6dE
         RflqJYhwjEajImuLIIhaElhX+Lmjf4OjKr/bgoqL8fFI3RuUCwkRuRHg0/7++rPLCUNi
         ycxP3aSliJ9dXLOr1u60x7RG98REKreQONlBYMa8ZPAf2MhVwKMkkRpCbZJhmi+Tw8x1
         gr7OZqJ43Y+/m6TnXQC8y51Vr87MKQSqAyplLFtDJl1K5xsCen+Fkexnm7d+wLSXQh+x
         QqRiaoqyWuDwfBGJTVlVJGmDyYvrpd1VQZz7zPYi4qOApUC0AeNqUul5NVXsXeezDxe/
         6BVQ==
X-Forwarded-Encrypted: i=1; AL+hErGYyFzqKOptuC9bQJi9YsUnwGcAdnVyAP04sUpTTSvnk1SlXWr60IMi/c1y9IseSZ80448rW0Hg7Vz+bRt8/nDI@lists.infradead.org
X-Gm-Message-State: AB4q+uGSSAw2vSBGGCerpIakoOBfTyCOL28GHUto3CGuedcgb4UuLnhd
	SL94M2/b71GdoXIUZMxJgFhgyY+5Jre74dg8lfIGVBoRLNpNJQ007ac8k6EMADdyJX4W/dwVsYE
	NUMukJ2XnwAonC7kcOpNAK3Hoh1qdhoUarCuxSgb0LvkgRpis8zShS7dBKgKo7AAl4bQVcOOke2
	D3PA==
X-Gm-Gg: AZFdTZf+KbeSjeTcWNHyzhRs25HuCSMM/+I/IzanItVk8Vkpl8oATA0Xy4m1Y7iq9Xd
	w4Kmy06KMlFPkqfNtonKlZaKewdxZ3cRwa4av+TNJy7TIJ6bElyay3E66Kgf/ZRoZUfdQCipV/N
	E6wY6gvM1ii7yk5G2XrSiCRNgETatp6zGqlO4d1u0uvtviAZnjfQlIMj5cGlQ2NcvrTi3SfeJ27
	lio/zb5qV+pLI6Psqo2EJRGCYSgMRhuhflZTIZVmmKeqRgmlM17JS+16Ufe2xgqjMnGIqgzD9R5
	fCukEijfpU/EsGyl5Xj2mlJqjbAEuer055bWNMcRZ8+zhIy/2+Z8oG7gd1DuH8hZ/I2vW42PUf6
	mczL1wJ9mpCxVpyjacmXa+aiUtmba0NM91+ZRvPQGn0t5TT9tFNrS6Vmu1g5XUo6uWEcH039f85
	72X8fdSX47O87O3uQ=
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730504a91.62.1798023627573;
        Wed, 23 Dec 2026 03:00:27 -0800 (PST)
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr4730445a91.62.1798023626761;
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:04 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-monza_sensor-v2-2-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1557;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=a1cp8dwXc4aQuVQkH9jR5AAqHV3DEtVG2DRZbT6vaYo=;
 b=O5vsTVZ4Ek2i4ZY2HsUVXmc5wNlp5dhXXGwfyTm2zOJybL1BFTgABPLBOw08RihMRHmSJmuz0
 J/bg//NZDGFDWH8ObKlddBcWFshl2AwYF50/s0D01xS3QDG9fJYyenl
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: 1kThHmpdoAKllspP-lgQ-FJh2341WWzj
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2ba9cc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=eIGfae2yBcxxGB5RXN8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 1kThHmpdoAKllspP-lgQ-FJh2341WWzj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX3XgfxmjBd/zu
 iv07yTT7Bhl4ztnd9rAgBvaPzUs+P5o13ZeJS46vk7CGyMfjRVw1HbHD4I28C/LIstSmxTbEhwq
 cHN+arWUSJZu2eOIcQdnzvpcq/SWPVA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXw9bycXscbaTf
 vYOnXnbE0W5fgI++FS+JsbhI0YdStTcaZBYvmdJmHaprV8mH46RtbYdxDHBnZ4MJY2hDSCol9hm
 PGRKK+I2PN+QqHMeVBAN/0LcVAFJo80wsa6XoL8ElyNWIEeJUnIbDHNc36WnZryGnFJApvwN2oO
 UyWB5kBtA5X0MiMzEQDiYIh+SEwd5HdajQDL9Ya/gPsKhVR7HEU7eKt9j2GHerUGgUaTw17+UE5
 jkPQU3i70Q53kA3wqYzqSNBBNj5vAedP25wuBk+8CyzliyYxZ0dlKCp/ooScUp3tqZkb9+yCpOR
 mt+TpgpFPoB+qTdc3J5UXH8Uj0INY91pUI3ZHGah6wivIL9YhksRLsQVQjAE7D5GaZY6BIKrfAK
 8QyzLVSNfvrCK3Tb5NQKEPulgLIHETw1ILp+0jRtIWMAjPCwpI8wAlwJlNV1U9kjjsqAC0nKFQM
 ImG0kdA5a+AtLe0q6wA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030029_760181_95219BFF 
X-CRM114-Status: GOOD (  12.93  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 70df8f9e66129574c62ec7060742733898d26ad9..94c85b60115e84ea1d9f7e8473e791c38567fefd 100644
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


