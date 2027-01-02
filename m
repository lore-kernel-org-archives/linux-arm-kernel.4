Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7667E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DLvl3WDn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mnd4BhpU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=; b=DLvl3WDnwPKVpF
	4/2upsPyaxC9Td4QJXZ3LSaVKiqGBlgjkYNhETYQTnW7ZNRU4kr00WRH0MZXiimYD4nZeL1PVDj/C
	ZzLhlsDp/AkQOIScNfjGtCndC5Ouq2eup+9DbpsG64PDQ1Oxgu9qXduYibtFcDyeOYegZuIfj+FaR
	YawPLcrexWtdm3XnJc/PqKatGKeP1JZ0D8Rt2IiEVO54JChvZpMYEnu/++nAZSG2ua07ffC8II6a4
	3j5eco2qyLaMdxkacM5EZ79UXvjiC8rsO2CCLCFmg9rWPqHlyk7JjgouhQRGIzkF6H82tmPMLod5o
	4NBZ1tY5NBIM3HH6Vnvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtO7-00000002Cg1-13DC;
	Sat, 02 Jan 2027 07:18:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtO4-00000002Cer-2ywl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:18:50 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kKZU2845453
	for <linux-arm-kernel@lists.infradead.org>; Sat, 2 Jan 2027 07:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=; b=Rm5ofsNqPLIS+TMQ
	+/4b4BpyjKmBSMBUrV2qWVWWatJmzCcFcCT5C/ttjwW/8waty1msihgRkenoUqnF
	YkfNycrBAr8h10RqcGtIZiaegudaxnVwPyTVrYfLfLbXgoM3en6SFgKyzpy0jxVP
	HBIZvGitIGcp0SYnpdBl5DtiQTOJD4Zgihh1hbZEfIwRCH5KSqlbTqo03hU6rU80
	9g8pYJKHxMnvYPt4XLXNokNuyl9NsPOqFcqZ4djBUc929ha3CxW904/VW7FUtzgU
	68WZZkAGe1m7zGNwFcEd8EBig30ieFXhBB8377GGOGUzczhHfVD8QBPnSeLXJ26E
	EYqPQw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrtygb6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 07:18:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eab13d75efso5170147b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874327; x=1799479127; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=Mnd4BhpUXZWlofv84RDcdnq/bqZqaQlWDHZbScNnu27GbggZzqd+QEOn/DM/VXKCNZ
         Zsm7ImApVFIRmCGNhIyoR4hODPZmJVHKBk1Wi6SeJQbfkPA9DSQC27q++EiK1Op/VIri
         2+PE5ZpGJP/LwLGnA+YKCIZvWsgeUw+BAnuNhs1UYjV4MWGPHUGQCnVG/AC6iA/T04RQ
         WB68nV8YfwBtrk/yrosWVAhXMCXV8u2MfqSxVen9E0ZrvdOl9ysRuLT8u7rOLLZmp6sy
         Cd2QdwBcid6OLquGk0GNSWT9Q4sFWp0R4zxPYJIYvin0uBii2DmzMZI07AEEajTuJUtH
         jVnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874327; x=1799479127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=CROndiQSgwKAFujrxcLSGKp6NNgx7EiFRXHWrTJ2KZSQFSVy4TgawFDoGcQGD3ir+/
         jM+OdmVtwjL6yo8IxVMMHquGvO/4KVfUUPZ+Er6ACfgfC/wdLaF9EwkhhFGtDOU0ZfSt
         65TsYlxzB7AJ4GHfMRk/wNvOs5WN5Wo2942boIxvBR4CWtYhOox5v/dt4zcHjmKEEb6F
         k59d+OZTB9mLPJmUZeU9BBsrclXcAW9MnXKeS1BR9hZp/yPIPMbft8Zxp1wvcNKTduNZ
         fxCELSRiYKlt0ovINpEO+SRIu9hoAfxGcOB6W/CNiiHcVit0+VSJuVNayN+oUcAXJUbD
         5IgA==
X-Forwarded-Encrypted: i=1; AL+hErG4B/PsSH0m9YJ2tO5UferC/lQwnozIga9EghOkX7Xy64WkDwh2q1T3ABm1y+Ey6P3FI97KDp5dcT7YAKnLHlK7@lists.infradead.org
X-Gm-Message-State: AB4q+uESSXMqMdjqe3nDGv55NFD9lP6xegsTvShmDDFJNKFrGKUmVJcE
	2ZwGcZkK41qZAeFnBm/7wW/VXIO/lisOEaBueAdGPTqxc7Hy4Fls9d7yraNyF7X8ubzyaGg3gjp
	hzGaloUb3Eg6iH/993IaG7NCzKapAaBgsh1ljpyQqymcwDjA0wXyidOfsjk0Azf4SKqFle9Fx8v
	V1
