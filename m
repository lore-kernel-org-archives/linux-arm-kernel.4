Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B175606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y7LFwf7E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUFSpFrq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=; b=Y7LFwf7EsuOjo7
	9700TEfa59W1p6ntVnLjswcK6E0ZglD2yPDrHesm4sDqUYw7uQfjsZDGthUaRZUULTH0rxIAlg21+
	/ybVk5OzHewA7Iws+uc4tb6NU9rfTsZZTOugbqiuuMVWSeY1Yfj5RGQ4JxoTZRow7+50qt8+burnG
	JiB/l1bkH2irz2/QLYD506tJqlTk3J8Y61zcXfedF92GIhIkyZ96b5Ne0Hz/PKe/kfP9ZFBWwVzzd
	nO7ATq40e8IfsPj4uuYavgOXzqTixOW6Eej8mBBrOkkCjlRrNbol5eTVq7V/anaK/7AhwDxpcRPJN
	Z7Zi3aO0Q6oj28voFSpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmN-00000004YWK-0Ycf;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmF-00000004YSo-08cf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:36 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-92687ae2ee2so19959536d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575994; x=1799180794; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=mUFSpFrqKanUqKMqlDcFjavoiKlBMiFCh/HV9JVB812D84IEZe3kd4adwXFuMiW+m5
         k296jvQ96bZhepVdmJNpUzO9PO8Bg5Ajj9lu7sA2DHx3PHQVaBgTBp5JL20aWgVungLm
         eQFJCQdFg9hOyAH8FjqY6gD1U6qbsps6fOPoQxmgBs8p9xLssW4pQpoEzBG/R2CMwj1e
         XvjgrBvZ5sq4g8udCVZy00beqVbaQJ63zpe6O+AjPLbXV5RYqc233s0AcnvGMBLJ096J
         4R7burndzwUZ4mIYGStUOYd3QTsYYrbsSk2QGv4tXfSfQDa071IqqAfk3DcI14O2vxFz
         Ff4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575994; x=1799180794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=Y/2OmdBxe88zXEvtEeC+IVXSIiVtJTCoUNExvyB0ZmA4W28yWYnz/eo4cPF7Xy++FZ
         zypG11ST3hIpvO6X5YuyiD8tKvb1rT0hNDk6ECZs9qA3Ug4gjSRHLt2aKvnp8IERBrHp
         aNtgzuba95Wks51J005zMqRV8J4PX2TGYye558AYM1LRzXXfsuNi3tuhEkmvUSt9mqid
         NaomVto1LhLA6yeyuAeSKuHk2MJZ0Sv7S1W5IXjhA/a12nu0iPyicUnrqDgXOK2QPTDM
         f2mQw8XpyXoPCdiMdMvVtfykUTKaUgcsXYn5lqvAqIpZFfYYQAwcEZHRRO5uwY8lqjjc
         cukw==
X-Forwarded-Encrypted: i=1; AL+hErFQAWAX5TUCXGG0jJ5bHvOJ8D2Opo1wxT7TdSlOT9bZNlvoG8s0wEmy4AQZid6fCse/AXF0XrJgCOIgA5jOc1r7@lists.infradead.org
X-Gm-Message-State: AB4q+uFyfZnfzYPL13KTbCx2OXBHJ8ciOGFGwEUm6O+5z0/h8m300KN/
	muyKL1Z/PNjPmD9P3mD/lQtF8f/Hs15fX/QVxlC/7OqKMDcewfZjJ44D
X-Gm-Gg: AZFdTZc3OdeSgzqwXtb3vHlmSKgH+jP6N7fW3/xRArUvFNf1aI2Dq4JSJEB6tuEPMeT
	UJ6LJbP1vcBK6mv9ssbIE0Jm0jBw3znJ0/8Bt1FpMy2F4dT5z8Vt+8VA2ayZWHMqFn4+9Y12GFs
	uPJ1xsUH7JAUftMVCS4erYfy/MnxkKjNYMfTdWJQDlsQ4ksMQ7L8yBL1/kcoStg5WbW/Cjbu6Mt
	L8HWD3u61Nh7jFsUD9h5smdTPWYObKzjou7oeGhbq14SuhHfh9sMS7kST3ZjK+usjxtRBV/LsIh
	V4YMiwavg4dHFuKshMfLitJmQD5zulQTxwOjwIVXmaewBwJVwjNWd+ab8cJPRWA6xfLj3KL/6dR
	c2XQO9fdr2Rd/oOnaTC/sUMu8McuZcP4YRJXNpHq8a+GLqgy/9W3CYCAEkVDHUg+axv5raWFcZ8
	wlzQcvDsZj6b1mB6JGd2lRW7wWkj/o8RB3yFWu2/RdhQSB85s40xaB9yFHL8+jhrRMfaLeEE903
	c8vtFaOUQgjAyREJWwx6V0sEdipYVvYTneREtPy7J20/bov6pdyOY/WbArC3mo779kQ/bFxIlO2
	r2M7/TUiAdAuEfapE1IJOqyNYyznZHenJZE2iCN+AQyJzXksXJzcS0l1z4MzG+b0k6C++i4YHfA
	/kl5S976Qqp2CyhK1XQnWwXB8IwXF6KV+nlF3EktCcYuhrT7uXFvHsd/8TvtJ
X-Received: by 2002:a05:6214:cc5:b0:926:9247:afc5 with SMTP id 6a1803df08f44-9269247cbf3mr54606706d6.47.1798575993729;
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
Date: Tue, 29 Dec 2026 15:26:23 -0500
Message-ID: <20261229202627.735341-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122635_076718_F0CCA820 
X-CRM114-Status: GOOD (  10.24  )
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

Like on gs101, more than one pin controller of Google Tensor G3 (GS301) has
external wakeup interrupts. Unlike on gs101, only two of the wakeup mask
registers can be written, so add a dedicated compatible for it.

The wakeup interrupts of Google Tensor G4 (GS401) have the same numbers, so
add "google,gs401-wakeup-eint" with "google,gs301-wakeup-eint" as the
fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..9b2b52ac717d 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,gs301-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,gs401-wakeup-eint
+          - const: google,gs301-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0


