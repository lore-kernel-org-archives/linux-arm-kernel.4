Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B4A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n0Qh1Ubz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6CN2pgp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GudYlTmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=; b=n0Qh1UbzyjXx1D
	LgmbokU67sHiWFIXvpMdc6AnTxfY9AvJjkG5h+lsvuhU5U/pW2/aJEVrkhRHJ4qaO/MldLO2nZzF+
	ID+1RyxHUxVMPpJHQNoCLU/RlFOJCEUpd5gAksbuNs6icB/4kFRcONs2Uj6Q3pa4aiRwD1d9EuNct
	37FxmQCW9cepMC0FLX3DXQyHDD7URZ/xMbi/qf2KB7rnM4sk7dfrIkrJyBkHJdnoubpuj5wkTzHNE
	1SoVP27ACPaorhAhAfmT1GsGclc2rZqhc+cu8q29AtQEp9bBuUFK27ExvaLHZxa2wrbJReMrU+93h
	kE2NP0q81A5LM72r8CCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYc-00000006Jyn-1x3V;
	Mon, 14 Dec 2026 06:29:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczYa-00000006Jxu-0fQ2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:29:09 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f4Lo051290
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:29:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=; b=B6CN2pgpIgRE+Ceq
	TLTcSIDBHZbw81klIiJJRO11CFDL/0TLmGjNtm6ykuM1tneBhu2vXKG9wBnJxChE
	sXZJiETr3MRMOOfvzu7fpS0L6hcCDYcYmp1+7u168yD0Dy0wb8g4ewvEB1AMYws2
	7KWBLWc/gfsCHwRIYvRNcdB0o9qoalnmlF028aP4Mysrx8yGHgnZ+5CtuI1f3XeR
	OgeGQcVE6KyALq57b+yAAkB60tI55zyG6IwGyPa2SYAAYHx6kcqFer6K8fS0KhBk
	tM7XSVb4Ypyk0yptxLSY37YPzyQKpq3r3qZ9vYJqr4tSfzfaqIGjqg4BTrAtxNOh
	bMfGDg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj34n6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:29:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17b9759d2so15837885ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 22:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229747; x=1797834547; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=GudYlTmRQVvhjkPJOaSSJ4PzUDKhEzbukzPQkJvV4kftEq1VM/tT6anLxaJqwzTZpC
         X4jJqcE6jk6fjpTIcsOTjPOgKw5/7j0o1B2GS5WSo95RhCrRQeUsCDFp0EyXLmZWeDR0
         e9HR1DGLCVk/asZ6ImD3Fn7NH1Pe9/7ilCGhnSZPRCSjeJKKM40xv2vbPH+3tKv670h2
         lZlbCZYPNFA1PrOgrOmdgg6NS9yZKRKf/kXuKminJw/MSVy9DhIPRt4sE7W1Y6yvFDpV
         /+RXrgkzrIBeypddK3yCm0mnGWKbIlUAZcdnjT5y0TiNZFmp4KrUK4oAv4L/ApnIRSLR
         svmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229747; x=1797834547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ag95/R3uXFHPg1R0rCIrV6/Src3BASDqQzI/QqiG/tI=;
        b=qznFws92xZ06YiiUlWnhPCiqLkjJu4Ro1Zrh0XjtGp6YDDYWkAjei1dSFu124i8xEI
         1yFAR5y8Zu0vYn2qgnvlqp/WWaRG2j9EP4glpFWKxzQITLm4G8D/FWO9rYcYYHwxEftv
         o95KjfbTtckJ2h4+5wnJFJdhIsSpU+0xj4k9+4+xifCGPAdbqVWEz/td2W3hBx1mzGkq
         oi0Uzpa6PUdb3zcsRvvz6g8Oppw/XVUzYzIzrBesvmTal10dIVb8jkBFOfIIPU6mf0MV
         pScKPW1s8GajNFJBwRFYpScHxID3QI+mWzEtuOY98mded+l6EGskAwD0aopbHXUmPgnf
         VzMw==
