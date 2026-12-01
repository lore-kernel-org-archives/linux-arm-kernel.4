Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807E9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+U4CamV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6NcDfe6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uopYmQWIOLcvuQd7/Q1diL5G6QDFJb+mWo39Tv80aXg=; b=o+U4CamVsJdVhN
	K8w9X6cRS5arq/dCeMnRQQgpCRZ4Mku3VqKYe34nIkVD5yveO2xtSzf1dTS0xwYxEio+/SykQSjmh
	M2Blbyq+KDXkIpzAs8weUFsEW0S80yaesXLuR27DzlUNsT0KcpnNEPI0rTE9/5yWyXXudFsRIeP9k
	JxNig978wWd0fW2jTKtcHjsIWcffNJd/L630Q4rbC9S809cKI2mdYGP5qQLisQscO5gjvz1CjdJNO
	CvBCnr+GwX1Tr+aLhqh+zlLCzQIzEj3DGj5d0mqbPtCqfMGBNI6Z38pdpnzB8zHl2BRiU5kk/+anu
	6Z70ukXae5F5ZC3shzHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4F-00000006EGB-1Bnq;
	Tue, 01 Dec 2026 01:54:03 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3V-00000006De4-0VPB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:20 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso86128745e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089995; x=1796694795; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uopYmQWIOLcvuQd7/Q1diL5G6QDFJb+mWo39Tv80aXg=;
        b=S6NcDfe6JOIpsVyPtz7KYW0tMJXd1XNgxhPsA10OhQABgfz++uLcgeFym5m8OaGpgq
         eALWW+7iuArVCZJjg4rRgxt2BqBwJumtRB4qZMmQQT6Oe17jMJVt3PNs6BzEDqzRoIcu
         9cRw4zld03HxeDNovpnnnsDk7eL6/SFlRUX2kSrV33fWT0DjTvqkj13chsw0mdSMyEZo
         TK3cvSoyLGzTb64LnVlT23eX9znNn2BxQGV6kN//Lnk1+3pYlc/32SURxVymAlnxHzUn
         DdNdZaJozfKfLaNXrZO4Bd9oS7g7+B1oJF53wRVUYs7KfQLMeHQ6q3RI2q/lqovCWQ4H
         jF2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089995; x=1796694795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uopYmQWIOLcvuQd7/Q1diL5G6QDFJb+mWo39Tv80aXg=;
        b=N6UGnv6t+ca9FU9kmC0aq6WJKAJm3ZKQjYiqukAQPm6Debjcwc9KhbZGqJwZJpOvfC
         M/wJ3hQq0e1iSqVWkvffl95CKPTadepFbgT/eQ4840cxYIRgu7oRF7R1TUuJDNIKwher
         wsTPzWGXxZQpzbitvSvqlQHVLZQDe2EIZn5vc+M/+devbvOnIkYdYe7styv23oNWHQ3S
         u5WW3LdHSgMxMeihJ83NR7UfBLjkSDjNwTPOrlkrD0ZIJPJbXXc0AdxoBEaFHHfx9kr/
         Mjz0+zPSxxz84DEpRVLhMsbpdIAjyFQMRz59ggsgl3LLol/ssvdAGyDjviUBKZONiQBb
         y1QA==
X-Gm-Message-State: APuU4Z8fDqWOw3EAaaM36+CSXh/hlMFD3dthOV+lV8i00R0ESoYEXA26
	rO+DSiMKo/nhhHAFgOV63yJZCiYeWFmogYsPJM2Atm44OfztKYzAUu7CtnAljJJs7HMb/0Ov
X-Gm-Gg: AZFdTZfuoND/IVWS/zo0YrSZdDcc15hY1MNugphLExcn8CzOlAW5divF5mc5JBSYxUh
	z5cucWOA7Rl7kgS8HXChb4lfagMXBMPcho7FiH4tDaew5FtuWdP39WOz6v9BgC6wJun7mpAFObo
	RSCCYKEWlShY+lontOp07dW5a93OwzFg4Cly6vqqart3Zu2UB+D4InxEzM5anjob/Xzv/rVsSlb
	4YcowbU8HJ8lwe/aI1+D4l5Icr904Qt1a6vbVPvp0g7PeuwsKEXTlGpoXr6FwUwDCfYZJz8JQ9M
	erRpnclhmNefjXb1tgaw2/x0bi5Rh/fbHpf69+I5F5sUnWpSF51q8dzPWIIvGG1eZla0bfZHbkp
	Ta5lgGjj8LaZpxcWip2noqN08bbduDHKIyHgwtq2q6I/f4j2R6LGsAJPZbJ/OwNmbO4eL8dVq64
	vK6nzFkUQD+wQPyCKMi+j+qRAaN9t4aEdDFb00czbiF2x6JywqAyv9hvL3VCRb5y5OTgMk+cDBG
	WtgMQn8MEbEldEmn39EyTN6ZUP+HfuiaULOmCMvkRj6QyqfGbYwJtYJm61m7eolJaYoaH1MOZnF
	b+b1TFqy7M/RqyCFX2YoLTqJvuNJb0RsH7zESA==
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr104583975e9.1.1796089995356;
        Mon, 30 Nov 2026 17:53:15 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:14 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 18/43] arm64: Add arm64.pagesize= command line override
