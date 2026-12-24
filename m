Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9453B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N7THUmxm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxrELNOD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=; b=N7THUmxmMIKDHU
	PAW5PD/FF1SnXwm6GtuO1uR8yLUIJKRys5NZF21FkYzsvtTM33MCUoDRyuk4Vqc9TasFKwdZfpUuO
	1ZdiNX+w8iPN41EYygym7202Oc7nVy4yXUYyxiVYBG83cWxOBYV8qWXuyIduxdYbDZ7GyWK9HFuiE
	7wYPqUpOX/vHUV0DzUwGHA3Nx0/uM+qmVop/cZNetkhChpwYl210YZG49JWTkXeNaa26GcnWAaFvt
	BA2aDmldmEWLkTfwsoHvrayc4sQvf8kyCnhqwvh6BgDrTKjxpTyIOheXxpvGdMF+k/GikflMLBIj1
	1/OuuCGgkOl5UKmIO0zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhO-0000000EIOG-4BmI;
	Thu, 24 Dec 2026 01:32:55 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgA-0000000EHI4-061c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:40 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-866a9a463b2so286398a34.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=HxrELNODsAWpTzXCVxHMo31aCUuRLWsMOCMEyPOoAvWl6Cf4xqqO/bg3iidYh+ts3Y
         /er1oYWZNhMp7KqKZmbrgnPibb5ku161FhPZi3WE+0CxQrdWQOQHPpjfQsJqwwxpmU6D
         5mht2OlRXE1uEzSXk5MuEkqep5gIwNkeG4nCZCjEYbO2BFvJECZLLCjBrSCf1KfLFI7r
         rXw8xae8UVrGlg930yT6KzyebeMK9sGPD9BZu+bi68jeXZUCEoTK2kyN+s97M0YeMIGd
         NkedYid0Qma/GoXgu+sfrYHSQtXkKQZE+BPzDXlFqSnYC9Q1DlF81uwQwxENao5dcLsz
         qEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=0g8wnLmmnMLMY03Yw+7WEpFC0OtZxioxAYh2gj/jwe7fAfCwyr2CQIbyxjrYhdJ6wq
         XV20CTfs71ES9goILr/AXLQUa+CbU54lGreopa7YVxbPk8u3vhjjlgPhe5I35G97w78J
         4zS+SuG98asL9LGzcYB5hdV+vePguf1WNoJ2Rj2IMYtZR4azVyWhAyzXeRz4k1A7b8jF
         GeHCXLSVBS37k6c5f/89GfeptNQ8iTYo4yb9h/+U0MqW5UlJH2J+t3ICzRhCqtWvruxl
         IPIZcJ7dn+UAFvR80fRgEctlRXbru0NLdGj9aN62cr87LdV6M9ZgjQv5Oow36OKO24eK
         L3CA==
X-Forwarded-Encrypted: i=1; AL+hErF7kgbcGm79pmx4fkbwpMNLLkG1zrLWfStVeFu1zEgkLDWpcGpzoP9sYaugXwN///SkZJgeE5tB/Wdv0UsJGrLI@lists.infradead.org
X-Gm-Message-State: AB4q+uF3ZGciphwxooRsNu0XGA9RV+Dpce2N9W8Po9VeaZHTBc+XScM/
	uz8q1rjXyyNghDXywXH+YcOG34lU91LzxnLQdCXXokj3iLX9pbEIy4uh
X-Gm-Gg: AZFdTZdSQi1GKeZbtAW5pe8M5N3VRY1gZV7boGhP3FrjBu5YJOeMVJDlA2hcmNTfXoq
	qQH6YPQMmrXbGxRXqr4oefNlhhH49tXy3jrr9Ry7L9na7SDl5lyiocZeI0PBJDkOoIYCWBmEUbh
	rS7MoKYq86EkPdhmJdIy7FWR012GTjpeUAPq0jkzo0RQfiLyKw+qKt12V2oUdBRNKFmqTH53rUX
	aC0RCR1PM7VLKSkugYGLvAKAmmS4r3eepXfr44D5/7MFGTjNzha0Jh1Oe+7+mavmZF/RO4+m3oR
	RfFc9csW5ARgzpfeB2+o7sv91njiwlXVinnydH5wLd5UaJ9dpHo0hcflukWswcOlN6kgQJ7CkBg
	5Q34648Jc0b0niVRCf4aLN4PSj3to+sxTAHmfC2Y32tR+yhPAzntWJ6SNpHY3C67Satlra7Nc49
	I+7c2ONa3S+kw3MKLoRoLlBNkJNgyhqJbEUD0om4h2mBcVxy95fH/y100XAt42mijb6Fg/nxnWj
	wwx7Q9UJCQ9v4RLmZ5gl8lMJvpj5cdYytzEtLQ/blUHgGcfUPSYKbRJA6j8dF7rQWRlMntRRYRo
	8qG1UDUPFdywc5Xawrvys6uQ2H26qL4w5MuX0a4LtHNH6mN0krA+l0U0D5XsFRpdIc4YdcPNE46
	QcTYryWhdZcMsFoTDL+caRSPKlqQUoVlXKoDnAzo8eWInETjNSpB53uizMCrkL7Yt+uH/VT8nBp
	99/c8oNaMyMS29
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173138_317337_EB9602EE 
X-CRM114-Status: GOOD (  10.44  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1


