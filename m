Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9A2606A686
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KKfaOfYK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRhTtthm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=; b=KKfaOfYK5CAaVZ
	/13X0yDPwDouclAO3ARn00AXdx1GaibCyOR5kbByyuznV+2gQbdoAF0hFIBVhx0vXJ+rQ0LMJ+urL
	fAVYxPR1o1Y09I/+k0L7Eyc83mPqnP02g36U4aDTaQqKAp0uIdAuwMA7ceqh3SaPOZ8cXPPQBRQdv
	BpY5cLNNh38VfKYp+HD7vTI6UwK6/J3NVKvMhPe/+DkktCWoIvz5vbk6u2XHT6NTrWH5DF4KFnVvs
	GBmAWpWY3BRHymgiLgzfllwRF7cgHsYnNZyDdirawCUOZSO7l9Mqhg4xDsgqY37T2IxQh6oUVsEVl
	zgUu5A7X8h3nLrEUCBCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtO0-00000002Ccg-0Gud;
	Sat, 02 Jan 2027 07:18:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtNw-00000002Caj-2DBr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:18:43 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kJcQ578816
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 07:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=; b=F9KHbFu6rkael3wm
	9DBYPhhkEz3n1CC/dTHJm2ILHgYQY6+NZrnX8FAWVh7t7jIUGy/4beou1bq08g5e
	td9v1XnKw73mqIm8FEkYSfR/Lz4S7VQCiRiVafSdMF6wV7RwHN5uUbZzcU4Yqkn+
	2y0+maLN3h0T+Bp3htD7TfDlLhM9Gf/08PFmM1g8/I0MkydbLEKfNGPyuDogVZCj
	XSvb+uUefHPDgKtm3xxXSoLg5VDVBIPLVyioem/PUEwSJvkSV8R9TL0O49kfXe5k
	SoPMWwa/m3jnldxsC4UHNLKhtY1pumO/cMVW7H3ODeB9zs+TQNszaAf5lVSOhRq7
	kC+kgQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsm8g9ce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 07:18:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so2707742b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874318; x=1799479118; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=hRhTtthmkUNas82n8gnfTzxUQ0LyTsR0nf0D0EqckQBkQqkY4bUzgskvP58ZybWw0A
         yXfjIUpg1+VVcMOudznJedvgI2tHDqUu8b3UzcwUY845dlZGxVnCcDNeTIfj5fiZotRk
         848NRrWPEP2RWV9MQ3wNLX3KEU7OhSRAxhJQ+FgxceHY2KdHAZIoDA6XkopZxxgNTeFr
         yXwCyeYfiZgmkKuJ1xRfEWi4c9KQf6DpvgWsUAnMzQHVAl7U3URpFqyHz5UIzr49n8Yz
         palX2LZGVlSdrKTTc5m+QoaFfGonCXVX/hOxht7U2H8wAQqLFmbR7tWCjEwKibB0OHUI
         DNbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874318; x=1799479118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=gvLD07DoqpHPcosR01XHe9l9ZLv8CFidcwSoiWRuKzHyNE/au7trKHxXhfevMq5nyA
         /if5S8rhgTCb0NAODxxUjxxjGpO+SvUskAb1GSJcTlbXLmhwdoBGYwu0NDU8TN0MsY3y
         aeizes/du/2eWs9CEiPTJ0K7oAV1TAngU1Hy6lWZoaKgtV3xhNmJuGJeHPKZfw0ePFZm
         GMwe2lSUPJm7GQPvmO7kiHywUhRObsFhmYC1E6YBItllPM7OUcP6eb4HoNxNItFFtJG/
         NaOVjcU075VNgsU5IPfLsT+CYQF9k87Gmmm603Sp8YeDJkLqkAsGFzNVCb3dOW/JBKvx
         sBFw==
X-Forwarded-Encrypted: i=1; AL+hErGvZx0At/PI+lB9GoEXkzTN6fF5jpw4FdaNG93LgdDBO5hAhSrr3pRW8UhhZ+uCh+FpHClwoG5ICj5W620GsqQB@lists.infradead.org
X-Gm-Message-State: AB4q+uEdUNIHmWEcFJaJyCnF7jNtwsHrE+Ub0cN3z3psYnQ1hlbZMFj+
	pRqWiozIwM/m2k8JNvArqlnXNRg/gGzHJmE7AjgWXLvvJklUk+armGn8+M0HvF3/ky8W2XT1umm
	m4+sFa7wQbMf1/ODeT1nF7BuENAAVye0NpGqfR24zEd3aybJpyjRDQRZRsCIUWnkBPqRhRbQVyr
	Vm