X-Gm-Gg: AZFdTZdEk+V7psHl3xjePjQ5DnZOpbAynGKjJkW/DpN76zlWCByHc/AfcH0psB3a42H
	B4Qykj+o9j4M1tl5v9Gix10jXiFohfWnVLs1sbjqrOAt+iBrlAp0r1e4Q0KwjbBdm8jvgMaXBbI
	2/sEQHIlyo7k5DOIvlaXxKQ5PlmM0Vu37UTHZDvrAOj6ot7x1fkNeWyoaGeMSpT6bKO6LJrKItK
	mVeoBdjULFdyFKhTU9mBzXfXZ+7PP7oo4Ac16P1ZJYO5gCF2trmN3ulcxHrEHJm+YZSF6utGWfa
	wEXfBwSdtC8cMfU2BrvL1B2HdcvLV5WBMsVsKr8kDQc/MdIljArcYFQFNHk6pBcSqh7S641b9PG
	9DEJN/vmmmiS9p/NJq4rw8RUux1L/Y+SfJbZD4u20hIQHRmoIuIwNYJl4AOeeWAZzQ4CZykZprx
	rCWuy4DxJU9YEYN/fv2A==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555646b3a.10.1798874326592;
        Fri, 01 Jan 2027 23:18:46 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555621b3a.10.1798874325926;
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:44 +0530
Subject: [PATCH v18 4/6] reboot: extend psc_reason with power-on and reset
 causes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-pscrr-framework-v18-4-51cecce4faf5@oss.qualcomm.com>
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
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX4KU2UUHj0jHs
 oiXlF7MRPKG3Ka55/UxJg9chOLf5SOhIZoedoGNn9XgcYo41H2K2p73s3M6uxdpHzfKSK2gyobb
 /PvLFP5HUqPwjTscDjzQ384jipkm6pCjrAbuV8Imd8V3ajxnkj6JiF+jsROsJhESz9CnYKY7mpB
 3ut9TC5hd0G5oAk/7koNTIfdhk+k4bRh1dzkssLqSmbJFirX5rZUlhEEVv2iw7N+MjCcUeX7Zt8
 Brh9RW0JZzaYVWHIxf2+BMoZKcJlElxMQMyZ0miuVbWIo7albUl9JhuPP2SSlHbp+5rbO1HJuN4
 MSY9coLkfTMLQq5QdJKV6sy593Z/jCiwmCH7cskBE8zx6XYMAvvdBiJgZIzagMB/lNhJ+99ro7v
 0DkdXf2FpcuCY1p0gmkYUA8PjQiOT2AH0O4pSP2jbVimeivxF6WjBBkA3d2nuruAsrvyqmqdwRa
 v5DDvLkCk8LD2mwiN5w==
X-Proofpoint-GUID: k31uf5LSz10x2WJ6lomId-nbRi-ecyKF
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX+1HsqQIRxzP/
 R+q+jOSAV1AHizvhnhgzStDcQrLVl61uh8fpZO6sOFhHlfmDCPc7Q38avhqFIJzgGA2dtUlsUW5
 BYAnroBbmueS6KaSt29n+cLPVMykO8Y=
X-Proofpoint-ORIG-GUID: k31uf5LSz10x2WJ6lomId-nbRi-ecyKF
X-Authority-Analysis: v=2.4 cv=K9W3jCWI c=1 sm=1 tr=0 ts=6b38a4d7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=Vje9-6R8i_NmrIIDdkYA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0
 bulkscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231848_878639_F42D8AD4 
X-CRM114-Status: GOOD (  20.93  )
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