Date: Tue,  1 Dec 2026 01:51:50 +0000
Message-ID: <20261201015240.1017259-19-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175317_216894_60EF2D69 
X-CRM114-Status: GOOD (  16.03  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

Boot-time page size selection needs a way for the user to request a
page size. Accept "arm64.pagesize=4k", "arm64.pagesize=16k" or
"arm64.pagesize=64k", which set a new pageshift field in the
software feature override register. The page shift is stored in a 4 bit
field in compressed form, as (shift - 10) / 2, and
arm64_pageshift_cmdline() converts it back.

The override is only honoured when early_page_shift_supported() accepts
the requested size, that is when the hardware supports it and it lies
within the compile-time [PAGE_SIZE_MIN, PAGE_SIZE_MAX] range. As that
range is a single size for a compile-time page size build, the option
is ignored there.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit ca43672932d6d458c531e2b750d1e63da248fd35)
---
 arch/arm64/include/asm/cpufeature.h   | 11 +++++++++++
 arch/arm64/kernel/pi/idreg-override.c | 13 +++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
index 7d7b8eb7f72f..405291491866 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -18,6 +18,7 @@
 #define ARM64_SW_FEATURE_OVERRIDE_NOKASLR	0
 #define ARM64_SW_FEATURE_OVERRIDE_HVHE		4
 #define ARM64_SW_FEATURE_OVERRIDE_RODATA_OFF	8
+#define ARM64_SW_FEATURE_OVERRIDE_PAGESHIFT	12
 
 #ifndef __ASSEMBLER__
 
@@ -1050,6 +1051,16 @@ static inline bool arm64_test_sw_feature_override(int feat)
 					    &arm64_sw_feature_override);
 }
 
+static inline int arm64_pageshift_cmdline(void)
+{
+	int val;
+
+	val = arm64_apply_feature_override(0,
+					   ARM64_SW_FEATURE_OVERRIDE_PAGESHIFT,
+					   4, &arm64_sw_feature_override);
+	return val ? val * 2 + 10 : 0;
+}
+
 static inline bool kaslr_disabled_cmdline(void)
 {
 	return arm64_test_sw_feature_override(ARM64_SW_FEATURE_OVERRIDE_NOKASLR);
diff --git a/arch/arm64/kernel/pi/idreg-override.c b/arch/arm64/kernel/pi/idreg-override.c
index 2f132b44ef27..f2641106e164 100644
--- a/arch/arm64/kernel/pi/idreg-override.c
+++ b/arch/arm64/kernel/pi/idreg-override.c
@@ -216,6 +216,15 @@ static bool __init hvhe_filter(u64 val)
 						     ID_AA64MMFR1_EL1_VH_SHIFT));
 }
 
+static bool __init pageshift_filter(u64 val)
+{
+	/* pageshift is stored compressed in 4 bit field. */
+	if (val)
+		val = val * 2 + 10;
+
+	return early_page_shift_supported(val);
+}
+
 static const struct ftr_set_desc sw_features __prel64_initconst = {
 	.name		= "arm64_sw",
 	.override	= &arm64_sw_feature_override,
@@ -223,6 +232,7 @@ static const struct ftr_set_desc sw_features __prel64_initconst = {
 		FIELD("nokaslr", ARM64_SW_FEATURE_OVERRIDE_NOKASLR, NULL),
 		FIELD("hvhe", ARM64_SW_FEATURE_OVERRIDE_HVHE, hvhe_filter),
 		FIELD("rodataoff", ARM64_SW_FEATURE_OVERRIDE_RODATA_OFF, NULL),
+		FIELD("pageshift", ARM64_SW_FEATURE_OVERRIDE_PAGESHIFT, pageshift_filter),
 		{}
 	},
 };
@@ -265,6 +275,9 @@ static const struct {
 	{ "arm64.nolva",		"id_aa64mmfr2.varange=0" },
 	{ "arm64.no32bit_el0",		"id_aa64pfr0.el0=1" },
 	{ "arm64.nompam",		"id_aa64pfr0.mpam=0 id_aa64pfr1.mpam_frac=0" },
+	{ "arm64.pagesize=4k",		"arm64_sw.pageshift=1" },
+	{ "arm64.pagesize=16k",		"arm64_sw.pageshift=2" },
+	{ "arm64.pagesize=64k",		"arm64_sw.pageshift=3" },
 };
 
 static int __init parse_hexdigit(const char *p, u64 *v)