X-Gm-Gg: AZFdTZe8Bg9WmicwmgC6G7bYLjSjeh6QY92jGHW1b/ctfRVxddJVHCxEH9qa2hFa3qa
	3obq7wNEMQN/ks8YkU3du7tW8J0uIkvvbmUACYPjFaVz+KRbbbjltVOyi5qKwt4SQHz/0+sCwOY
	a2HjzrBH1xq+CxfrtVltdKyt9uorTzHCVm2OgHirtB243d4d7+ABhWNR4TTa9W8UyW6SBfzphVj
	k9IPtMHaNbr6qI5nDErPQkJK0xcmJVxpNy9aFrrYOfGgMJtYqAvfeVYMPDedZ/6+M5EyPIUuLQV
	8HUeJXGHkHiP8TpJqKgVuWEhmE9lI6niC7zQ+ZsTX23p0U9zfz/ZF1IpodgMWMspHwntmG+Q9YF
	+Y8pGgc6ctcCmBLebz6fiN9v5fL89k4Sig5cCbl4uU7Qv9NZMxjEcc/HUO1aQvBkwDppSbZoTAk
	Y9yXeczXETnOI/RyuKDA==
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978091b3a.30.1798874318246;
        Fri, 01 Jan 2027 23:18:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978062b3a.30.1798874317617;
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:43 +0530
Subject: [PATCH v18 3/6] reboot: add parsable tokens for power state change
 reasons
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-pscrr-framework-v18-3-51cecce4faf5@oss.qualcomm.com>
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
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX9/LfVqnMfGp1
 gY5WGOtXDjrFFXq1qa/l71y4Y+JeVySLcWCqDz95phCOIej2Ibcqb+7wdR8xSoEXVYmzvTcyDrV
 9AFxLe32vzpNyLqo0qKvUZLljKE7KZ8VxG+hrnY+wDPtSzBEZT2t4TuaBU17XHjj8KexR0U4BVh
 uFkID9CcrKm+gkMYlCiHRdgTe/fqkoCABXIoy8bwdByfbzWEkd3/f9js0K7HhzS2R3MsJr2h0ok
 WXB/DP5COhnf1likgGavMH7yShATcTlIDRt2D1bbC+d3sgKsRRJM8iIyo8xpoR22ecj05/oPWF9
 BNdVAIWHyNi3kKOrX3/RU7cnv4Jig0FEuZ3wrEr/cPUuvsjZa5ecNKX3MqEAmE+fP8Sm/kTJFNy
 2gunyemlVS1ns065y4Xmv/v//co7GB6SZ0xq3RgHfYLSs1yfSfwu+pKpLGJkA4P4SwgfjpnK9Bs
 5QATnADdnVALeOTiZPw==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX24ArLRxMHBno
 lM+TlDwqMjXDLybzhikbYBnGJGmE62saegGoOkj8V7P5Ir1Sck6k6uX54bi+j+K7gYUU85vYuXz
 deYDC5/uiEkcNdNftpUSHcJ8TpJhxOg=
X-Proofpoint-GUID: _0gB08oKxNBFDwOM7fGnexSVQyuNFC8n
X-Authority-Analysis: v=2.4 cv=M//YuCws c=1 sm=1 tr=0 ts=6b38a4cf cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=0cSYWeX8DinV4I8qkw8A:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: _0gB08oKxNBFDwOM7fGnexSVQyuNFC8n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 bulkscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231840_709266_4E43E8FF 
X-CRM114-Status: GOOD (  24.12  )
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

psc_reason_to_str() returns human-readable labels that contain spaces
(e.g. "over temperature"). Those are fine for logs but unusable as
values in a space-separated sysfs list or as a write target.

Extend the single reason descriptor table with a stable, space-free
token next to the existing label, and add psc_reason_to_token() and
psc_reason_from_token() so consumers can emit and parse reasons without
inventing their own string table.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
- Add Reviewed-by tag from Daniel Lezcano.

changes v15:
- Add Reviewed-by tags from Matti Vaittinen.

