Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EA7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 15:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKM9uj5D;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=YHpP689t;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=gT3pV35F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=; b=YKM9uj5Du89DRn
	2d8wSCDs78hRU1pfx6uIKA4Ob07D/K/QwfgfIyFQHBioIiOIeTq6Z3DD0SCwR9CyK2Ctg0atP/d+p
	E5+kUEe4/zQdnKzQULQ0A2JKpE0sOZU2kU0AxAnnb/Z7lUY3HYFuNk5q/uMkBFK1/RsmtcL129E0/
	2Z1GAY9Va3ZsdB1vYWxwGfdPlWE1dqGEapSCzJn1obbH1JTZZPx+YzOqONl7TVfE4leo3e1l9siww
	V1RofFtQPbHvMWu3o+zpXQb8mJNexT5qoROiiAmNgsBO+xIjla13Lw5uBk8JAHiAKKX9YyW6hg0LH
	bx9NLPwarzW/tMqEDjcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7S-0000000HYgY-0IZq;
	Sat, 26 Dec 2026 15:55:42 +0000
Received: from smtp.forwardemail.net ([121.127.44.73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7N-0000000HYfB-2Sbg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 15:55:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300535;
 bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=;
 b=YHpP689tq7PLCNud7l4kqI7TnTQiGgBvZCohTXZo4cjitwBC4Y/3/8LnY+/4bfTo4ueQ2Nqaa
 3IZIJ2JJ/9x8EVMBZVBvtI8ZDkZ7mEHUWHt7+8Zhro+8MyxrQHvAg4w8RNXBI1VTLxBhpILMMGK
 q4nCsQLFhJ1RkwPUE3jArXo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300535;
 bh=+YY1vZbyMGkckPcHAXgMkDiT7DMr9V8z4+tsT3GZzeE=;
 b=gT3pV35FXssBdlmeRF2H2T/P48ds9lxPLmAdmJL6PdoTQ+iBzRAjsLLqrM8xsWyA7/2CIqzXv
 W1cCvcQUkNTViY2nnZUJuA6ZS6csdRCO8KNV9NTRok+xnkIXCteZ4L43Q/QfLZAB6Qymqc6xzmT
 1oeUjEQvl960RYjNMGtC5Oo=
CFBL-Feedback-ID: 6b2fe37665b735d5819236e7:9c09c2e6d452dc044a3fbdc067a5c9a7
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37665b735d5819236e7
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:11 +0800
Subject: [PATCH 2/3] ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-i9100-suspend-v1-2-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_075537_740814_102E7755 
X-CRM114-Status: GOOD (  11.52  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Suspend sets S5P_CENTRAL_SEQ_OPTION to wait for CPU0 only and never
restores it. Coupled AFTR on Exynos4210 needs the boot value,
so after a suspend CPU1 resumes from AFTR into a corrupt context.

Save the register on suspend and restore it on resume.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Commit 865e8b76a04d ("ARM: EXYNOS: apply S5P_CENTRAL_SEQ_OPTION fix only when
necessary") describes the same lockup in the AFTR path.

In use on a Galaxy S II with a kernel based on the Android Common Kernel
(6.18.70). Only build-tested on mainline.
---
 arch/arm/mach-exynos/suspend.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 3510e98cd..afe1815e6 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -376,10 +376,14 @@ static void exynos5420_pm_prepare(void)
 }
 
 
+static u32 exynos_pm_seq_option;
+
 static int exynos_pm_suspend(void *data)
 {
 	exynos_pm_central_suspend();
 
+	exynos_pm_seq_option = pmu_raw_readl(S5P_CENTRAL_SEQ_OPTION);
+
 	/* Setting SEQ_OPTION register */
 	pmu_raw_writel(S5P_USE_STANDBY_WFI0 | S5P_USE_STANDBY_WFE0,
 		       S5P_CENTRAL_SEQ_OPTION);
@@ -423,6 +427,7 @@ static void exynos_pm_resume(void *data)
 		exynos_cpu_restore_register();
 
 early_wakeup:
+	pmu_raw_writel(exynos_pm_seq_option, S5P_CENTRAL_SEQ_OPTION);
 
 	/* Clear SLEEP mode set in INFORM1 */
 	pmu_raw_writel(0x0, S5P_INFORM1);

-- 
2.98.0


