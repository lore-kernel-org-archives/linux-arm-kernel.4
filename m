Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005AF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2pcpRGI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSrKwjab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=V2pcpRGI0opd/k
	eLZ9QuSI4qBtCW0p6AjFaODp+j/Uqrd7yyTSDj8M9VBP2hHSn9LP8nb0pcBFK2rGY46yFKBoOfJXZ
	h+34YFeqxOgOtv/a2R2PIfrUCPxNvc5r/VpAlpHAILTZ9hXR5VK+oqFsfEIWPRuXwnxufXdPHQSMS
	M45rGueyFDVY/Xh+Th+rF+fWc/AdppRioKjw9GNgJ4rn4OG7/3ti2NVMtkSxVhqD1GRQu2UODZ6pQ
	x08BZgryFqkAeaDYzqhYRftOx0rbdMRTbIIwsT3NEBXSWczsTZesSbeOXfjfGVCfWhLPny+7CFxNK
	M9yR6sXBBgj+RFkO1bLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtNg-00000002CTK-41ac;
	Sat, 02 Jan 2027 07:18:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtNe-00000002CSG-3R2j
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:18:24 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kHnM2108973
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr870cqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so7833156a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=KSrKwjab2WQuXhP0UIuDaBp0IszXK0eX6KA02i6utC0Hp/C312zBS86/ospqgvuFp7
         1mJRNHK+5gkMeWJUWmgnnHn3GU/ckAUixfPFkopFnFlPNaeadpC20/BD2sDyNxGTo/AP
         AX9MlhKD9J1/Vk8zWvJPVcYN4pRFpUE8PWRY3+EMw6ihUL9NFenOFRuCtiK9bminYIZz
         nISVS8TtM+Ef90bEyq2BQuxqVxAXD2rWviLu6CPO9/h4fstNPXqGY4phL+QVAP2l9bps
         HfBYbw/B3fGMYCHNjUzD05Qzz9E3SWqL6nzCEZPIVY4V2izupw0Hb1LuLvchAGlbAQRI
         kKLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=Ja61n3UnA+KI+zANvC77p3lEJXpeW1K8G1kjwefgdWYGvNjEIf/6YtoYmJCEnWxtBp
         /BK0vUXueYxoG26KkQfZmUy0jWWYxLplml1urz24dmv7sLxU6y6TJbjFNmYDAyA30n2/
         8vaxNe5OuEXiD10IPkxOBbS/cQf4pDFPUJJ/YEOvazhC7L1NpVeIgFhvHyesz/qzYU7G
         Ynvd2LhiqSwIlCJHagKMO1AiqAodjx5e2rhswaDUpXnSqzWeuX8+XnbPrsY6pExTwrnN
         PUUriJgGZPeoCl3TWe9Ttg5G2zAbjCYKOtOdPiZGVURGMKD4kVieoukgGvk3vGw6WVcz
         Y0Kg==
X-Forwarded-Encrypted: i=1; AL+hErFAMRdGTiHg/JCbBxcHxL/XE5r9voZWi7YDs/mWoJ0jMjRcoo58j/cw7TxddwVYwipN9MWA1Zd7uaJEr3rtHWMa@lists.infradead.org
X-Gm-Message-State: AB4q+uH4R+3+MGgu99oIc/O7JG0rw08+3oy99a+XJQxHqjIM+fv/Y3Oj
	PkrubGtf1xFQHxqlKEgIZ+siIy4MeR20IbfMAU2HrF6vZSCLflOmeGsopQRqM0GjNBDLiicysyG
	5qqUl4b2SXh/Foez3AxpABK/ShUO7PnZW4K75+m8FrCtcgRsmXT0tHFejJon9X9pfz5ozVQZv4l
	XG
X-Gm-Gg: AZFdTZfDMPkJhDyUtnKCZuqZFGmKK3PEfcWbkmCPq3R3gJ2v9nyQX4vj2m2Mjx6EOqA
	f39LpYCyONMCSkvPu1NrKy5hUh9zN8dLlX4qLfH6Zc3X6XGmIJ0DCWNp+qSMhztdGPLibpw3hIL
	H2GiJLowSnKmWTDkcfgZrUxX8biWTZzHqpyalPZFVreAJ8vVvgmMEQH8ndjFWLCizE43LxjoPMR
	/X8YK835bDUInHZHaRtvD4G3Jv07i/PfPoek4+g090JON0MEdZgurdQM0KG3BIyyjViHFWjwRkn
	DqZTN/vi+CIJpf7SLIE6/TFWlPRYP0paOxA7WFBcMmVstll4tQhYnxVVQGcuUZBZ8+Rk4GGKUY5
	lPvZCXhV2RWhnJa1t0CgaDtADGXR86dwzdgksxLR4YD1tibA+sgrcESXc94LyASpnbLqbpI0lIw
	1OIzpVOa393i4fsT836w==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680933a91.61.1798874300718;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: IDq5vAxCAwaA9zYERKv9Y4Qv7g-5B5Kb
X-Authority-Analysis: v=2.4 cv=MsLHeGae c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: IDq5vAxCAwaA9zYERKv9Y4Qv7g-5B5Kb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX3LqQNqH+52Rp
 sh3597rCKPVkefUIFiAl3+UJNl2XQONd0dDQzWf7g8CAlpwF+ZGZy5PcI1W00x8Z1tzPD+sJbbY
 1nnMNnWBFy/PA37lsbJpsvaHCzd2Gd1QQJbeEl36tFn+VpCqvkATjmGvBWkeFK3Iw1HDNt/kv8l
 +LmdspUnSboTB+afzBrTkIU0oIvUzAu7MaM6EbJvaQ23L3UX2lvguAiLBM8/R2F6tTRyg6spu4/
 NtjyWu/MPzUiGMI4FCIEsfLBblCoBmfTvzLvCWOUFrX9rbGO2qwCXE8kacwRGijDIZdBaVwUk1f
 ZnwA89v1qgkBXaJoh9vX/J3SKP/SLjRxGaHUTdln8GgrV2EEl9k4bK+RbtPVoqkp8IlVs0G5PHM
 6LoK2ABiG9Fn7ZHNcGwoWAgIpj5ImP1RV1P9WJFg+5Oc62oYwQzcOprmRN1hVNtmQ8B7hBHyqIr
 al6Vvwg1XyV0oOVLhfw==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX5RMvpFQTVzc8
 sbKEGPufDIrpuXToztSckMgUwURiCsJjP5ggG7vAQ/5QLs8tNJloZslgAhId88TwD0FjBBrfbeN
 0Bqav+u3qbrizpQb5hTcgyqhsxoGjKw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231823_005606_61CA060C 
X-CRM114-Status: GOOD (  14.78  )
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

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1


