Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F673606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iQpzNBIi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W0a5xXSW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=iQpzNBIiU2HPCl
	XVweTT8oNS1X/qQsz/EFKv9X22bXW1UnS2DFrXBrrV5c8PzDjSxxjc2PzRvTYaRYnW+i8nSs2cJUy
	K9XTNdIRPLocEB/fOGoU32ENdJio57GDDJre0fF9dTjm+jdrJUiyaC2V0txDiOL13/wFCncRklOik
	epumfZDFoKZ/+zZHccam/TtpGlqsc+iwUr5DkL1FfsfdqKBbmylVHD77O6k7IuinH59shRR4r04QO
	6avHQFVNMqMu+P+CKg06sqhFQqAfNu6P5MFXaslm/HNlCCjwc5G2GiDaAscqfuuq4qnnoJT0/fYe4
	S5PVdmTn35ZOhanctl4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK59-0000000D1kQ-0nan;
	Wed, 23 Dec 2026 11:00:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgK51-0000000D1j7-0Izh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 11:00:27 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN963v6985899
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=UmoqIG++NAhrF5JB
	U3HG7yfkFA6QGr+G0ZmbilgseVENGen7yV49/OIevloCjRJULtp9wfJ2o8+XjBaN
	8sWJg/uImHXaRsPPB7fuuc9zXE1zQ3UuglU/HGuRk5DgO+joOskhw16oQiOx+ezi
	qTo6BgbPsLxJskh3vmGPd7gXlzXpRlhwZv9683TezOdnRXueo0NAnXfCYXw3zBd/
	g0MHItEjMhU0i0g2FruAIBTG7vORv3vDElw2v10nYVuyOVnLBhh6L8CU7QsIYiJk
	3WpeDlkoRc+LkmW6syB25qRdal6OnaI9TAzvPL1PwKp580hDgvwU8I7Z+Ln+AShU
	2eyouA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegcjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 11:00:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so77661a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 03:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023622; x=1798628422; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=W0a5xXSWsDjZtn3kEz2mrlxTlkRKCJQrSdDf+C8PHRGcCzfeiR9z3J3r1y2WoDkhVl
         57aayyR5Nfb89bm85fFmTFtJHKzfAwJiTO+SU3lhMSKivqJHThzrPcAx2TDRToA5nkks
         CX460oMS35nLhRjPQOC9wlp/bRsWumWv3jLnz1l4WOt6wVNPtjl95D36vIkqWzBB09KD
         8pI7Y6p4VL+Rwfwp2U2jfsJeWUqmNmjB/ozdldfHxldVwA1uHO4Iyn5Lm/36DR52NK9F
         o5ky36mO49fxt7yuOV/VpexMJg0okIxqcJez8omdbVwochWtgpWLSkKSg4eaKNcsO0A1
         lVog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023622; x=1798628422;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=MnpBYtho7FvizFlpyqV9/aKWq1I0fKUy6ONrUVLjPXrbaOTiSo9nKGK8lSByHZRrQo
         +tnog76eC10PxCX9lZXDNGAYLh+Qc2PAB0VIu2ECjwwxaeyEVUkd70Cw5nfe+qrmUAPV
         9VOpOgEZl5Yvb4c8jydkLea269LoV6nyZQmnST4VfF3W0wkEC2GOFkkaTwyThQEbF+jS
         hQja6ISaIhAqgT5uQxEjyrBkU0fqurdz+340TejeuDy/idHlvnzL5Mo3jkjzHqD7m+y5
         rg7cIJ74VpOgX6AhbQmqfO+Qfv63RboIndUC4TCa2RHCEY/qL7TYY7ZJoctQC3tE/9wE
         v0cw==
X-Forwarded-Encrypted: i=1; AL+hErHX9MF7DrgUv7JDI/tQ8URkoEwAIT56g1EQgIaggvUiq2kHObJwMMsLEPjk4d2p5eDmFeZ0WFr9TqXE7joJey3n@lists.infradead.org
X-Gm-Message-State: AB4q+uEknK4B1uTTyRbeVcAa9P2oFF2s7/wTIcvlto/CHYWRKwWsdGNr
	SDZCcQnqRztWANExqvbVnGDgRjOlTJWEAkGEVRSTn0qteUVkzJci/c3TVChxzjdgDWsraHUiC7Q
	riB2vNNhmJAfaaJeZA2kfCEdmshE6WOS4T3PSs0CT8huzZg01LBO9HyPX7zL1ML+I4NceD976mr
	hQwA==
