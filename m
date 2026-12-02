Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9071A606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePDIxC5b;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YTTWnoTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=; b=ePDIxC5btu1kea/EMd3kiuwJUN
	+o9FSOQyTHR8FKfCJ1fVyP8l1tvdKYj9CgIRAwWP8QSfSH7guSILs5gGUHngcTLa08DT/C8NJAjQ3
	UtDY5dsop7M4b9XGmGpbEe2WMK0KDMibb+1/y7DNLKG9f35cKW0+HrZ2IVL4TCylnlRgEHKgXKq/S
	4PYgAzJzzBz6N0UNMArozDRSbb1tPXH429ZCxNofSfomfhsWVLi/jLVTcXZwnjRBlRWcAidQvfbz+
	jHmwBya8vDrxTsa3cef1L8qLN9y57aiyOOkn0uq11/kvql8M72ZlRtdBghA7uXe9z4XJl74v9d1EQ
	1O2Te1mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhjs-0000000BBmR-1sTi;
	Wed, 02 Dec 2026 10:39:04 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhjp-0000000BBlU-0CGy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:39:02 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-3863db981d4so17704177eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796207940; x=1796812740; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=YTTWnoTjA8PYNsqOvjdGdZDHJ/SNQgRxfmSCHQVWAEnQ7L8+U2TytP6LJTFfsuphxQ
         MoLVE1UURqgynyUU5RdMOElJyMqd1+qWvDCIOK93nY8iSap+MsVJrZG6fiNNffx2nBQ2
         Z2h1PVsqCjhRt7Y3uKRg6ILo9CdQvDdk9I6LRiODy3h+0zd8lj7sXizYihJimFLUOMnA
         3nnTB68pjinX+0sjw3Ij8V3b3+RY2JXYb5nCWA21VB6pq2HL2UKY7eF05012hOZWxf3I
         6XmfwBkQZKxhpIzAEdgHkZQJSGUyjZHhPddo9ROwhth3YfIXJUxv5P171WUDh3OokCIw
         NPDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207940; x=1796812740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=j/I3lBJLBkoOM9q6USsX1mDTLHDDcwhkK5dGMkm5T5uZ/Mjtql1R8Zsb/NwGoz+//4
         JOmBi+RjKYHb/Vav2Csgb1JajVQ6kJg9s8xK2Q7vAACimPAOYdGCrOIy8Inv5fjBGwBO
         Pet7EN77jV1lvD0TkQZABc1BVGnJN971/hYQP92hkF4PEEn1o2pLCxr2rp+r3URwiN9S
         mmP5x40hFQishVI/si7PfIRJDeY+0kdqLM2ByUBn2CVy3IlOko6F7fSxDrHRaaJEmy8y
         Z2Qmgnq1VraE2SvO7XWduZ/K/eKbQDpcVzwRkM7gSJxzSsFWTugZtQPktt71cfX1AGB3
         vFzA==
X-Forwarded-Encrypted: i=1; AL+hErFywgOuGaYJ9YF7PgZh7bc/FnzkW16Px86cLIFDgqoSfwn1cif6TIMteFTTva591CDBa5hzwrOT7iMY/VYcUqCC@lists.infradead.org
X-Gm-Message-State: APuU4Z/IVb10PL+nqoTNta+kVKWra9FQ5wjNIL4G1+RfTooTIvtdNmu3
	ufB0aZQA70yd0BN1ImGa3MRJqpb0QJdMy+o+gKNDdp4kYcopK/5IJzWD3sWtq/xnSQ==
X-Gm-Gg: AZFdTZdDsMVjpJeCnt7wE79cQrNcuiF8/OWf9CgOYv36LuNIes+e88x2le9lIKIlBfN
	TkOgxv2Cj7fVGctTbrGrX+pWNQuz5LF5qQfMv5HqzqYQvcojU0S1ytC/YyIRJpflqgGrla3or2e
	kl0+zMv/IJ0IEmPmzXhnS4y9txkNb9GQTWDKITvBzXVAU/3StBP7qdThpFhRDuap0URFA8d4Jgf
	tvaoKhCRSpKxtIDSwne3nXboP1IM5PJNnEPGU5Fh8sjSeIwUZKN/IxHKqBvmIqqENP1Ht53S+bD
	kkCDsjCPsOjSFly+gfAAOV5E3yKpC6QcBrFJwaYv250c6VSSK2HnKCzqDMc4qQBeW0JY8lKXHla
	PMN/4m4kYOupIIVoMP843D5oSMnb8zYw7cZ6ePf79mRKqoAibhnV25/0HCXJ+P61PC5V1N7rGpI
	lFONUTZdZzDxfky2tQHwWUNKPQ776XIjj+9hYU+XYD0EbOI6OA7vSTgfKoy8OUEbCQLk6dYFhyU
	P0QqffW+Euo/0OuyVGxZ0locoRM4hD+vB7A5kka3W4h+Gs5IlhLQLZ5zZ6s2bLAMN3Zwv7RPyZn
	UzdW3D/GGVnazepPOSv3WhTdRpYeDSVNvSNQZN1AUhvwNK2YhjJ3RHuenPs4MEW3iU15tPcNOfA
	qLQY4MqLrl9NEXTWD0g==
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr3714965eec.38.1796207939833;
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm58172718eec.4.2026.12.02.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  2 Dec 2026 17:38:53 +0700
Message-ID: <20261202103853.3885406-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023901_124896_2DA272C2 
X-CRM114-Status: GOOD (  15.23  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit f918e380449880824c415a39214b553aa7f64d5d.

Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
This exposes a bug in onboard_usb_dev, which loops in deferred probing
for about 90 seconds during boot, and systemd goes into emergency mode.

A fix for onboard_usb_dev has been posted [1] but has not yet been
reviewed. Revert this commit until the bug is fixed.

Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
Signed-off-by: James Clark <jjc@jclark.com>
---
I am sending this revert at the request of Thorsten Leemhuis, the Linux
kernel regression tracker (see the last Link: above).

Tested on a BeagleY-AI: with this revert on top of
v7.4-rc5-48-g693c2e04e3f1, it boots normally.

 arch/arm64/Kconfig           | 1 -
 arch/arm64/Kconfig.platforms | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..dc4292f29a7f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -196,7 +196,6 @@ config ARM64
 		if DYNAMIC_FTRACE_WITH_ARGS
 	select HAVE_SAMPLE_FTRACE_DIRECT
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
-	select HAVE_SHARED_GPIOS
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..c52dc955df5f 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -37,6 +37,7 @@ config ARCH_APPLE
 	bool "Apple Silicon SoC family"
 	select APPLE_AIC
 	select APPLE_PMGR_PWRSTATE if PM
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for Apple's in-house ARM SoC family, such
 	  as the Apple M1.
@@ -336,6 +337,7 @@ config ARCH_QCOM
 	select GPIOLIB
 	select PINCTRL
 	select HAVE_PWRCTRL if PCI
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for the ARMv8 based Qualcomm chipsets.
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1


