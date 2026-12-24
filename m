Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBAA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZr6WQEG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEI84fOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=; b=rZr6WQEGVxFvOm
	LzuLhhurLlwbo5nzr2Ve7k6L4YXzDb0OypBuzmFESiy28zc6RZLpw+SOXHV8nqVtoncyEpvkuN36V
	7n+29f/gaTd+AL1OR7QO0u/qby4DYf+PuS9iKLfV0xPT6UynDLsCYgC6LeLDw67MQxrgdfyBc15Lm
	KoX1m+l6u9NJ8+fIHlgcbRJa8HR49oeC30rZ8rbhDllmcl8S9352WnhnGKouj9yzTRWtJqJCoDV/F
	cYaHToxQ50wZjL2J1K/G2h2YHLu3HOq6ZmdVF3xR2oprrGyOVGcfRZp9GRFW1fM0Srm34FeOSBGg5
	v5S8YrvmkEkLZG3Ow3kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgm-0000000EHiS-3q5q;
	Thu, 24 Dec 2026 01:32:16 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg2-0000000EH9Y-1RPN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:33 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-86662cef137so1217424a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=NEI84fOGX0OSprmpj7kw/k23OEB1GKIYiw+hPStcHGcDRAJfAH53cOiY62il6dyu8S
         LoUApamODflWzJte4kLnvmsJWyDjC2PvD2p5HL7AEibAphBrbW3y5BVJid0DVOqN9JOX
         7RDXlasdFz42kheppWfn0OGATSaSHH9QMzSdEiETm+0+DniFeNom79KIR/q/0F7ivQs4
         uXOjNTZGUsWrwGE1sHZaGCE6gjkhaHUYun6YhWGodRrUuNziPKMoUXnzUO4cE96BJxp6
         Ct3jCt030VW8QNZPenCga4t7Myz7ia/P1r3GsJLqbfF08TFohckqBah5StZ2dhT6AWgI
         hb0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=AajqWMI82sr/AiDegeLj4vLDE4KvAhr5n7CWElg+6Eh1gO3mDQVwThSFF9mIJRsTOp
         tEmJUZ8uBo30okWcBxvRgFWON7dfKbjeDA9UsRXJJYraQeivoI2I9bEMXF6er6dJGEVz
         vTfv5iqNdJ8PifYe2J+oEHKptPsVepghYpyf/4s6MBthBztKZFycUZyDF8yOI4BO9kTl
         T5toNMrqD1CHdD3NokSyxDHeJy0MB1LiIaFoQjFIGGiUCwMoVWBiHsTcWKcSd8PJBN0j
         AmQkcsSxN7gPcU8VQypmcBHTGVvw2cbDC0ggd/1RTzFyXCLp3zdJ22lAfADjFDuEPz7m
         LX7A==
X-Forwarded-Encrypted: i=1; AL+hErErr89NJvxEuEQTCtFOiFcK6jvqNUA+El1bp+V5prqbFnTfF9zAoM+lDddlxtZhkn5qOWX/RmnFBMydOdVmorum@lists.infradead.org
X-Gm-Message-State: AB4q+uG8uAkvcuTMiI4EHWa9woeNqA2NGod/AOdOVKAMNN+UVB/6HETU
	K3a4cCi1FxXGlTWy4tCcx1aFnPgb6Mm0RXrX7aNPEkK8huXv0zU0Ygcy
X-Gm-Gg: AZFdTZcGEyOFCcwoQmvpa08+vcWG37n/iMAcaX61+eeLKrlgjQoIKNWMBt3g1H+LKQg
	hz7CwhpDo/Ze2zY8M1amhnayrlImt0yi5/GvORJ5zjmikF6GINtJH+N0sL0Oudu7NJvZ4P83Vt1
	ps3X88LQ8NuYzdkm8guf8t/8GOrp5NRh7wQV71OzXsCv6KpGs+z5vdtX3jkbuEpfsdYzESOMf1R
	2JSp+P4MMZr2spiEYKrBClxVi7Vt1YfS5OiysGB1jDKYj93SsFjGJwgF5DOsAZdvcYFuosoMaQW
	o7hAnPeD4yX+HLe/0caOzij+5uB75AEx0QNZfSKXJ0FZ/U+4/8zPfC0D85LklDws1C4zc/g+UeC
	1VKLGzqMgIxnKJVJUylfbbKZvOxYXKWVRLepLieRPCs4dZ5X9Nm2hxqRZ9na5d1bqw6ZcBsSUo6
	cIN5CDU1Xma0NmBlniEL2s2degIyOgFyjS41fZp0n2tKyORFZ6zJ/siVwfjWAsP+W2feKM3B8Sg
	RojJ2Gyi3nqQ4FCNgbMurFP9KCl6i+UChL85T3ruC/biATh/3ko5TnLEo5r4OXLLpma6rgLW+M1
	0RpD0UgyTKWDGa0kx3nTVBhZYCfxBDMvTl/lZLY1ONJ7slX0rKGz6bdmLiRJl2YeiS1IQgzhIMW
	GDkPvrAM2gawZzU1iPgmESB2ARwkaf2TvD6SRjaWshuS4ZS2zbMP0o+CyoFVYNYo4FZa+lIEN+j
	yxMkJ7cdpoeltETk2Gh7EVN4Md3abPZsVBkA==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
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
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173130_421371_DD1FD379 
X-CRM114-Status: GOOD (  14.29  )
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1


