Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ABE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4QPYeK5b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYHZzB49
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=; b=4QPYeK5bBIfsQL
	V/Wm7ifKWxHSTuo7YR6dmZzC4hfUq63YW62pJNBpsi1zTP9fQDr6mU3fO6ixpDH6A6l0M0eIGf/1e
	ALwFIjdGUbLn5wXcbnfr0Pka34CtyiA52u7iRy4FpG9BEBMPVCvgxE3DVt0CcQ+kJmGSCtsYGgs+U
	qrGsSkNQvwEupVFpzO07zOHzkV2LCDCF7L7CiBPu+YQqboERlaQoIymOBYHlvMjiOJS+84Mc5LY8y
	0O8BwTkjcshLDqvSFno2u1Rvg6Arxp7CwJIq+rlS8U/8a6DigBVpcrUxxPoIKhebKo6DocZiq/vK+
	FZEmmWqMVQRrE+zp2gFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6p-000000000jy-0FRt;
	Sat, 26 Dec 2026 16:59:07 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6h-000000000h8-09Qm
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:59:01 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-9266a65edb5so10413136d6.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304338; x=1798909138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=IYHZzB49km68PUX5BCrhrz4wSzWiTM+e/ISCtq18G0KZZQo4jpYoQ957GmRD7QN80k
         nx7G4jicSdnWRJFoo2GQB2p0YcZK6mN608dBdIqX0hQGeJpe7jttHZxXd+Z1Lnr7ehpH
         VNiRf7xctc16/BCeMuDJUelEUjRdH8ENDRVJykb4xrKvpy3WlUUqZ8YwhRhdrFjoN+Lm
         S5LLR0BETjw7mHWNqltuwz9c79baKZWnQ82u7Yo74wHE3tYHd+ZQZH6EE5iu3O7HPxeY
         YjNenhegQv4wsmW2Ti1vJJf9kzkA2wO2Kasgs979pPSPz0Q0S4SFft7F6x0ATPZIlplL
         a9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304338; x=1798909138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=fcNu12HmDzcZcBOOfXa1HGHmkaP7yrOGMymrEneUGb5EE6eo+Fye8DK4AMiwvQS9fn
         BG5gDETvnlN15/G0WbcMztkhqlVNL7tjLD67yAehSBTWpu2SWRQlig7iKCDF+i8Dh2+F
         oWNDWt2jt/64xCiH2ja3kBoEHbbA2aIaLtCOIpdcFt0/gZozU9n8dRCwTAFMZKTF+eF5
         x7VNEon/KCGogxlMshk81nvyaG/iNz4VAJlSV++2yAigA9HeiNc0BObghHo1UpyxmnWM
         zZY3KxYag5Ze+5VMTP56fg1WJGyH022o9zCfEXt2zNAMW4m7iRj3qh0Jq8p9PbZlLMPi
         qtqQ==
X-Forwarded-Encrypted: i=1; AL+hErHEFKs0qDxsLe1V7DX8v9ExQ4+T6BFSlSgL9JM5+PvXdbw+fCbsetrwyYQioICpRxHaNhvvm8JjHIR8ngOeYA/O@lists.infradead.org
X-Gm-Message-State: AB4q+uFWWI2x/0WpEc2RXzbHaIcdEk0VtkldIuF33me2/6g1QCKKb5eN
	ayGCZFnBv44QksE2zyv/iO+tBPz9rVt38coKiYRTpybhXs09aWLbjSV/
X-Gm-Gg: AZFdTZe9i1duwLO5a1ZXBbrtjuUkgLSAogqhG6vApyU263R7HCPQ1r64IOeve8sI20S
	r3wbalGzcAa0DFiOylYIKruBrthIqDRLq8dxbyr6jQrW5QgIc+G+NLlTnM5xMOhIcGjkOw7i0zd
	KFO6vAA8gMpxigA0eNijwBp/p2Kd696Iv3oMN+YP8Aqa0ANOHrRwfWo3VCULQODMyMrFy065fAW
	yRVhGTIVP3PozxrXzJwtdgNQhOVvkscjhAnfaUkQNmyEOvYcqvG5bUw7U50xhjSSqro32QBNH27
	HwFWXW14ys/sBqoWwMaq1dOezhEDUKdoxqTZnJ76C8m5qSYhrRSfF9ONIaE/lnjQDkVXMosTGhw
	9ePWS3fNhVqrzy/1N1901ZsP2JgWxbHr/3uTVXPAVrj+0sGjfVj0yBLO34PUR1NoJ13360YH1Bz
	Tp+3mr6gLwBooIwRlte87mk9ierz/IFMg634hB+6HC9looahlcNdlzrtQZuZZ/wXXSXo/nb90xA
	UOoECU3eG8VGZCR0a/pSjsiMctfj+GDgP1zNWLMAwOMlEX/BjBbN2S61/jQuVKt8DOBK+XYusCR
	TzDB82Z4jEVoLqJI6F4oBl5T4qCp3Q0eksGjpL5ZOTmlNhvQXd+sZcthFjj17kZ8lXIvMan6BBt
	uKILbhKt/lKD5clLaCR0E/Qr0X/EAdUp6xi47faDNY0RLTjRO/HOXliPlwBkLTCALOJsam4bQxT
	GO+DrGN+QCjfpwM6LxpjWK4oFwlG5Wz7v+3/2oH1LxcYdLOMe31RIuUg==
X-Received: by 2002:a05:6214:29c6:b0:926:4dda:417e with SMTP id 6a1803df08f44-9264dda5030mr238211286d6.30.1798304337695;
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 4/5] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Sat, 26 Dec 2026 11:58:40 -0500
Message-ID: <20261226165841.95848-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085859_122605_FA1C2BE6 
X-CRM114-Status: GOOD (  14.04  )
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

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of zumapro are numbered from EINT 192, so enable_irq_wake() on
one of them would read and write past the end of the array. No driver does
this today.

Check the index before using it. Return success for an EINT without a mask
bit, because the missing bit does not stop it from waking the system.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 5e75564861f4..b403b5b598a3 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -423,6 +423,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers cannot be gated, but still wake */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0


