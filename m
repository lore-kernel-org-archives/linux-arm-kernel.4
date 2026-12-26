Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94224606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 15:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W3EUsSJz;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=hlGykai4;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=PfXTZuPK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=; b=W3EUsSJzfoxEgk
	/3PSKUC3rMQfeekopKGSHJWUGAl+zQpgg27Q/QNTLGkDvr7TZfPl9IFTYGcFeQHOXUcKFIZFcn+k4
	EQsTWOBiAp6IAQ9f8wshZCOXx5wUu97VTlAjaDVjhHRpYjjBMWg8TTtKahZvMGQ6mPYKLr0sqADGR
	j9JEVzc3DkAhPjQWOIrA+1kOWOVv4NGjtpIJB7B7KFNXfNEnW8CEzy5ldbP3IOyKXwsLnZQJ2S7Gm
	a1eKDlf0vw9kkvAZ70osFexw022LY6M2dkJGyQePRZ7aFVLvf6IJqc3DEdhSpcy7ZFD8Uw29Pjbtc
	klFTsvXQOi229evAcONQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7l-0000000HYk2-10en;
	Sat, 26 Dec 2026 15:56:01 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7Q-0000000HYg6-0xSs
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 15:55:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300539;
 bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=;
 b=hlGykai4og9Mgd++0ETiA7EdcgsxQesUhUondjAe0Er08ijtCPasgPihAOmtj//+jJOPE5m6V
 8KK5QpVwJOfPUTIMW3uARtXR7fNVXdjsl4vv9EpG5zBdenEMrbSUIQOtV6D5oLaDBA/9lKeGKAr
 uPGK8KYb1EDf54mCDBpah1E=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300539;
 bh=EkKHywgAqVW+Mk4Rjf0lwH8Epj9bQl1xKUxd/JpgVoY=;
 b=PfXTZuPKH9l/jRV40bifwGr2koswHpLUEnkR8MRvwhKN7ixSDg+p69gX61X0PLy1IDR8H3tlu
 RzO4yKqEazu9pBGET0Mg+IfTw6Fwlr1aIfUhwyR6R7WLgHXp1YD/iFjwFoU4UzjU1wLRPdXMvhb
 j3zG5Ir9wU1TlxyN2wfpyV0=
CFBL-Feedback-ID: 6b2fe37265b735d5819236cf:a2f312ba8857ea053a26fd858afa4948
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37265b735d5819236cf
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:10 +0800
Subject: [PATCH 1/3] ARM: EXYNOS: Invalidate the L2 cache when resuming
 from sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-i9100-suspend-v1-1-47d9e9d9a361@lineageos.org>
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
X-CRM114-CacheID: sfid-20261226_075540_543807_2B55944B 
X-CRM114-Status: GOOD (  15.21  )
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

If VDD_ARM or VDD_INT is off in sleep, the L2 cache comes back with random
contents. The early resume code enables it without invalidating it,
and a Galaxy S II (Exynos4210) hangs on wakeup.

Disable the cache before sleep and leave it off until outer_resume(),
which invalidates it first. AFTR keeps the early resume code,
as it does not flush the L2 cache.

Fixes: 7c6035b63b02 ("ARM: S5P: add L2 early resume code")
Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
No mainline Exynos4210 board turns these supplies off yet,
patch 3 is the first.

Tested on a Galaxy S II with a kernel based on the Android Common Kernel
(6.18.70): 3 of 3 suspend cycles resume with both supplies off; without a
fix, either one off hangs. Only build-tested on mainline. Not tested on
Exynos4x12 or Exynos5250. With secure firmware nothing changes.
---
 arch/arm/mach-exynos/common.h  | 1 +
 arch/arm/mach-exynos/sleep.S   | 7 +++++++
 arch/arm/mach-exynos/suspend.c | 7 +++++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-exynos/common.h b/arch/arm/mach-exynos/common.h
index f4c0d33a2..0b3697bfc 100644
--- a/arch/arm/mach-exynos/common.h
+++ b/arch/arm/mach-exynos/common.h
@@ -130,6 +130,7 @@ static inline void exynos_pm_init(void) {}
 #endif
 
 extern void exynos_cpu_resume(void);
+extern void exynos_cpu_resume_sleep(void);
 extern void exynos_cpu_resume_ns(void);
 
 extern const struct smp_operations exynos_smp_ops;
diff --git a/arch/arm/mach-exynos/sleep.S b/arch/arm/mach-exynos/sleep.S
index ed93f9185..98bca5c1c 100644
--- a/arch/arm/mach-exynos/sleep.S
+++ b/arch/arm/mach-exynos/sleep.S
@@ -43,6 +43,13 @@ ENTRY(exynos_cpu_resume)
 	b	cpu_resume
 ENDPROC(exynos_cpu_resume)
 
+	/* The L2 cache has random contents after sleep: leave it off here */
+	.word	0x2bedf00d
+
+ENTRY(exynos_cpu_resume_sleep)
+	b	cpu_resume
+ENDPROC(exynos_cpu_resume_sleep)
+
 	.align
 	.arch armv7-a
 	.arch_extension sec
diff --git a/arch/arm/mach-exynos/suspend.c b/arch/arm/mach-exynos/suspend.c
index 22d723553..3510e98cd 100644
--- a/arch/arm/mach-exynos/suspend.c
+++ b/arch/arm/mach-exynos/suspend.c
@@ -305,7 +305,7 @@ static void exynos_pm_prepare(void)
 	exynos_pm_enter_sleep_mode();
 
 	/* ensure at least INFORM0 has the resume address */
-	pmu_raw_writel(__pa_symbol(exynos_cpu_resume), S5P_INFORM0);
+	pmu_raw_writel(__pa_symbol(exynos_cpu_resume_sleep), S5P_INFORM0);
 }
 
 static void exynos3250_pm_prepare(void)
@@ -543,8 +543,11 @@ static int exynos_suspend_enter(suspend_state_t state)
 	flush_cache_all();
 
 	ret = call_firmware_op(suspend);
-	if (ret == -ENOSYS)
+	if (ret == -ENOSYS) {
+		outer_disable();
 		ret = cpu_suspend(0, pm_data->cpu_suspend);
+		outer_resume();
+	}
 	if (ret)
 		return ret;
 

-- 
2.98.0