X-Forwarded-Encrypted: i=1; AL+hErHhrTxeg/1ArZCr19ss46up5DKtJfNIdGlZ3WcHd3ZUfePPyabzb60VX99kfsqB+Uojlggwkeh1R2z6RTLiJW0C@lists.infradead.org
X-Gm-Message-State: AB4q+uF2zFCcV++SyQcHIUbk7Fv8C1KjwAIbQ18Rqd96KCaCpO8kDWyz
	Xv6xZ+lvQUa1RsQCdw+vWLWJCc+ehv1+/KDmYOSgfCwiKvrYNLxGLf47fDPYjqpLWmfEuA2MuYo
	r8AdeNfuFRAvpzhBdht6CeznqlYGd/AJzAM3snZ10qCYAUcAlycEtFANkN3Q+FXKGLR9xb5tdt6
	6FUg==
X-Gm-Gg: AZFdTZdj/wRbnFe65FTWFtoHZ/FD5iPk1X4gTZjjK2xAyPlfgvl7Ty9yux8Quwq7P7z
	95iVASbiqY6UOzgQubvOsNagANETt52eB4Xeq6nl1hmCmPNrytG4cueLu66pqMvf8UVGA6b9uI0
	bjrtZnR7ZZwjXRnr0u5qn6A+DoUxkYtVZ8ujkf/si7U6iSE2gKdkJirwrUTZywa+EGeDQTK8l4U
	v6abhs+S4ZUQZ/QX1xKvHBS3TyrRR7UaC1CaL+TN/Yp2WcsoFbBuNtLIh5mF4QVkW0ejGNN/9me
	ZO9MS+I2XxxeQXMeXQ6yp/TFC7h76HDQoSntLCg9y45tJ3+OEpHmS0axlqU5Lv1ZsLkJXL113Za
	Ykc1NknYYJlmfHezSJ57rf1CeGIBi4WZgPvuQweM18d4afMTvdFezphoRgt8RQi1zRpknDUouVr
	rDkE5j+q3zxruyjw==
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048845ad.34.1797229746791;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
X-Received: by 2002:a17:903:2984:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f49f547231mr45048465ad.34.1797229746342;
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:29:06 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:42 +0530
Subject: [PATCH v5 2/2] arm64: dts: qcom: shikra: Add CPU idle states
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-shikra_lpm_addition-v5-2-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=5028;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=6o0a44B4yDjTi7ut4q0aU+MmkZ6HsZipN39mgd4l1WE=;
 b=fWzR3EaagJcJj/dGutRlCUxQ81WpZycvrsIprg334qRrv42SrFkjoMcbDV9lDIlu9/VaAo95b
 inpJHQ4ehS3CgI16bkavb9p08jdJ9puwX7AO1NPpOCetFuukuaxCI9O
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-GUID: Yj7lQkQburJuJ1SOLg7mSdEp38i0bB1h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX3vTHEZQjb1yd
 I35WE7hhVo+jArBUEnNJgI56VruuwfivtRFzFMsaxc1TAT+OSXYioi0oiMDAWIYL1TTn7ooGrQz
 491C+iZQR2v2AOQIXqm8dhwdumkDxETqWFr6CXDhGePBy+Iy+a284Srzrz9fX7uQET+zE1aVLTd
 7XLK686gkw6/A1n6BoDC+sy372Sq6iKxT+3Yvq1/qUneeFcYWvWC9hjSpkkcPMzlruFJf4mBSEP
 AcTLooUD+/yfkghxVCZ/jfK42SabG7dDE5pXvPG4v0fswIfLQHg6rvHTfGscHESdjCwkc4cIWVe
 m3FJMPC3mv4UikoKSVHVQ09egZwQmUT//45xeStVDss4kwhLUCfXqk9bVyNMK9Kmg1W2mUoXgLN
 ZPe/SC7DzDmLGV7lkF0b5TdN2Kg/FFrjmSpZLx98sxUs80RXc1GOXaT+dIUAyN0y7CG/wMTaI6w
 GkqoyP9D473uZwS9x7Q==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f8cb3 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oZC7bev9MFt5y4JAElUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX46o9RvRsJIQ0
 mPghdtJ9+uTL5ojLeWzMQBFPinpnVBuD/K9I3lku4TLSbrwVdLuqSEfInFwQw1fpjMG6DYQgKbT
 KoNkbr3n+nrqoADGFMRV9TnboMVBmF8=
