Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E18606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ie07eZfq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PO5xMmaU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=; b=Ie07eZfqe9Z2K6xBAL70+EUNSS
	C3VTsfh0AZTgSqGosEa/+Pt/6Jm9yz05Rzl+6crBkDNrhczcGLlVSwFW/y/jLgFxQ7XTXotARJDsO
	MqXfKXLl3fKhbXsKUMOJWUo3UI7svvHds5J4FIMNqNN/BVOjTiMVLJR2m2EWGp+N6zSEy0mHtNsQL
	2n3zoGWWVbp4zJxdxWqdEXRejZ+sXWLsTyYAEyzuOLrxiLLMi2tOLjDxZrHPYtupkt8knc6wk2pDy
	/wX6QW7XQ0pISJlYu50vdQEi38MTQpJ3pb845C7izrdvwAIDN8lbsqME3gBB33N/Sq97/Q65KBv2t
	L/XpbeqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe5-00000009JZE-1phj;
	Tue, 08 Dec 2026 14:58:21 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdi-00000009JLG-1Xfs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:04 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c514c051a65so422968066b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741873; x=1797346673; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=;
        b=PO5xMmaUlvSgrnqPNPZjmNSTtNX9wSyvuWVcZ7QkD6CeXVhxm357aZR2bBE+PjHHbF
         rtesaKhNlx2o7pb7qd3K/0zFLgwTsp0Wkb+YLJ4mNIsEFQqIzmZ0/UpydRnKIDhYZiuH
         W9Ii9T3AnXPVtKiGIqZaulWvv6pKKgHyixy0KLzN88fPRcqpFDikTE0LvKIDdgylDDHP
         tTp9Y7flTnpkYU5neWyZzQqZKsfRe/ZREUSa+FyekGNnBPwP9NW5ozdE5yD10DYQSn3J
         08SNO9HhcDuhgBgPD8QfNkUdNmcrjPieDrPOq2UYp56+Qe5NgYit+ISbmvdgvX+1oBtm
         UrhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741873; x=1797346673;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=;
        b=0RENOzQ0VpuO+abSnCph132ponfFZIhxoYLYB/txp2HgKimsJpdBJTW/QsWl0/qUWH
         QfUBwInVGPBsQgKHQ+/+qfNdHIBFdynJCFWm4+Ldd1u0k4EOe9hkUE4cD99FHOz5ZgLP
         ZKuBJv1yF9rPcpSmAiqDh6t++Wv+0kyV7a8x2ectuJBKRwaYlnk0JOf2+8xhdNYNZEo5
         Rhd6gjC1rQUI0DVoz0/HqVrdAppbCo2XFkuKcAavhMCeOwL9TGeWuLMu1O2kk6Edszz9
         CHAV7sbT+yPdWNq6dETdwp9K4FT+qrZMBzGpLOMH6fvinSftDdDzUNjjl9EbDCFExziM
         Sw5Q==
X-Forwarded-Encrypted: i=1; AL+hErF+QTN4GhaMdit/oR9Ev2zRlDbesceYo+KMrJnoi9PyK00oEzL5pk6wu1+sZ7ho7E3FO1WdLmx0EWIlMiw5wbcR@lists.infradead.org
X-Gm-Message-State: APuU4Z/YMotdDJJKIqxeAASo8lkBlHL0cwKW/sGxqivjY/jeaFhBoHLF
	/CbCpkz4MGl0Y5i9iPA5u36mUWUGo1NNz2WjafhqUvoVf4A6iRqcpDM8FgbNo3vGt0COg/GxDzC
	oFg==
X-Received: from ejbg19.prod.google.com ([2002:a17:906:3493:b0:c55:83a1:59fb])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c89:b0:c3f:dce3:20d5
 with SMTP id a640c23a62f3a-c52621ff886mr915571666b.22.1796741872767; Tue, 08
 Dec 2026 06:57:52 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:53 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-7-58c53f87610a@google.com>
