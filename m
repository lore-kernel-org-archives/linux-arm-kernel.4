Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D125A606A6AC
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FI9lFgk0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvAu7+ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=; b=FI9lFgk0681TV3
	5QjyT+1HQmWMfNGUD79r4pELKlCk824Y7Uti3l0JmMlt1iSkhEo+POmenkAKQu1yvqrofWzOb7HnQ
	V1ctVoiZaceD606ox3E4q2IlxXRQAvz2qxmhqBQX56A7bCojC7OgWUWCu/ZjCH8BuA18atB1M+brI
	zdYtZZZspmMWgINKAArQ60aUhuMTWRyXigGD9a263T8k6/JuNKx5k5eIgPSxhl7f7tSXZqYj+jUQL
	Yex+/EGd6DDRB011BB4g1CVBsOVzAEniA27L8T/d00BXw5lJ7gU4SbGZb8+4d4tTY3kUnsdN4cHGD
	AHD+/BFOL/5gz0KnsYdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjS-00000004XDi-0vG9;
	Tue, 29 Dec 2026 20:23:42 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjM-00000004XAk-0D16
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:37 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-5624fb87361so3162301cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=RvAu7+axUIewSTX6TCU+KQgIbttQpbhpMzXrdxG1BOiDAlNIPo/LYfId5QY4bJmR7i
         VOh4KBYtRMRbVDkquAuQCm2AGnqIHDSZcXYmTvjkpyYZaOXSr3TfFkgIkrbk3Ky9xLvP
         tFU4yZkod74yk6n4pkQ1nuwIsHfSAZamqux+O/EL9sJGk80OaWPn5AC0Z01A3c326mIZ
         g9cn8XAy60UGriBeeiycfRkc/QX60i8uMJXVHTnrGb9uBTO0qpAGBY05I/mnxK7xW6fp
         RATLzGN2Ho+wypQhSjNg5wu8Y9zBRQiA7qCEit5WW1kuytV7n7Qps9uDorJCuRTycbg/
         cq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=v5++H+YrM6GMsQ3ExmvLSS4F+v2kDsEES91FwNb6gTlp16QMCrf9aDymTO4uPBiNNh
         e3Il4DRUOttiKt52tiD6GhE5aPWhp39ZpUIQvRFj2ExmH1pTxmWUPbD27p/X5DswYoKr
         raoUp1jQ4A+WjuGlNWZzAXSbMcXwDHj/A6X5l3GVlCapizM6rCz1l86efBlwiwI1Sugu
         F61eavvcuVouC2qnvIcpX4N0qD8kfLaYGQ5X5oCKx81f4ltmK/qzM6sFE+hkSDNt6Jvt
         Vgxo/jtQJZ6j0Rm1fce2n8JuZ9N8/ANcKM5xvbGJVt7FiGm3pGap7VrABGWuy8EsyJQG
         x3IA==
X-Forwarded-Encrypted: i=1; AL+hErEN/ZX1kRD3iVpSQj9wseL9LUzDhNoQxthMVkHvmK23GWZwdaXxddDuOf4njE/QJqlD0dkNG4Br1ZMRChjXRdg2@lists.infradead.org
X-Gm-Message-State: AB4q+uFjfqTxJjkJ6EuFRHbY5Kqoo40lDbiRusNgCHGZposb29tLlLdy
	qQh7nUpvI9Is8RDhfGPb08WVYI+FFyDcgTt+tqSNSHROmoGDpewIAcvw
X-Gm-Gg: AZFdTZeWnzEUEjtlDk7ingZJGQfy52UuBrFVgKeOHmpzWmLCa/gzDfpa4TVv4+cOqgp
	AYcYrS8xq00t04g8ur6NqUsqKSnN/C0+Kvqdh4P0TEMaglT6NJCwDJ4VM18cRR3Bm27FoWpjBRC
	jXHhF4vHPaB+pXs8p4shm2Rz2bgwuRdALTWj5QGxh8iAbvklxFIwIkCMwvXXd3nltUBg4eEGXHr
	6UaJpOfXLHrfDJvujqZPvqMGpdEX+wJwgoNGvoTKs+tedXD46xOLNRDpNcaOEKpGj5+Mp6uSAlP
	Wi9ajKs9ZRnASwK4vZI1xJeTyDVFcL40GU/jKNZudSDk7Qv0IDa2RYDh8A2gy8mUSIozfahBAOv
	mwJIIKG7CnYZIYubz8ptK1is2MgLR8us0irhlbmE4OjrguYXdRaSVPAj20jRAHo8xsmai77Av2M
	NXCLqAi2LZRsc2WDEOGc99Wn67pNDVA8l2VzM5ah6x53KtwrGLXzbBnsXfK9RKTiI+LcR5+szX6
	NsUhMZ8YDvPnt//ZuT/7hKbIRC3Tu5EM+fY3ZmJbk3uymmg3Uq6Pl3BLrvKUuO/RFw/aLFtuZZu
	VUuE8hsYdm6hQ/Xxx5QcwPK8YD8iGnJUUVPUkjzKOmIhPSp7R2NH0Q1bIvobbOjMBA/VSoieV2e
	YQjFhhKZBkzaSzmf/cZJo5dVcc3+mH1sl4jKsU+TX//CEjqyskqkpNsh3oeZO
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122336_103688_FBF51C5C 
X-CRM114-Status: GOOD (  10.61  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0


