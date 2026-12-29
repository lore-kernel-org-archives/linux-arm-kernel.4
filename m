Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B241606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zm68XxIo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0fmGpf9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=; b=Zm68XxIoXMxoveQCvtn+1XqdN5
	e0QiuoE3KEd1G7TcA09vfmZe+ezqs+bj63aUTC0sqDUo8IW6zS0lTtR7S0D9nsMiatsirOYtfUK20
	yUQESVwKxgKDHFmq9rSLZpgCBkkWBvnnq9TPNT6qYv6HG5Ob/v0lGH4Cj1jbpzJYTm7YJ1JIxlhRE
	BEcmn4VUKJ6VCvzFSSCNB3FNHqv1e34CTg4a5PFwPHlHBgGd9Qz9uwI16vVW+e7A7ElOu8UO8ufvy
	ZThIeQ+DpnHCHnNyPI42aEZj1s4E2ulnrnKRO2vLiLkucF2guLh3QUqhlvq73sfgM0yDQxjgZJySF
	0zenwIvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiV9K-00000003ouJ-0Aio;
	Tue, 29 Dec 2026 11:13:50 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiV9H-00000003otz-3rDe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:13:49 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8f262056765so3003642b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542827; x=1799147627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=;
        b=u0fmGpf97BVi0Cx4SzuLGfFFdWKl9f92ltkWhg1SRQ6FdysvIXOJR6EYSyElsi81BB
         g0eggYs3sSHD/G3QAl9/nygBMlpXVHB1VXrUFNcri++wGsODpCl8vIh02/2r3DRP3fnf
         VZMwSjz40FXTcQrSpY68GREDkXRUi/JbpvcBCpsMCnjODRgcmELHzSSgZVkNWDs3DYOk
         BNf0Lo4N0As9BBia98t5FSVyEd5mfRBU8Svjs6Oir5MIwlTEEaBjOmgqAZ6dcRM+wx4z
         SwggRUrLRjac6eiZlbwatTYChMQGA+K7Bio13AnF5rDOrHVI/a60aFGUyJ4WE5AvOMmr
         Bd3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542827; x=1799147627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=;
        b=bc2bNXvusgyTdXCoEpjzbll6eF9mFqbPTM7w7LEM9pBkDQDwNA3m988KNQfSRN5Eox
         bFd0ZlM/VYYiYHPsVxm+furn9XNgBsQFO8DvZvS24X0R1TGBF0uwjCHbHhjYjywPzNrP
         j9Y/mM+8P2PCRAK+MGDy++cOGL77XB7KnurNPyKmWZmn2867KdpnQ4ZRqGCNZk0BNWeQ
         H629nXp+rkhQawi+iuUVvcemzhIuyZG0D0tH72LpGnHfAcdIsX0VIHoymDZhH2DWaLPj
         jM85BoH381cjbbxXHjsjb2nSay8Dobheq3cZJBJLSPlRDgitcGE0pkVLI4otgaoG/jlr
         OLTA==
X-Gm-Message-State: AB4q+uHscDJoF7yvjzMh+y9bujG26nsFFVE9KcDICp93nQGeUJyNmllF
	WgMkSAI3vmPcHFN3jfKRyLGDirDDWINll/8SEAPDYOO8KbLsAs4EUWRf2mEFzf8Qs5I=
X-Gm-Gg: AZFdTZf+Mn2ImXHegD8R9JHE9dofV05mfvnzzQgi60yCMK3ldJrIkUF/MIs/6N/VV+6
	cGx8VObWy4oCO8zqmnO7emf8qd59Xf1M/GjVFUcLEJNcKDwNcI77sG9/5t42B5u5snqx93XN60/
	nZ1Ih73DoBnfCM7HClPrk34PQkT5gaZ2SkzgN340Wn9n+mME1Y7cv2rCLpX9e77PVUUVZ35PKRZ
	RPdTOxwayzYC9V9pNrXRH7TKs4qrAVwNCmhnL2J8QcwOA1x99G57CCJWbq9ra37qV0jOkD0t2UN
	SU4VMF6Yk4lH/0IcAeQjAmrr3qYRXygfpHjxGoqr5HB2QtX9QfRMWYIMH/3LKOyfyCjMhu9iiml
	5aV4OXJPowLFcal51l9qminSf2b1+h/OZKBVimqnRRmGDN83pP4LidVsoqfnCrBZ48gAGpymgEz
	CJZ2uDwykcGsg6JjruwJRCQHcNMJ6ySifedYyJUKmBKvIHzqEsLIVuo4lG3rIXXwI41Mqo6hPZP
	pEw62/8jcGZbOEZNCz8qUz1h4q6K1j3k/nFaMky5R4cP1PFbovs0oTIY2YVvdfwQ3JJxA2dPxjn
	CGECXGyftWcEXyl4/vuH278i//N1O/fhK9tj1Nb+KKpyAkQ5PNDgZrNnjwcUY+5R