Subject: [PATCH 7/8] arm64: Introduce set_pstate_tco() helper macro
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065801_769403_FF071699 
X-CRM114-Status: GOOD (  14.75  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a helper for setting the PSTATE bit, similar to other existing ones.

Prevent the compiler from reordering it w.r.t. memory accesses through
the "memory" clobber. This is particularly relevant for this helper, as
there are multiple tight sections where the kernel sets/unsets it in
close succession.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h            |  2 +-
 arch/arm64/include/asm/sysreg.h         |  2 ++
 arch/arm64/include/asm/uaccess.h        | 16 ++++++++--------
 arch/arm64/include/asm/word-at-a-time.h |  4 ++--
 4 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..a78b7c9afc66 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -243,7 +243,7 @@ static inline bool mte_disable_tco_entry(struct task_st=
ruct *task)
 	 */
 	if (kasan_hw_tags_enabled() ||
 	    (task->thread.sctlr_user & (1UL << SCTLR_EL1_TCF0_SHIFT))) {
-		asm volatile(SET_PSTATE_TCO(0));
+		set_pstate_tco(0);
 		return true;
 	}
=20
diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysre=
g.h
index 7cba1216efd2..e719ce01fd05 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -105,6 +105,8 @@
 #define set_pstate_uao(x)		asm volatile(SET_PSTATE_UAO(x))
 #define set_pstate_ssbs(x)		asm volatile(SET_PSTATE_SSBS(x))
 #define set_pstate_dit(x)		asm volatile(SET_PSTATE_DIT(x))
+#define set_pstate_tco(x) \
+	asm volatile(SET_PSTATE_TCO(x) ::: "memory")
=20
 /* Register-based PAN access, for save/restore purposes */
 #define SYS_PSTATE_PAN			sys_reg(3, 0, 4, 2, 3)
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 7f1ac7280c8d..4744acb51e2f 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -140,13 +140,13 @@ static inline void __uaccess_disable_mte(void)
 	 * kernel MTE fault. LDTR/STTR don't have this risk as they use TCF0.
 	 */
 	if (kasan_hw_tags_enabled())
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		set_pstate_tco(1);
 }
=20
 static inline void __uaccess_enable_mte(void)
 {
 	if (kasan_hw_tags_enabled())
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		set_pstate_tco(0);
 }
=20
 static inline void uaccess_disable_privileged(void)
@@ -298,11 +298,11 @@ do {									\
 	__typeof__(src) __gkn_src =3D (src);				\
 	type __gkn_val;							\
 	if (system_uses_mte_async_or_asymm_mode()) {			\
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		set_pstate_tco(1);					\
 		__raw_get_mem("ldr", __gkn_val,				\
 			      (__force type *)(__gkn_src),		\
 			      __gkn_label_tco, K);			\
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+		set_pstate_tco(0);					\
 	} else {							\
 		__raw_get_mem("ldr", __gkn_val,				\
 			      (__force type *)(__gkn_src),		\
@@ -311,7 +311,7 @@ do {									\
 	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
 __gkn_label_tco:							\
-	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
+	set_pstate_tco(0);						\
 __gkn_label:								\
 	goto err_label;							\
 } while (0)
@@ -402,11 +402,11 @@ do {									\
 	__typeof__(src) __pkn_src =3D (src);				\
 	type __pkn_val =3D *((type *)(__pkn_src));			\
 	if (system_uses_mte_async_or_asymm_mode()) {			\
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		set_pstate_tco(1);					\
 		__raw_put_mem("str", __pkn_val,				\
 			      (__force type *)(__pkn_dst),		\
 			      __pkn_err_tco, K);			\
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+		set_pstate_tco(0);					\
 	} else {							\
 		__raw_put_mem("str", __pkn_val,				\
 			      (__force type *)(__pkn_dst),		\
@@ -414,7 +414,7 @@ do {									\
 	}								\
 	break;								\
 __pkn_err_tco:								\
-	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
+	set_pstate_tco(0);						\
 __pkn_err:								\
 	goto err_label;							\
 } while(0)
diff --git a/arch/arm64/include/asm/word-at-a-time.h b/arch/arm64/include/a=
sm/word-at-a-time.h
index be51e81e1f9d..dfc7203d9249 100644
--- a/arch/arm64/include/asm/word-at-a-time.h
+++ b/arch/arm64/include/asm/word-at-a-time.h
@@ -65,9 +65,9 @@ static inline unsigned long load_unaligned_zeropad(const =
void *addr)
=20
 	/* We handle synchronous exceptions so only use TCO in non-sync MTE. */
 	if (system_uses_mte_async_or_asymm_mode()) {
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		set_pstate_tco(1);
 		ret =3D __load_unaligned_zeropad(addr);
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		set_pstate_tco(0);
 		return ret;
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog


