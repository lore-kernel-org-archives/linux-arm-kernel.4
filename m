Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039CA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0/qD//k8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BLqXyRPe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=; b=0/qD//k8TJ34nk1JFiF4EUwAJ8
	8g3TsFzRK2tD44mMFs7k03tLmhY03XhmQAwKK4uhHmnyqQ5AZnruiK8a8Ll2eK9X12nlc8HVxs53k
	AyTAJn3WSf5hvsa4kWwqqAxoGYiNphahFM/5jcAzfU4PmhE0noUYrP9DYgrGtjbaJT3RkSbDF0D2l
	eVOaeKymJ3K0Ih/XNoFS33U7EO0woXZjMPS5zPCPQOiRVxiuHuV+ssrtrGqes6xEMHsS+PcI3NeBC
	7yvz1Ca1GOvkoZlKO7hvbkyCHr8yZIEDxH44x059QdxNsNFFYC/i7t5kBv4i+ARk8pbIp9delhibC
	orN7IPqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbi-00000009AzL-3MNW;
	Mon, 14 Dec 2026 23:37:26 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbF-00000009ANx-3dAc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:00 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-386c3309469so159772eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291416; x=1797896216; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=BLqXyRPeoeBGSa009acfPNTUZY/0Ja9NwFTnZS+bz9axUomTfPtNERnYOKkBAX+Cni
         v4iweUPm1uOmcaBNSltr2cttDeNKqXZ7Jwg8ZLutjmuw4msOMmvWxXcSYiyXksRvLlA/
         W7m3wmw7VdHeaAX+UEo3tQwL0XeLtFaBw/BoQ5i/7BC4OpGi5Cju8JsyXFW2/iADT+wM
         WcOd9imP51U1y2AiqtIN0+tw9YZS/3cI4p0NdRMCM6p7EzZZw2DXHl32BAXmJ9uMmZu8
         agNKf9yZneLxEJxDN+dFO0fVJorAwn3FWE7P4l9DnPmnEw9PipWWxhoLqGU5zA5LKFO2
         kDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291416; x=1797896216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=S7daT3yu32Q2kChgwlA8BjBKTNk4bwSiiexZoAdwm/u9qCHz2g5HDtiNS2E7vViJKU
         A8Wi445zpkCxJuoojasrR12hgKsaFhNtsxzw851nHGI5+MdDkcTrCEaA0kuF8GP8GvCl
         rmvu5zllvEZGZx+avKGxNP/pRKBWBV+PYOrm2JfIEREkDn3r4cSKZw+hoCPWwmYp/OrL
         wnnqZWz83gaHgo6YRqlzfyq6kHyw0T/WoF/R0u+Hby50UgWO27ChuFqrdgOSkwSDZH5C
         HMqcPGi0WxrMqsnvTScR+CxIr063SRWit6gwGrSd7if81xCSy9kxbgAPPFDk7IlCxriS
         Mwbg==
X-Forwarded-Encrypted: i=1; AL+hErGdndGGVbE8nqzMWP0LgKa16fueXD1MncHrYIsV2XQq9lfyzFKgFzq8nB5ZvUHYpn9JHBQUGMMZKMlBwgGHA7Cr@lists.infradead.org
X-Gm-Message-State: APuU4Z90xPNjvBGZMnNbiFVRqcN0KhkrJ3ujzNTk0QG458tpRO9BRZdP
	9qaQJqAnrGR9bslUx1aLogSOeAsr+8btbTsAN9dfUUIPQpfiIe1orQJg0G2nUzGCKagkIb5rhQL
	+VmyoIfXgfQ==
X-Received: from dlgw15-n1.prod.google.com ([2002:a05:701a:cc8f:10b0:1b6:27c4:9f76])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:d20e:20b0:1b5:39fb:c6ba
 with SMTP id a92af1059eb24-1b783c1abc8mr142774c88.35.1797291415829; Mon, 14
 Dec 2026 15:36:55 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:18 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-6-irogers@google.com>
Subject: [RFC PATCH v4 05/15] unwind_user: Support CFA based on any register
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153657_955068_3B1ED178 
X-CRM114-Status: GOOD (  15.48  )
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
 include/linux/unwind_user_types.h | 6 +++++-
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 2c0435c90c82..c68e4878f413 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -55,6 +55,7 @@ struct unwind_stacktrace {
  * @UNWIND_USER_CFA_FP: CFA = FP + @cfa_off.
  * @UNWIND_USER_CFA_FP_INDIRECT: CFA = *(FP + @cfa_off) (DRAP frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) (sigframe).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -62,6 +63,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -88,11 +90,12 @@ enum unwind_user_reg_rule {
 
 /**
  * struct unwind_user_frame - Evaluated unwind rule for stepping one user frame
- * @cfa_off: Byte offset added to the CFA base register (SP or FP) to form CFA.
+ * @cfa_off: Byte offset added to the CFA base register to form CFA.
  * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -110,6 +113,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 23555d599f51..634de5c2a092 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -158,6 +158,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws))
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
index 31c74f408193..7de39771772e 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -451,6 +451,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -560,13 +562,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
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
@@ -577,6 +578,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.56.1.987.g2ec0ab4260-goog


