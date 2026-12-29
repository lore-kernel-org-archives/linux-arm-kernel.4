Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AFB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pD/jmI9J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1nU03N7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=; b=pD/jmI9JmDzjO5
	xu5frCHKfPRtleW76lv2e2qkOzJsrQSnWQBIjEhLtNY0oKOxfMjwRFpPzfIHWeQm1NI4KURJ/J3Z0
	w29PY3kHa09bB639zZTo9t7eCafrMN/pmwyK6R//sNjIJ4hGfAALUzq9ItupxrBObmXh3cMAnET/+
	OMb4XilufKtUzrlqRpZGC+9MLJrvRY/ofPJcK2aGnYwpjCmDwjPVIIX5Uyg7mBetAdm9AOzfGy55J
	ipfGVIbKJQzeTiBhOT8+EudUy0mBjxSvZjo5ooc1QZh79l/e3Sb4T/lrcvlI2Uic2Tp16SRuuXUkO
	lF7KzDHC3dw88VjcgqPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjx-00000004XXX-2fnt;
	Tue, 29 Dec 2026 20:24:13 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjQ-00000004XCj-3Njz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:41 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-560203069c7so75899891cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=s1nU03N7eWUO0YWl9XzWhvJAAdQCWgNyVMUeNWnZUmPQG0K4H4V5a/surhoVyku34B
         KJut9Bdsfna8uIDmBIAqIWg+5h1rk1NpG67T73sRec574WmUUbD+qQQ0q4f38uN8E5Fd
         lA24hpdFgYOxIhrXtiK2tgezi+X2TJ/clV1w+mhHVDZ+y3Xo4TzBmwqffC54DTrwiEkT
         Ga3szEW0HHZ9vziAj9yFLOhltc70G6XYTVoXmkPF4VBx2FZBYZgP/1xS516G6S4+cL6M
         ZrwRaxjj3kSNGY8bWth1TquJ0+aZyMBSkQJUx0MXtYe3pmy6OQesO6PfpNXMk9ikY1Kg
         I7Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=qAOcUtsN/Z0Cw/DIfpaMMnHUcR9DgGPOygkEvGomYZ+QRYL3uaFoJGrOGpi97txtL7
         oPIFT+GSKoDBInx8wJ9Cvy17AvEMRJ1pDV1ltIT+pxmw/z4jOm5rGXdmc6Fw7QiRKIY9
         r6n1vcN0Ts++8r1v+XFtVRSziExUHgJg20IFGAK+wkjTp2EPbv4YiFS6E2DjF0MK4JZ1
         PCxrAmcwHVq1i5haryPAwZpwvXAlVNAG1/URGQonZ6+rUBmyLkTUm0x9CVmCrr+QvgBs
         +L0Pa+ZfpkedbUZHGMIg3/iY2+raMmaw2wnRweAx7r2d3TFUsMSzr+ca35Ws1T+gNnUN
         aZQA==
X-Forwarded-Encrypted: i=1; AL+hErGu5R/xGMkw8wqHP9QPtk//XfLR71rOYuOKEH1HVbAu4FWN1ubwIaAh8xMXaMDw1kmoNn35AGidfqL9ENLRvAEf@lists.infradead.org
X-Gm-Message-State: AB4q+uFdhLMxqpNSHfgHHMc9s68B8fZ8iAPCTHPxrNCpO2P2+NtOti1q
	kmy66kmTOW7IVFa343K22OYqvc0+dNSXaAv2m1TuYZzDFs3MG4lYFxwh
X-Gm-Gg: AZFdTZdzn5iXw7WmVqsF+hcffWAGXc15sFEbP7UkcBoqgRgYOrlolPlXuJkVJA1Jl1j
	aLwFGex29mAqvKChIMOsgBBFKwjWCV+j47hh7KRIqmC329oLMZZqZWQVTUtTT2qf5rW/lrqp8TY
	ZiroDjPKIX6WqRAsWrDjCJQPJa7q6v67WMWtHgkNZdOmWY0IuUKsnckYosSXjguyQEXnjOF/7FK
	6K/W/IVgDv4V6IZLorYjUNzApliYDlKGzXR+bK+9JNebMWhZq8HLwE0pg6oUS93Whh3GocoKen8
	xRxA1p0+zKMctC52Jbh/hqb3iO/L2PETGeXucuk4Ksea2zH4S7RynjQCylYJSy0qypVGmqQFlur
	GU0rgGRsGjUEw9WO7E/OdVPvYxF63sfk5uzRy3Kd4AJvA43kezEY7lfcerSLVI/NIATGHy3UR82
	9rVARXuPbP5n/z+knnCp9g4effEdzpr6VSZ2WX9lWMS+BE2Oyoza1IbzLxa04bUJOqjnN6l5zfW
	kCDlRJXHY1wHtaLakXC2OEtJHpZPvYbVBSXu5Z2YA+rWnsy2IqK6uwe50Mf2E2xKx6zwlwJhrPX
	fVdq6T94cz39E2IWkst2KG5NAbPYvDb2AQOSxenk/Hm+C9JJu1FIBnFgue5XOkY5HTom+B7D0EB
	vF8V3UvFumHWml92Lo26/SG3y3EPzWX03/EmQ8rPCxnblr85TGw5l9FAY1k6OMMGddxB/tAVOYe
	C/Xp9D4w==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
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
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122340_850175_EA231C2C 
X-CRM114-Status: GOOD (  11.18  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0