changes v12:
- new patch
---
 include/linux/reboot.h |  2 ++
 kernel/reboot.c        | 77 +++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 63 insertions(+), 16 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index 190b5838fda1..b0fac2258413 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -244,6 +244,8 @@ enum psc_reason {
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
+const char *psc_reason_to_token(enum psc_reason reason);
+int psc_reason_from_token(const char *token, enum psc_reason *reason);
 
 /**
  * enum hw_protection_action - Hardware protection action
diff --git a/kernel/reboot.c b/kernel/reboot.c
index 53a095553827..b93da3ebe96f 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -1099,34 +1099,79 @@ void set_psc_reason(enum psc_reason reason)
 }
 EXPORT_SYMBOL_GPL(set_psc_reason);
 
-static const char * const pscr_reason_strs[] = {
-	[PSCR_UNKNOWN]            = POWER_ON_REASON_UNKNOWN,
-	[PSCR_UNDER_VOLTAGE]      = POWER_ON_REASON_BROWN_OUT,
-	[PSCR_OVER_CURRENT]       = POWER_ON_REASON_OVER_CURRENT,
-	[PSCR_REGULATOR_FAILURE]  = POWER_ON_REASON_REGULATOR_FAILURE,
-	[PSCR_OVER_TEMPERATURE]   = POWER_ON_REASON_OVER_TEMPERATURE,
-	[PSCR_EC_PANIC]           = POWER_ON_REASON_EC_PANIC,
+/**
+ * struct psc_reason_desc - Descriptor for a power state change reason.
+ * @token: Stable, parsable identifier without spaces (e.g. "over-temperature").
+ *	   Suitable for use in sysfs values and as a user/kernel contract.
+ * @label: Human-readable description (e.g. "over temperature"), for logs.
+ */
+struct psc_reason_desc {
+	const char *token;
+	const char *label;
+};
+
+static const struct psc_reason_desc psc_reason_descs[] = {
+	[PSCR_UNKNOWN]		 = { "unknown",		  POWER_ON_REASON_UNKNOWN },
+	[PSCR_UNDER_VOLTAGE]	 = { "under-voltage",	  POWER_ON_REASON_BROWN_OUT },
+	[PSCR_OVER_CURRENT]	 = { "over-current",	  POWER_ON_REASON_OVER_CURRENT },
+	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
+	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
+	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
 };
 
 /**
- * psc_reason_to_str - Converts a power state change reason enum to a string.
- * @reason: The `psc_reason` enum value to be converted.
- *
- * This function provides a human-readable string representation of the power
- * state change reason, making it easier to interpret logs and debug messages.
+ * psc_reason_to_str - Human-readable label for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
  *
- * Return:
- * - A string corresponding to the given `psc_reason` value.
- * - `"Invalid reason"` if the value is not recognized.
+ * Return: The label string, or "Invalid reason" if @reason is out of range.
+ * For a stable, parsable form use psc_reason_to_token() instead.
  */
 const char *psc_reason_to_str(enum psc_reason reason)
 {
 	if (reason < 0 || reason >= PSCR_REASON_COUNT)
 		return "Invalid reason";
-	return pscr_reason_strs[reason];
+	return psc_reason_descs[reason].label;
 }
 EXPORT_SYMBOL_GPL(psc_reason_to_str);
 
+/**
+ * psc_reason_to_token - Stable, parsable token for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
+ *
+ * Return: The token string (no spaces), or "invalid" if @reason is out of
+ * range. Round-trips with psc_reason_from_token().
+ */
+const char *psc_reason_to_token(enum psc_reason reason)
+{
+	if (reason < 0 || reason >= PSCR_REASON_COUNT)
+		return "invalid";
+	return psc_reason_descs[reason].token;
+}
+EXPORT_SYMBOL_GPL(psc_reason_to_token);
+
+/**
+ * psc_reason_from_token - Parse a reason token into a `psc_reason` value.
+ * @token: A token as returned by psc_reason_to_token(). A trailing newline is
+ *	   tolerated.
+ * @reason: Output; set on success.
+ *
+ * Return: 0 on success or -EINVAL if @token matches no known reason.
+ */
+int psc_reason_from_token(const char *token, enum psc_reason *reason)
+{
+	int i;
+
+	for (i = 0; i < PSCR_REASON_COUNT; i++) {
+		if (sysfs_streq(token, psc_reason_descs[i].token)) {
+			*reason = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(psc_reason_from_token);
+
 /**
  * __hw_protection_trigger - Trigger an emergency system shutdown or reboot
  *

-- 
2.34.1


