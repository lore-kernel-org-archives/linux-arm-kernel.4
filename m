Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9643A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GEuM3cem;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5iGTdAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=; b=GEuM3cemNfYfehWvQhEecYKagn
	E2XSFOjzLEISBe/e6WCvroZH0JKYpTMbjtT75Lm2KHZlcyu1T6W/Z8JoDfKEQLFUo/nuSs5ju5NR4
	MCrSvO89AUM+bW0L85hiz6f+sXi0XDRCV6rrAI+yjySHPHBp/12gf2foxXyeKcE3+8B13cCLVrb21
	g+k5w8fYci5XpseCjLDcKjI/KssFsYOx0r+WRbYspQO3lc93hlkYvuBewrIqsUj0ZcihpZK8vp4VJ
	JSMDm9YB9/VU7AupFnz0BWl0NH5bh3L92n9LXOtXu+v7HSbYVCN5bwK5iKPgEv4hOPiUp7p+xyIUq
	bZ/C3H/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeMB-000000073dR-0UyQ;
	Mon, 07 Dec 2026 19:26:39 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeM8-000000073cc-1pFB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:26:37 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-55be673e029so39771cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=DyxgMkn/gcknBOzVU4GzR/yCgc5YjjbI+7XmMlFOXaF1t6l/SJ77Uk9gagx8jgDLT/
         hhKSNY6wP/zfpcoHZDfwgSHjyuTv/F3xZA6aZGf+gJLbgHcWTDFf77P1GV9Xp/zuJRAJ
         Q7QZDy04YTMuHSPMzSCk6cuUC+rj1kgU9q2vVs3nc1qqyW8TNNlvapVkxfyW3s5JIuyz
         QYbci6NiPVd2OA+qU4cKsIlkNuW9XT6lEOvXDYHv3H7cd40x0MD7sejRe1GqHwpy+gvS
         x284KvSmge5Omlk9SdtL41J+1ITqhfh2VAFtZ+rgxfFI0p1t0m20LOekhVkyo3f19msx
         ip7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=PkntkIT8m2gpyd39/QKjbQy+BLx/39udkukVsabaAtU=;
        b=bRm0ElxARrEHaNii41uMn2d1AtZ5uYCMsDSGbyYmjcShyw9LH90dDDr83Bl2vQBPMB
         GCq8/x9ITRk4aTLNOg3uZ4twkBQxRPes/wK6Xv0gaF/7ro1dKiPb6MTKn79y25bp4b2y
         xJRQHVR22WktUszr+XCbECwhR2h4psX+mdGj5u8CndBIHQqmmo7QcrU2KIUC7B9i7N4Y
         jKD/Qlhc2ryltXjgsv5T4t2wEWWdxHsijt8q3RntMXpj8nuvtFWfXt2/mipWJ2+DePX/
         lPgVn5Ug13Agbe4EwiDyT2rnftrWFxnikvHC2uAvkPV19WpN+2jUXxNCkub4+KmGURWG
         hAag==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=X5iGTdABu68yjMB+St+ddRqsX+rREWz/JerLPmSa703YXpvnQF+THLW+Be0DJnXJ+L
         /z4ZWyaKRY1kv9Ld5qQzrp6LZvRdj2OLhEZqr6MWOkeiBbpvxMsmApKCUPqwAHeKxvZb
         fYVVSlSz7vfM4EXeP+QJVE9EWtSrAjZJVbu3qU67bbNMUPVATQX6LzqJJdzCRjc4eWdL
         JmPd/CHuwbWQ7g7SDEB88d1uCU7juUXwhDS8EhOIySIU9kf4SJgkbnAxqMmdboB4imjI
         U/woHl8v5KArHeHw8iv4b72uQDXTj/O0wcGzHdn8nDz1x3Uj+PqYdQWIWFnwcO5ZC1xB
         3v4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=RoWCqEon0qrRFzgOeHDQKBRRnrbohThAymtProgOQSFulnx/jgaFOHejdG9BfbiBoo
         /LGWy9oIbu792WXhHRWW0F3AMTcQynqGCJWNk3QruxDkwcnNkxBkiB1BiGRj/8trf6cp
         5zcYuxD5mNajgrijrtIoomvGQIr1nqOAMxDsoOm0elmJIvSWAUdcixIK/fLzvTm2hN2f
         F9s3/a57KEj6791S5dJqwmRpoUSE/2KqrpCxo2WkQ8ZE9Bo1XaR9WzohiLVSwZ47r5KM
         PuS5awsTdp2JAtmfE/CTjD0k0LNRrXG2MgcpFk9u7zjhrHTeLQk5NkmOW0/vHmAcvRGp
         EqqQ==
X-Forwarded-Encrypted: i=1; AL+hErHmiglZ14aHCD2MVEgNUofP/qJUnBKuxo5i+8m6AK8uDote6/Ndc35NtmsOUTDzIwFoecJqcMzdVd0FW6kTtCfq@lists.infradead.org
X-Gm-Message-State: APuU4Z+OQ2sUMQBPdNr0kDVVcUogXmAwpXiFTsXaYjyl+EqcGeye4lqK
	KiaUA0MnvYxihqTGARcSeZj+6FghaSSLSOmUH42YZ+5aM1K/T2cAko0BlgtyFYNHmPIScDHsRPY
	cmB/iMvQeROpEZmH1+COxXzDIIRMmc0hRYelrs0+F
X-Gm-Gg: AZFdTZfwkddSNSIbBomfRMVEK7U3lGg3yrOLq+dg+s73ftvPt11MZXcF/Il2NjWrajv
	M2A1a8bgNIE231EWpiHeEAmlqeRFXpSmCNyap5BdONLF+TaQvNaQKAOT3JWV6/qO7Wk6++PGWDj
	JiD41QeB1Ccfko8inBqargUFMFjRXmbw1yXU0kfEBS2x9ulThh6pa/pqBLNyGD4yslCNV9ClORU
	ZPGjuVg6ViDOhiZ5o6Zd/UeCvT4BTh9LKsjvtVnQQcp4Gkg6g/MmhmsnV6mvaExll2WucA0+Qj6
	20x/Au00HW8andSc9d2++NbI9CsxS25/dv1u5W2YcagqOI7VoOE1NxugiuflZv4my7Yvedo2iHe
	HOHfLII2VMnMm4XGn1iGHkjoKlymd5EYUGOqCXw9SrTWmYXiHvUF+PFYSp3JzoLStyK8=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_112636_480503_ADB2A799 
X-CRM114-Status: GOOD (  18.10  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian

