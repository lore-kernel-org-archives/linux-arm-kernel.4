Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5317A606A688
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCk8ycVm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gWVwszXl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=; b=LCk8ycVmaUmQbc
	u4VYRpNKRRcGBnC9yz5Pe77lb3YcICNBeASssH1FAJ7B6A/sZmjSap8E8etx3RYg0xh+sz8jr+Fba
	AfS0SAwGhZ92JC8Pfd4lsU3XD0UizzBp/4Pypt/to3YdHMPfqTEZK578KcbqFFEV95Jb/hEiFl/hS
	LQsCpezdiCvxiSCm11sqsYl+dWNZeNZuoopDUbp6CJq7McfZuDqOxFVlJV6CDUz7XauZnhqBXSwvD
	IjZdGqjkXl9M9r7FG4G7/OCnZiUXcrh8/AY3o5GSc7ET8kyIGwix24ftPvgYteBDnU2NfXCkxET66
	iI73Z9d0eG6JUUsCRDqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZu8-00000002vN4-147o;
	Fri, 18 Dec 2026 15:29:56 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZtx-00000002vJA-3Ysy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:29:47 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so446341f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607784; x=1798212584; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=gWVwszXlge6yWZi05DfanGMJ6GHIPtfwBAWwNJgGBSOyB6VbMwArhFvyEz7xgQBbmu
         yfh98HoupFoeJpKbtGOtRYLtwMjy7uBi0JL04gGbzhS2svZ4q6huHCwRW7CLmLF0cc7M
         K6R+zP+1qIwLN97QACAuxCtVsCUh7e8Jh5/BcZQEXaNz5PwmxlDmXO/8xMiIPeLTgaCT
         sCqBZnPd9725nBC/no/d6LiBy2NzMCgCgDw4lT5qh+R+SUkgU8Km0yYPMZP77mxkLLcb
         HmYmsbNZ+gRIvKS8E9Xb41GqyiWneI4/wpGoUcvLUrTOVIk3hmt/kKzELEdCU+3kaJT3
         hSkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607784; x=1798212584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=YyIB+A25x8nU1gULF16LyigAqRWK6cfMtj6qz4SUzBusqsFhD2Q3cT9M/3rzu65fBc
         Gwgr3Lwbp5AQw0ysBGxAAw9/Byo6TesWGGzPtPdEhPApqz5FjAlXcB0lG44446MBUeZq
         zvmD0IUgAkgTlK8U8D5SjZif01H3UdKMlYROBm/Zxc3k7MUGnF8v0yB39/FHsSdMWftD
         YYjQunqL4/EBSlfbnEcN7sFQQAcwmjEtuFudzEBRjf4aIq7k74GV8s23eWBzVVu1mCcw
         IIztHuy4c+HHhmfoKVqOPdBcbJKSWk/wpD1e8sS/L/hfJHljVswfcVLUxN2jqDCS1Yd5
         +a1A==
X-Forwarded-Encrypted: i=1; AL+hErEPWyCqepZvBzHEJ5GlMKq9pESMpRTKktswvJX2OzRTdSFxTrbBtV3IGCFE729hyzIrcyWack9UgEvNqmi3dYal@lists.infradead.org
X-Gm-Message-State: AB4q+uHNAmUkqtq1uvySOTobAXwGl3B9tdItnrHfoGV2AFM9tu5uLlGI
	/26CivILdfn7w5eXyZQGOW6lFoRVqyIHcMxF8pZzJShQ1VRJli0Ul4wZ8Zqaqw74t4s=
X-Gm-Gg: AZFdTZeUhl3C14Fd5ArGLb7mKPb05FfCvHvKq9GPdRHY/BibEp06eLjgpvjMk87c1j9
	yxnnvye3q56RRHBN6oV4OlzluO9/jKcogPZFiacPnT93kaZMldMvSGnX0VQrmZLnbOmV577fGYw
	W83DTdCCo/NeQhSzLfGqLIGO3+75gML1faEBpXzX0qjiSGq+SDP3/ajGDpScohFJC5OrwSmkeLb
	eVXxljGyNugc3hIQdAgnKik1LpZQoajNSQcfHtR+YXffoblnSp25+iAQIni8N5N/QGGo+SheifM
	k53FJJo8vu2kqzj6jNoS4uR73SzMibmzCGM29c0W9Z73MaGTamOMOaUL0k/XUaNfSCHQ/NSnh6O
	Vs7jsbkcA0NthwA7PiIyMrt0OfdWXTWncQUU+9qnJ62l/sjMd9CxkA16/46wxGdQEU0JyzCG9d5
	2WFChQeGndP6afDtqfcl+ypBwzg79qFPR9htSRo6DgnLkwLV+hMwsDMrjql1qvEE67XKIjImF3w
	Z/HGYwHZt0Zagjtc93/a5p7C654/i4B/dNhNqIGWi1cdpk36msWadNDV6WTgdbTFTMqp2MFNV08
	Ez+9o9xAmqAW5ihKk386zIXL+gzQJ0rhW+P+3Q+7J3XjT/x3Tr0yZQCMognSKcFtKR0iVCdJ9LN
	Hyr0BlODVVfzSqKx7JGR5aUI5xjmeY5IM03fZBw==
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr11987441f8f.39.1797607784113;
        Fri, 18 Dec 2026 07:29:44 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20619088f8f.33.2026.12.18.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:43 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 17/20] hwmon: (scmi-hwmon) Use designated initializer for scmi_device_id array
Date: Fri, 18 Dec 2026 16:28:13 +0100
Message-ID: <465e71d967635938985b331d9ccb0f137ed7c780.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=755; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=d03GCXzwCyltT5P+rpQCdA6X1yt6ZK3q1mbBsUMFFxY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE2FcESIMnwbpaI3M+hjiW/2LxVACFKWvKej lWfsEZUxACJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRNgAKCRCPgPtYfRL+ Tgc6B/935p2j4INdMEipTLj6U6kbCrJZCeaJ2fRswXCC893nxwCIBzgH42IpNT7dxkz5fS4iBwM WSfsM2Bm5tco+32kBVfbzxCqwZzLT/JWf5xbIMv2RCidj7/a9GJWRpjDloLqB16WFCwjaYUqFzS 5k4oGxQneDNdTXbCxcgEh++MfLEc6EZm77UZdfNESrVI49xA3ZwIaXWoP+hkQySD5DxlSA6nO3V gCDWCpKyEq9EPrSNEF1DdjAX9tJpAoLZlMCQ7Tp507hWZnlRLIqbzypwHhtw4GoN3jy/XT+u6xi 7KtV8ppeN00wU3eRTkYI4uNRxeMLzqBP+RQ8zVuuqeou/UQp
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072945_921739_ED4698FE 
X-CRM114-Status: GOOD (  12.76  )
X-Spam-Score: -2.1 (--)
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

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/scmi-hwmon.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index 9762b296e3cf..f4937dca354c 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -370,7 +370,10 @@ static int scmi_hwmon_probe(struct scmi_device *sdev)
 }
 
 static const struct scmi_device_id scmi_id_table[] = {
-	{ SCMI_PROTOCOL_SENSOR, "hwmon" },
+	{
+		.protocol_id = SCMI_PROTOCOL_SENSOR,
+		.name = "hwmon",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(scmi, scmi_id_table);
-- 
2.53.0