X-Proofpoint-ORIG-GUID: Yj7lQkQburJuJ1SOLg7mSdEp38i0bB1h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_222908_246389_BD5640F1 
X-CRM114-Status: GOOD (  16.67  )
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

Add idle states for the CPUs as well as the whole cluster. This enables
deeper-than-WFI cpuidle.

Remove #power-domain-cells from MPM device so that the driver follows the
cpu_pm notifications path to handle RPM notification. This avoids other
probe dependencies that arise due to MPM being a power domain provider.

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 93 +++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 4e5bc9e17c8ed8914733ac9fdc9b69128b40216e..74be82ae50d16c7dcc7bc7af4deb28794efd47e8 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -40,6 +40,8 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x0>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -50,6 +52,8 @@ cpu1: cpu@100 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x100>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -60,6 +64,8 @@ cpu2: cpu@200 {
 			compatible = "arm,cortex-a55";
 			reg = <0x0 0x200>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 			next-level-cache = <&l3>;
 			capacity-dmips-mhz = <1024>;
 			dynamic-power-coefficient = <100>;
@@ -70,6 +76,8 @@ cpu3: cpu@300 {
 			compatible = "arm,cortex-a78c";
 			reg = <0x0 0x300>;
 			enable-method = "psci";
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 			next-level-cache = <&l2_3>;
 			capacity-dmips-mhz = <1946>;
 			dynamic-power-coefficient = <489>;
@@ -105,6 +113,61 @@ core0 {
 			};
 		};
 
+		idle-states {
+			entry-method = "psci";
+
+			little_cpu_sleep_0: cpu-sleep-0-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <549>;
+				exit-latency-us = <901>;
+				min-residency-us = <1774>;
+				local-timer-stop;
+			};
+
+			little_cpu_sleep_1: cpu-sleep-0-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "little-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <702>;
+				exit-latency-us = <915>;
+				min-residency-us = <4001>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_0: cpu-sleep-1-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <523>;
+				exit-latency-us = <1244>;
+				min-residency-us = <2207>;
+				local-timer-stop;
+			};
+
+			big_cpu_sleep_1: cpu-sleep-1-1 {
+				compatible = "arm,idle-state";
+				idle-state-name = "big-pll-power-down";
+				arm,psci-suspend-param = <0x40000004>;
+				entry-latency-us = <526>;
+				exit-latency-us = <1854>;
+				min-residency-us = <5555>;
+				local-timer-stop;
+			};
+		};
+
+		domain_idle_states: domain-idle-states {
+			cluster_sleep_apss_off: cluster-sleep-0 {
+				compatible = "domain-idle-state";
+				idle-state-name = "cluster-power-down";
+				arm,psci-suspend-param = <0x41000044>;
+				entry-latency-us = <2752>;
+				exit-latency-us = <3038>;
+				min-residency-us = <6118>;
+			};
+		};
+
 		l3: l3-cache {
 			compatible = "cache";
 			cache-level = <3>;
@@ -144,6 +207,35 @@ pmu-a78c {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>, <&little_cpu_sleep_1>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>, <&big_cpu_sleep_1>;
+		};
+
+		cluster_pd: power-domain-cluster {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_sleep_apss_off>;
+		};
 	};
 
 	rpm: remoteproc {
@@ -217,7 +309,6 @@ mpm: interrupt-controller {
 			mboxes = <&apcs_glb 1>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
-			#power-domain-cells = <0>;
 			interrupt-parent = <&intc>;
 			qcom,mpm-pin-count = <96>;
 			qcom,mpm-pin-map = <2 275>,  /* TSENS0 uplow */

-- 
2.34.1


