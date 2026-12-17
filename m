Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A14606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEDcJ6uu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=oyNdP8Rg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JaKZdjrc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=; b=fEDcJ6uumSxEDlGB03vcgrTm+X
	IyrSR4CwHeHXwpeuPh7bE4zwxKmIJH07vFfuSx+N4H7zauFPbZx1P6qx9QLJ/m/RhBZJfE8FCzRQo
	LRtYxSnRRURzKz206P0B0sieLyFDbFuGpnvhysNg3ZYCzul8vQu5r7hLEk+E2vTSXjB4nOmRlWjmD
	b7OiTVJ3bOEut5a5w7VKno2j52Kdgw83kguDtPHwUI5h+/KJmq8H7hwui8QLd+1GyzMhq31o7fUMa
	ytOVp3k9mqN4ERABoHloLaEBcbsgKQAIteR036NDz7L1zgLS5I3xkxkYHY9b3Eoq79xPfKyyeZB7X
	X7300aZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Kl-0000000FmGQ-2F6b;
	Thu, 17 Dec 2026 05:47:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4KX-0000000Fm3Y-3DcR
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=; b=oyNdP8Rg1lXBLWI6h/RoK2J650
	FxGv3wxgFhq5rQ8043GI8oieKIQRC8K9P4E6DauklEQ/wCmwVVgYVfKHz3WMBJm0YM/Y1ZutwjHVg
	pJC08FSaX63yS3cWPNrGkQSP3HElokozRjt+YYT/0h86pHyCLJCOYb24EfyalNIg7Vilcfl0imHb/
	AmaOGZqMQMjTY4vHr0qYz+B4rc3/XTN88YPOHd3Egssfm/K8rN9XD6l5KkiqUzZZPTSVvXJVEn3T8
	fWtt8IEfTazqsoSIWmiSMRAw0eT+zgynbw+RM6WPW7lzMakxA72roQBC7ZzcU36uGLkFeK2aUUKGR
	vqMpWdLQ==;
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4KU-00000007HvQ-35gx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:04 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b77be1cc6dso415383c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486420; x=1798091220; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=;
        b=JaKZdjrcEtZnaJ0bBOQQwg+ONVjU4333uwxsvD6ci1Vzvw/JQfJyyH8LfcW8/Dad1E
         ON/9EEVtOvUZR7IJvMucGgJaI+HR4L3zHf2PvdeMFGxN5CQBsqN1cAemYz5c3ITPOiLO
         cK0fT1eyfqac+nJ1ay4y5hJLK6i7U7yLbr3b2scXKuYxiA/z9T2GT/HejOgjgo84uSfk
         a9WKajiCTlX/gFb+HYEuFaD890OjcVfa+4j9hGiefwhgi2iY/qPswJfyuDvoataUI0Lq
         MCAh8QCM35K31P1iwnE1Ka5tgYz1SV8FHmugM12SdPYTvxuoCFkRSzw9ywOgW8C777cv
         MheA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486420; x=1798091220;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhIPgbLi3UYIYfDwsdpr8dfRvxdlPBBtilEOvc/w5Xk=;
        b=le0jOEATzkQRHxTTIHxrhErM6iypyAEEbk5xNvI//QrVXuioWTpBcmitnMwRmq9leD
         7mn6G/3Gj1NCeDnvqL4mqgAygY2Zez3E9WSOsBZfCYqxel968KjI1vJR9QrtaSzxWO27
         81XjNrSBEAsZfQJcMatJC31A8DCVHazrEGj/KsPnZ5GDh1XnNI8SzzCsLqTBoy7wEjOY
         tWJ+UY8Qcy4N/PRdheCwhhdHw+KljJSzlMeXreePhvVyNfvfnTD+gJq5mlIHxdLvpXwB
         /DuKmAgQGRUu6A6VOxWYV4TgIxrfetmg88JoRPTlwZ5j1IAGlJDyvFtDujTJ5DksoHfg
         /NCQ==
X-Forwarded-Encrypted: i=1; AL+hErEKa7jptToFjM+IHXfMqodYfxmeMTJUISMLc4suPlquOF+mBaNXk5R60YAWSnVekFcgqakLO+eIkBGapIvRriA/@lists.infradead.org
X-Gm-Message-State: AB4q+uHH4Bpdar2bGaDBqCiXwa+6WFqqNdJZzUbKaBvf9jw0ENS19nSk
	wyUokVN/7yVW7Dmr6tAMFsras1c4BC5dBdDBwzs5hGTk5/fuBo4wOzuON8Seth/ybeZjtssaSTa
	N/AhICfG8Ug==
X-Received: from dlea8-n1.prod.google.com ([2002:a05:701b:4208:10b0:1b7:7751:f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc50:20b0:1b7:743c:39bc
 with SMTP id a92af1059eb24-1bc0aeb4d64mr704538c88.14.1797486419858; Wed, 16
 Dec 2026 21:46:59 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:20 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-6-irogers@google.com>
Subject: [RFC PATCH v6 05/15] unwind_user: Support CFA based on any register
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054702_978875_B1FFB97D 
X-CRM114-Status: GOOD (  15.93  )
X-Spam-Score: -7.6 (-------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_CFA_REGISTER and cfa_reg to
 struct unwind_user_frame, translate them in kernel/unwind/user_cfi.c,
 and use add_user_off() for overflow/compat-width checking]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/unwind_user_types.h | 4 ++++
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 9d8b705b41b0..b4915b20cebc 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -57,6 +57,7 @@ struct unwind_stacktrace {
  *                              (DRAP or stack-realigned frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) + @cfa_deref_off
  *                              (sigframe or stack-realigned frame).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -64,6 +65,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -99,6 +101,7 @@ enum unwind_user_reg_rule {
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -117,6 +120,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 096e7935291a..2af3737648e5 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -170,6 +170,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    !add_user_off(cfa, frame->cfa_deref_off, state->ws, &cfa))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER: {
+		unsigned long reg;
+
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &reg, frame->cfa_reg) ||
+		    !add_user_off(reg, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 5a6cb1a7076b..40aabf6456dc 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -493,6 +493,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -598,13 +600,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
 	/*
 	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
-	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * FP. Register-based CFA and SP/FP/RA register rules are forwarded to
 	 * unwind_user_next_common(), which resolves them via
 	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
 	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
-	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
@@ -616,6 +617,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.98.0.rc1.299.g237ac43ce3-goog