psc_reason covered only the protection reasons. Extend it to mirror the
full POWER_ON_REASON_* vocabulary - power-on, watchdog, software,
external, RTC, reset button, CPU clock and crystal failures - so a
provider can report why the system last powered on, not only why it was
shut down. New values are appended to keep the existing numeric ABI.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
changes v15:
- add a static_assert() tying ARRAY_SIZE(psc_reason_descs) to
  PSCR_REASON_COUNT, so a future enum addition without a matching
  table entry fails the build instead of silently reading a hole
  (Matti Vaittinen)
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- new patch
---
 include/linux/reboot.h | 34 +++++++++++++++++++++++++++++++---
 kernel/reboot.c        | 12 ++++++++++++
 2 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index b0fac2258413..a3ca139f48c1 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -227,9 +227,28 @@ extern void orderly_reboot(void);
  *	notify value ACPI_NOTIFY_CROS_EC_PANIC on ChromeOS EC hardware); the
  *	kernel only relays that report, see cros_ec_lpc_acpi_notify().
  *
+ * @PSCR_POWER_ON: Regular cold power-on (e.g. via a PMIC power-on request).
+ *
+ * @PSCR_WATCHDOG: Reset caused by a watchdog timeout.
+ *
+ * @PSCR_SOFTWARE: Software-initiated reset or reboot.
+ *
+ * @PSCR_EXTERNAL: Reset asserted through an external pin or reset input.
+ *
+ * @PSCR_RTC: Wake-up or power-on triggered by the RTC.
+ *
+ * @PSCR_RESET_BUTTON: Reset triggered by a user reset button.
+ *
+ * @PSCR_CPU_CLK_FAIL: Reset caused by a CPU clock failure.
+ *
+ * @PSCR_XTAL_FAIL: Reset caused by a crystal oscillator failure.
+ *
  * @PSCR_REASON_COUNT: Number of defined power state change reasons. This
  *	value is useful for range checking and potential future extensions
  *	while maintaining compatibility.
+ *
+ * The reasons mirror the POWER_ON_REASON_* strings in
+ * <linux/power/power_on_reason.h>; keep the two in sync when extending.
  */
 enum psc_reason {
 	PSCR_UNKNOWN,
@@ -238,9 +257,18 @@ enum psc_reason {
 	PSCR_REGULATOR_FAILURE,
 	PSCR_OVER_TEMPERATURE,
 	PSCR_EC_PANIC,
-
-	/* Number of reasons */
-	PSCR_REASON_COUNT,
+	/* Append new reasons here; the numeric order is ABI. */
+	PSCR_POWER_ON,
+	PSCR_WATCHDOG,
+	PSCR_SOFTWARE,
+	PSCR_EXTERNAL,
+	PSCR_RTC,
+	PSCR_RESET_BUTTON,
+	PSCR_CPU_CLK_FAIL,
+	PSCR_XTAL_FAIL,
+
+	/* Number of reasons. Must remain the last member. */
+	PSCR_REASON_COUNT
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
diff --git a/kernel/reboot.c b/kernel/reboot.c
index b93da3ebe96f..5cda915a28c9 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -7,7 +7,9 @@
 
 #define pr_fmt(fmt)	"reboot: " fmt
 
+#include <linux/array_size.h>
 #include <linux/atomic.h>
+#include <linux/build_bug.h>
 #include <linux/console.h>
 #include <linux/ctype.h>
 #include <linux/export.h>
@@ -1117,7 +1119,17 @@ static const struct psc_reason_desc psc_reason_descs[] = {
 	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
 	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
 	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
+	[PSCR_POWER_ON]		 = { "power-on",	  POWER_ON_REASON_REGULAR },
+	[PSCR_WATCHDOG]		 = { "watchdog",	  POWER_ON_REASON_WATCHDOG },
+	[PSCR_SOFTWARE]		 = { "software",	  POWER_ON_REASON_SOFTWARE },
+	[PSCR_EXTERNAL]		 = { "external",	  POWER_ON_REASON_EXTERNAL },
+	[PSCR_RTC]		 = { "rtc",		  POWER_ON_REASON_RTC },
+	[PSCR_RESET_BUTTON]	 = { "reset-button",	  POWER_ON_REASON_RST_BTN },
+	[PSCR_CPU_CLK_FAIL]	 = { "cpu-clock-failure", POWER_ON_REASON_CPU_CLK_FAIL },
+	[PSCR_XTAL_FAIL]	 = { "crystal-failure",	  POWER_ON_REASON_XTAL_FAIL },
 };
+static_assert(ARRAY_SIZE(psc_reason_descs) == PSCR_REASON_COUNT,
+	      "psc_reason_descs[] must have an entry for every psc_reason");
 
 /**
  * psc_reason_to_str - Human-readable label for a power state change reason.

-- 
2.34.1


