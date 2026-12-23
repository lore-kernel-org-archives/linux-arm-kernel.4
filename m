Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943B9606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dAQVpgk2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/GCG7Ut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=; b=dAQVpgk2sG2Res
	CqR4ErZm1ZyW67s1hc678FOWN6wDK3ysiTC6RZKpKhuGwyGovrQDEqheFLUTRNwwf/JT2n2W6ZMdw
	h+fIaDu8B38gaOQgeKq4lBGcBY5LmxW9d8IayOOCpuzbo9V890bmd30tJtwJ391ZfGvhGa+5vkrTI
	3zlF+2LFrHKkuM/Wwg61ShxuOtYX/LqEBrWx9xKPG7/myPUaMHzwwXPnpEFJJT4/Y0uYSBg1fG3mo
	RvKYtLs4H6lkqDioDq9mB6lnWLkkWeXj2Buy/CdIoQ2SBwU/KKK7DUM9rOKSiU4hziCdtXzUKIVrl
	z2or3DY62bj9JKXsRlmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5u-0000000Cvw5-1tdE;
	Wed, 23 Dec 2026 09:57:14 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5e-0000000Cvom-3CkP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:57:00 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8dfd7870927so977006b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019818; x=1798624618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=J/GCG7UtFQUBjP12FnDGjFLw+1Oi/6zOOhvl5ib2+XPzqB+J8bJXv/oIYiqjvH/WZx
         6CgqdoqXX18QTacIsNgML38wXRfzockwVzLG4ywCgQGLOczmqhlqk3/q5zF6pRDzkZ4Z
         xwwtC1KonwI2rpLWUOv2FtxYOpesjMQ5XfUcR7gmhFdmlQQq/Y1FMa3ST8pmK+YYos9O
         x7rDoNRLcRG4cIpJCftlYNkBy4FwoxEhjffvM/PG0CBjC4hvEdY1MHMWqEPD9cuv+GG8
         Y7H2ChkXCJJZ7GGedExZArl+vm1/c84oAQJdwTsHOylJcmhTM097vNYQnjEza01aqO7l
         8d7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019818; x=1798624618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=xN9JiXkYAx0qWgWjK+rppJoeiLs/wLXk8QERv0eiw0j/GaBuGW+qBO2HMNdZT5qu8d
         866XZM6IPlELLSD/SoEwpGAOPsOrhOwyjwVAOpANxbnHJHd1mOjEwJ3Gh+bYRY2os0jL
         7rIU1RDkLYIcYYIxXKsu0Q3yYfLH4SA0FPgYm0MWfrIWehD3T6vWc9mYLFOu5wpHyNKV
         4qkdzw2F04G/P2G1Mx4ThVgqFVDhm3PeYpJmrvDo5RWGb7c+Sw8xk5BNTrLT8PO33dmh
         e6uUFN3o4ENJqCAm+Sx0MYKqKAviIK4bUqv6CV+EG8ynrzmMpoN3z/1P6rr6bQTzrn2J
         b1fA==
X-Forwarded-Encrypted: i=1; AL+hErFuTe1tJ97swXi72pcIQlr0ffL/fNy2q0mgqIJqI3xv7YwJG07wcS08Qk90WyZD1+OSYkfoUz4Y62qosYu4HrSC@lists.infradead.org
X-Gm-Message-State: AB4q+uFkEs6zjTlZ2oeUhFPZ/jRl5PD7mybPnizYzhPXj53LTnaiSkd8
	BBxQC9U6xM0mRJSSpN7Yz5Ol7yBATxXZL8zJykSm0Av8Nl71jZpyIMpr
X-Gm-Gg: AZFdTZdFflV/tfN7DOqrvtWcIuMTdOeOwrXYFWq9oOj8CCtbzjO1qRd+8StXGSIxy5z
	BslKIYu/2y3S0tNQ+I1S+rleHJ/rGHGc+Oosaj+eOWdlpgFCeLp0eHwl7KssMqut29aWlnCPF8w
	kcewzT8+69GS54D7w8VYBzXiffKDBuHRgSU+4Xk/5/JxKsiS3P0TrrX/WodzkVG19fMAOrwB2Do
	Pg84t1OfenAXANkL9RPHlLD4IZMBz6aATJbNu2k4reNj8M8xIkeFqpob0dJE5Z8DloN3JyqSzdt
	MHGRuMnEXAZHAsVVKRabAYrrOGuo2qMYSreEh2zQLNUHfAKM37x9LMBAAUabuTeCYaj6jRPwO6S
	qyk0Rj9AYKFmt12SiaKykoWpDdJbIrn3m5Fxh10VuOldCuFImyIFL5vIWbGKRPxgX+oFvLyLGmi
	JX8Xwehmpf+e2vCsI8bcJK3bRHIJ0CoamqWKYk9I4rvVr4lSNfzhj4rguuzWkwcWQ4kjblgSEN2
	7+Y9gGhoiIYrhlKNT1SkQGMryvYgkso13Qs+XXHRbhYeDIlh3PmXknITvpp1ybCvV0fs4Hj9DkX
	STeXOMAkRnb6/aBwUfJl/UJd7LPQSwp/QiGNnx1exxAdIcoSm50o0jIhdb+xViMm
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr4602082b3a.11.1798019817663;
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
Date: Wed, 23 Dec 2026 18:55:28 +0900
Message-ID: <20261223095529.953352-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015658_801542_90B00C60 
X-CRM114-Status: GOOD (  11.58  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since MT7629's TOPRGU reset layout is not compatible with that of
MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
controller support") added dedicated reset support for MT7629.
As a result, `mediatek,mt7629-wdt` is no longer compatible with
`mediatek,mt6589-wdt`.

Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
fallback as deprecated.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..7bd7838faeca 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt
@@ -44,7 +45,6 @@ properties:
               - mediatek,mt6582-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
@@ -53,7 +53,9 @@ properties:
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
       - items:
-          - const: mediatek,mt6797-wdt
+          - enum:
+              - mediatek,mt6797-wdt
+              - mediatek,mt7629-wdt
           - const: mediatek,mt6589-wdt
         deprecated: true
 
-- 
2.56.1