X-Received: by 2002:a05:6a00:234a:b0:8e1:899b:ebfb with SMTP id d2e1a72fcca58-8f274c07613mr16844465b3a.7.1798542826787;
        Tue, 29 Dec 2026 03:13:46 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm22580516b3a.25.2026.12.29.03.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:13:46 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Jason Baron <jbaron@akamai.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] ARM: static key used before jump_label_init() during parse_early_param()
Date: Tue, 29 Dec 2026 19:13:44 +0800
Message-ID: <20261229111344.7434-1-lty2wxm@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_031347_983577_8C9D0A95 
X-CRM114-Status: GOOD (  10.28  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Russell and all,

On Linux 7.4-rc6 (292ac9b693fa), booting an ARM32 kernel with
CONFIG_JUMP_LABEL=y, CONFIG_MEM_ALLOC_PROFILING=y,
CONFIG_MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT=y, and the kernel command
line parameter "sysctl.vm.mem_profiling=0" triggers a warning during
parse_early_param() (and panics immediately with panic_on_warn=1):

[    0.000000] WARNING: kernel/jump_label.c:230 at static_key_disable_cpuslocked+0xc0/0x100, CPU#0: swapper/0
[    0.000000] static_key_disable_cpuslocked(): static key '0xc21b00dc' used before call to jump_label_init()
[    0.000000] Modules linked in:
[    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted 7.4.0-rc6-g292ac9b693fa #1 VOLUNTARY
[    0.000000] Hardware name: Generic DT based system
[    0.000000] Call trace:
[    0.000000]  unwind_backtrace from show_stack+0x10/0x14
[    0.000000]  show_stack from dump_stack_lvl+0x34/0x70
[    0.000000]  dump_stack_lvl from __warn+0xf8/0x270
[    0.000000]  __warn from warn_slowpath_fmt+0xb4/0x168
[    0.000000]  warn_slowpath_fmt from static_key_disable_cpuslocked+0xc0/0x100
[    0.000000]  static_key_disable_cpuslocked from static_key_disable+0x14/0x1c
[    0.000000]  static_key_disable from setup_early_mem_profiling+0x160/0x1ac
[    0.000000]  setup_early_mem_profiling from do_early_param+0x58/0x88
[    0.000000]  do_early_param from parse_args+0x228/0x330
[    0.000000]  parse_args from parse_early_param+0x6c/0x7c
[    0.000000]  parse_early_param from setup_arch+0xf0/0x1e4
[    0.000000]  setup_arch from start_kernel+0x60/0x350
[    0.000000]  start_kernel from 0x0
[    0.000000] ---[ end trace 0000000000000000 ]---

Reproducer (QEMU):
  make ARCH=arm LLVM=-19 multi_v7_defconfig
  scripts/config -e JUMP_LABEL -e MEM_ALLOC_PROFILING \
                 -e MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT
  make ARCH=arm LLVM=-19 olddefconfig zImage
  qemu-system-arm -M virt -cpu cortex-a15 -m 1G -nographic \
      -kernel arch/arm/boot/zImage \
      -append "console=ttyAMA0 earlycon=pl011,0x09000000 sysctl.vm.mem_profiling=0"

Root cause & caveat with a naive fix:
In arch/arm/kernel/setup.c, setup_arch() calls parse_early_param() at
line 1138 without having called jump_label_init() first (unlike x86,
arm64, riscv, s390, parisc, and loongarch after commit ea68d444a658
("LoongArch: Move jump_label_init() before parse_early_param()")).

However, simply adding jump_label_init() right before parse_early_param()
is not sufficient on ARM32 when CONFIG_STRICT_KERNEL_RWX=y:
parse_early_param() runs before early_mm_init(), so pgprot_kernel is
still 0. When setup_early_mem_profiling() subsequently invokes
patch_text() -> __patch_text_real() -> patch_map() -> set_fixmap(), it
hits the guard in arch/arm/mm/mmu.c:__set_fixmap():

  [    0.000000] WARNING: arch/arm/mm/mmu.c:401 at __patch_text_real+0xa8/0x100, CPU#0: swapper/0
  [    0.000000]  patch_text from __jump_label_update+0x60/0xe4
  [    0.000000]  __jump_label_update from static_key_disable_cpuslocked+0x70/0x100
  [    0.000000]  static_key_disable_cpuslocked from static_key_disable+0x14/0x1c
  [    0.000000]  static_key_disable from setup_early_mem_profiling+0x160/0x1ac

leaving FIX_TEXT_POKE0 unmapped and halting boot when __patch_text_real()
writes through the returned fixmap address.

Since kernel text is still directly writable before paging_init() and
mark_rodata_ro(), patch_map() could potentially bypass fixmap when
pgprot_val(pgprot_kernel) == 0, or early static key updates could use
__patch_text_early(). I would appreciate your guidance on the preferred
way to handle early static key patching on ARM32 so I can prepare and
test a proper patch.

Best regards,
Tianyu Li