X-Gm-Gg: AZFdTZei5dQr5XuupG0Houfo6lnbKNxR4DEbXpRCoS8eJ1rwPxMjkJQQc5qX/vuNewJ
	0m72XllmBU/GRHYf1sbwg3BhEMQ259fIKAXgv+CAb/xWF3YNy97jVI5HV8yZKKxwid0K777rjkM
	3BWhLsPw1NMJ5UOzwXtAYhZPPgE+t+f/U2heGXTmRR5q0dwaGX33r/N7jjTljTCHmmo7ZOwjJJ+
	ZUiPpf7pJzaXqR/GiZj6K3H5MDcU2a+ArRXeI9HOaQYT3DtG2Et8/pZRJ1nA9l83Hc6DZXvUMsF
	MHjj1aosJb5VqJ2LBx9GusNVdsPZYuTDNJPYst4iVoO5wXShjoDoZBBH8TJqu/XhA0Vk4dPqC5r
	YlOScT0fTt3Ne7NKYY9mVp8JZkyLOlxC882mjAp1jgZ4udPwnD/yrCEDULtC9TUVvMQilizBMOI
	hSD65DowHnSIJEMUY=
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210793a91.11.1798023620421;
        Wed, 23 Dec 2026 03:00:20 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210718a91.11.1798023619574;
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:03 +0530
Subject: [PATCH v2 1/3] arm64: dts: qcom: monaco-arduino-monza: Fix camera
 GPIO line name for Monza
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-monza_sensor-v2-1-b1abc59269db@oss.qualcomm.com>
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
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1667;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=GHL8H5k+hcB92I0Y0n/3KyBEo+opB21hOPZAXS0/gOk=;
 b=1gH8gMHr7MexQ5CvSWQLwRPg11P8FYkFy+SQFeO/HVI5Sc2f2P+HRGMaoH8QUwNabu8v+WHRg
 c19P3Oy9GX8Dw25yCpwrOjw+lS7E1XXwGZz3Waj01wd9lZTC+9kWB8P
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ba9c6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BkV1-k2FpCErq2zs4woA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: rZHkYXCZ-ZPA3lR_kN37mSor5cJIkm2a
X-Proofpoint-GUID: rZHkYXCZ-ZPA3lR_kN37mSor5cJIkm2a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXzqfhxf2FejkC
 dD3J7W4WwsmN1ot7JmSqJmJkT+/1rSjSp86NFkAlwu4qQGLDNWCdjN/2vdSFMTn33MnlBpM/S22
 ohd1A1N9FW5fmF6HRGS7XI9i8muqDx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX4crUYhQkAXyc
 Yi/8UUK9oCBQfODXpG5j5VU3Y3Vn6VD0FXzM1u72ilkg0T+bYXEu+TDR7HLANo1W7zR60KmqHIP
 8GcAVKofZNNbnJDJxoveaov/chnqRAYcNwsBntkhiW467dl00o3AZsl1GX0hN2XLhvzsVdvK/ro
 l/tTFoTD/ZZQBWk38es02+vsel8JlxGHAJ7iWgREX6jmbOmaj35DqyfEsD8bHSXQDhjRiW2cN7q
 z0JwcnJtECbk2bRIEYEGgJLCWqAcfMlWesyCGbr7LXBd5ezu7hJChIuDMUcajXBEEcFwd6UjhHK
 oIcdHeMl1E5xHxy3VwnUnsU7Z/NlULqQ2DjWacq/QBKdBCURqfSAYtD3UvH413RVU0V7b+cjTF8
 vjKccWj48nmtuOx/tNBpBr+0YpsFMC+nfXZOl/pVmeoLngsZUbkAUEWhnWCayEok9swbt5Dvt+c
 xur+AvjY/+ZcCS2hq6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030025_126168_1C0D654D 
X-CRM114-Status: GOOD (  13.72  )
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

Camera 0 reset is wired to TLMM GPIO64 on Monza, but the GPIO line
name table labels GPIO65 as FLAT0_P17_GPIO. Move the line name to
GPIO64 so the debug metadata matches the actual board wiring.

Fixes: ab10953c2678 ("arm64: dts: qcom: monaco-arduino-monza: Add GPIO line names")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-276852@kernel.org/
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..70df8f9e66129574c62ec7060742733898d26ad9 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -639,8 +639,8 @@ &tlmm {
 			  "", "", "MCU_BOOT0", "CYPD_SWCLK", "",
 			  "", "", "FORCE_USB_BOOT", "", "",
 			  "", "", "JMEDIA_SOC_CC0_SDA", "JMEDIA_SOC_CC0_SCL", "JMEDIA_SOC_CC1_SDA",
-			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "",
-			  "FLAT0_P17_GPIO", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
+			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "FLAT0_P17_GPIO",
+			  "", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
 			  "MCU_PA13_SWDIO", "MCU_PA14_SWCLK", "", "JMISC_SOC_GPIO_0", "JMISC_SOC_GPIO_1",
 			  "FLAT1_P17_GPIO", "", "JHAT_P32_PWM0", "MCU_NRST", "USER_BUTTON",
 			  "JHAT_P31_GPIO", "JHAT_P33_GPIO",  "FLAT2_P17_GPIO", "JHAT_P07_GPCLK0", "JHAT_P36_UART_CTS",

-- 
2.34.1


