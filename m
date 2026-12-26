Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5665E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WWzvDrMR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSl8KHd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=; b=WWzvDrMRs9lASh
	qbEvLV3e14D5YTpcLuaujfnxn4YRwhQTHy1cSVk4B1Pn7QEfBNg60eezguYIk9Y5rIDA34SvEHclu
	hvUXUbZbhj4XzRZuYJHg42i5xkZ4P+UX5y3XQZJrNZZAaCX69YV1YJWa4abqdnG9lN5FQq0epKDk6
	3VaBBzluzzk1WC6awN5dlHEYKB6+AcmCAOfgt8yzzyEpoRIGgK13T+paHakrDoTymJ+Q3+gMYMwiB
	BeQUaBuPKyoaNvIS9DSx254KwtDd1e7oiiYlaa7zOqR4HXKizeNmnYPOlKhPRI2mnhlVynlT/uwmX
	jTzoevoZfmYjDb8XCFIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6o-000000000j2-0fcA;
	Sat, 26 Dec 2026 16:59:06 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6b-000000000g0-3dhI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:58:55 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-95270c9b52eso468446285a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304332; x=1798909132; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=SSl8KHd6UAQZqTLQFH4Yzll/koQlBjb/T0jqpkDJBJA2qoKCFBXzHElDe6egmbLEG3
         DEI4wjWZAWQdCCnuR0gPSond5HKdugXopfbeVgY67KqgHjc6oAoCgdEEU4KuMmmSO8ZF
         ngnlh75o8gOK6nZIyXlIpcaUSv6XkJNucglwaCV7EjqUF5S1NwkQZQyvNy5Bfv5GeaHQ
         pSsDlUo2R7nBS/cNd3B9BLllj1uB1BckTy0WB8626oWrOAjMekfC4MLk0ws67CJCSxgH
         j47kQcUD0NnzlPA6RQYMcjWauI32hHrVGPhBCcWCmK8OuP7ngtcVVQofFlp+mEX3rkV1
         ywAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304332; x=1798909132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=RtLW7ASKX3ENLRhr5VRaueb5QP6EiUJ1M1O+fJFZhpqoQyey6mU4CjNFRXT3LQmlZx
         iSJNHOrk1NuMckpwBVUesh3AfZ2TjVFdUeu7nnLrCqJxynvUqh2KBdFUv2ouiMLh24cc
         ff2amuuGD6vmxcDpuV8fUOIWOG9il7+V2p6TmBxOWQU6X2kqJezVxOE0Nc50j2a9N3nM
         bgzBqvv9H5xGRyCbvAd5lyF875QK7VNonl/0nRAq2CdlsAtK6ZghM0qQVrelaxNAuV3j
         HaY653299HNN8X6eYaKIHhjeo/9LO2GXQi8h66N4xwsPx5vQ/wgiwLYSKBcEd99OAraF
         +LOQ==
X-Forwarded-Encrypted: i=1; AL+hErFHGAYornnBdwFi45er6KEj5CBDpUjo7NJ0VuzfHjxAbqa6TRhsBgWWWi0uSlRNC3E2m2sbSoVcWEK6BnakbyPq@lists.infradead.org
X-Gm-Message-State: AB4q+uF6jSzHjsO3MZ2QEiKI30O23aLwlmwvPbHXzEciSKixWzEr8pjP
	9reIXQ9Uox++QDLQCUw+z8lqRnuX6MaE7DoZGFqjuQ4HDlM3iQZRCr6y
X-Gm-Gg: AZFdTZf4y3rp3ktquJIptZKRjMUcc5H3kKkT5LBIgSaD43HtltVOVmDrPUOASyDilXy
	jdOq/7sQpGQqZhR2szhqv1zU5LRjzwyXnivJwEVAESvoaF8TNWGhLVSu3OGdnAhTSkXbq86Yg+7
	LwXlMp14/d5D8o0mrNH+sF3QBKbFVZwqumQp6IaFnXEHvNKrTJvATGTqCd6xdaeBL70vbvyCqb/
	44v4OusuKRnKx+EvW4yvhY1LpknMxbzxkRvZD/Ka6Rjedn6fyFkrnP8PyBTxOlDSo4YwfEyxse0
	/rKgFRsQ6fmw38pUDum9qQnr5DvDjFSizM+V4CclVGgNK7WeEZXH82TiFRPeBxx6nIos4K/9Dll
	IAu+RKmFUGI8M9GlXRYEg/IJl4mR5fMwtUCVmIuDi6/QKFbVZAfLZk8aSaoF+2fQQ4rCHSpkxYy
	EU3Sem6zryfbmRFZ9AoldBMb3Rtkf9v/8nbHuz9RCop3b8m2ZqK6k+9xlUlR88YeIlLn8VI9mlh
	E9RqWPhr9e8FrITxg2SmGeDg+8NsLxeX7/yr+oske4YNsFjr0s6cexDAYRFwAXDJ2oN21us2ui4
	NYLEs4iRwZljzFRoz+dKS8dkgI75Ff+MXCirtXaAfDyQR+wUZXbmrCBV6ni6+yxkafSQdclPnqv
	ZguDV93mOsn/nrsy/dmfHJvSVgDbZopXlBNvp6g2ky7GPExg4oZIvBjTBaHhf6HoHoPIJTk8mG5
	9sH1FHTfGRV/rm+G/3wLy17kF+vpXUparn+QfVREtU/e8SGcy1SjVlnG9vwvOzZ8rVx4IkFkXAL
	iY=
X-Received: by 2002:a05:620a:298d:b0:952:e017:382c with SMTP id af79cd13be357-9562a7bddd8mr2726463085a.26.1798304332597;
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
Date: Sat, 26 Dec 2026 11:58:37 -0500
Message-ID: <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085854_014929_0F5A5C56 
X-CRM114-Status: GOOD (  10.22  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
documentation. Like on gs101, the registers are only accessible while the
bus clock runs, so the clock is required.

The pin controllers of zuma (Google Tensor G3) have the same banks, so add
"google,zuma-pinctrl" with the one of zumapro as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..b2c2587d5971 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,zumapro-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,zuma-pinctrl
+          - const: google,zumapro-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,zumapro-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:

base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0


