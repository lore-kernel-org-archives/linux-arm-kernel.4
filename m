Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AA6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 23:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wJDZLYcd;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U/kHFaPX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zg7VYSmqepNaGU3KjOxdevGI/4hJhVlZDzwxMuH/ZXw=; b=wJDZLYcdE5pmPx
	l4F16nDdQ+K+nm8u+zMwG/IbsDO2Ymedm/5igZC7nNNhVZKD2n4n/Ot4s8B0jBRBO42Httnj5Hjtd
	9dqxh0McHAywnlQKlP8VCj/s4o7KhCXOZSPKOYd5CyVC+1Qy4dQycDmPoBD/mzSLWvDYjR33s9BDQ
	FrT2unGzVARRQr8icTzYRZoS9n2hxUgfBpRk4DfKRGUoa6mQIDo2EibINZjZYt2GSQ11zbEGrDXel
	UpUFz2fflFYDf/zzpXZMSa6A0PX4B1uPMOJsS/tfNl8M8pVNYmvtQqK362cHbuoeRUEcYUfk7IUdR
	PuZ0t/W0YJnB/we9yXrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9ca-0000000294C-2S7J;
	Fri, 11 Dec 2026 23:01:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9cX-0000000293a-2h7l
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 23:01:48 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6DD93143D;
	Fri, 11 Dec 2026 15:01:39 -0800 (PST)
Received: from [172.29.22.51] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AD74B3F86F;
	Fri, 11 Dec 2026 15:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797030102; bh=7UKKl9CehCNNcwn3amSFujqq9gsCgTCA3c7Km1oaKaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=U/kHFaPXYU8NDoqaUfq+WvmtPmcbRTuHhL8110IDDW4+kAfc0b8L3eiJtwDrYQIQV
	 avMtIe++iISOsiUE/C2KYG0XCXDB1TT+Y1XabsCGhkkMIoDQxWLRIkiPRFsG3Q5AaD
	 eBCQFkSdPb9g4P+FPJ7hE1tyu7DITGuN9tmseR0E=
Message-ID: <e7aad5ff-a968-4d79-addb-1c1bfac8dac8@arm.com>
Date: Fri, 11 Dec 2026 17:01:35 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] arm64: module: Emit BTI veneers for cross-section
 calls
To: Ard Biesheuvel <ardb+git@google.com>, linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, will@kernel.org, catalin.marinas@arm.com,
 mark.rutland@arm.com, Ard Biesheuvel <ardb@kernel.org>,
 Mark Brown <broonie@kernel.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>
References: <20261005110511.157016-4-ardb+git@google.com>
 <20261005110511.157016-5-ardb+git@google.com>
Content-Language: en-US
From: Jeremy Linton <jeremy.linton@arm.com>
In-Reply-To: <20261005110511.157016-5-ardb+git@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_150145_890533_03D929C0 
X-CRM114-Status: GOOD (  44.58  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


See below,

On 10/5/26 6:05 AM, Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
> 
> The compiler is permitted to omit BTI landing pads from static functions
> that never have their address taken, but are only called directly, even
> if those calls originate from other code sections.
> 
> This means that calls into a module's .text section from .init.text,
> which may need to be routed via a PLT if .text is out of direct
> branching range, may result in BTI exceptions due to the indirect calls
> performed by the PLT veneers. (Note that calls to .init.text from .text
> are not allowed.)
> 
> The 'solution' is to emit yet another veneer - this is what the ELF
> psABI for AArch64 mandates in this case.
> 
> So derive an upper bound for the number of veneers that may be needed in
> the core module region to ensure that any call from init code that ends
> up needing a PLT can be directed at a veneer with a BTI landing pad, and
> allocate the additional space.
> 
> Then, emit these veneers as needed, i.e., only when emitting a PLT entry
> for a call from an init code section to a normal code section in the
> same module. In practice, this only occurs when a module's .init.text
> happens to be allocated far away from its .text section, which might
> happen when the initial 128M 'near' module region runs out of space
> between allocating the core module and allocating its init region.
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>   arch/arm64/Kconfig                  |   7 +-
>   arch/arm64/include/asm/module.h     |  12 ++
>   arch/arm64/include/asm/module.lds.h |   3 +
>   arch/arm64/kernel/module-plts.c     | 128 +++++++++++++++++++-
>   4 files changed, 140 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index cab741a695f5..23879cb05d6b 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -210,7 +210,8 @@ config ARM64
>   	select HAVE_HW_BREAKPOINT if PERF_EVENTS
>   	select HAVE_IOREMAP_PROT
>   	select HAVE_IRQ_TIME_ACCOUNTING
> -	select HAVE_LIVEPATCH
> +	# https://lore.kernel.org/all/20260812162058.612202-5-ardb@kernel.org/
> +	select HAVE_LIVEPATCH if !ARM64_BTI_KERNEL
>   	select HAVE_MOD_ARCH_SPECIFIC
>   	select HAVE_NMI
>   	select HAVE_PERF_EVENTS
> @@ -2198,10 +2199,6 @@ config ARM64_BTI_KERNEL
>   	depends on CC_HAS_BRANCH_PROT_PAC_RET_BTI
>   	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=94697
>   	depends on !CC_IS_GCC || GCC_VERSION >= 100100
> -	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106671
> -	depends on !CC_IS_GCC
> -	# https://github.com/llvm/llvm-project/issues/215547
> -	depends on !CC_IS_CLANG || CLANG_VERSION < 210000
>   	depends on (!FUNCTION_GRAPH_TRACER || DYNAMIC_FTRACE_WITH_ARGS)
>   	help
>   	  Build the kernel with Branch Target Identification annotations
> diff --git a/arch/arm64/include/asm/module.h b/arch/arm64/include/asm/module.h
> index fb9b88eebeb1..0bdac3db5719 100644
> --- a/arch/arm64/include/asm/module.h
> +++ b/arch/arm64/include/asm/module.h
> @@ -16,6 +16,7 @@ struct mod_plt_sec {
>   struct mod_arch_specific {
>   	struct mod_plt_sec	core;
>   	struct mod_plt_sec	init;
> +	struct mod_plt_sec	bti;
>   
>   	/* for CONFIG_DYNAMIC_FTRACE */
>   	struct plt_entry	*ftrace_trampolines;
> @@ -43,6 +44,17 @@ struct plt_entry {
>   	__le32	br;	/* br	x16				*/
>   };
>   
> +struct bti_veneer {
> +	/*
> +	 * Functions with static linkage may lack BTI landing pads if their
> +	 * address is never taken. E.g., a direct call from .init.text to a
> +	 * static function in .text may need an additional veneer at the target
> +	 * end if it is routed via a PLT entry.
> +	 */
> +	__le32	bti_c;
> +	__le32	b;
> +};
> +
>   static inline bool is_forbidden_offset_for_adrp(void *place)
>   {
>   	return cpus_have_final_cap(ARM64_WORKAROUND_843419) &&
> diff --git a/arch/arm64/include/asm/module.lds.h b/arch/arm64/include/asm/module.lds.h
> index 603f92a8a73e..52bd10766803 100644
> --- a/arch/arm64/include/asm/module.lds.h
> +++ b/arch/arm64/include/asm/module.lds.h
> @@ -1,6 +1,9 @@
>   SECTIONS {
>   	.plt 0 : { BYTE(0) }
>   	.init.plt 0 : { BYTE(0) }
> +#ifdef CONFIG_ARM64_BTI_KERNEL
> +	.text.bti_veneer 0 : { BYTE(0) }
> +#endif
>   	.text.ftrace_trampoline 0 : { BYTE(0) }
>   	.init.text.ftrace_trampoline 0 : { BYTE(0) }
>   
> diff --git a/arch/arm64/kernel/module-plts.c b/arch/arm64/kernel/module-plts.c
> index 7afd370da9f4..e2c009cce96c 100644
> --- a/arch/arm64/kernel/module-plts.c
> +++ b/arch/arm64/kernel/module-plts.c
> @@ -66,12 +66,48 @@ static bool plt_entries_equal(const struct plt_entry *a,
>   	       (q + aarch64_insn_adrp_get_offset(le32_to_cpu(b->adrp)));
>   }
>   
> +static u64 module_emit_bti_veneer(struct module *mod, const Elf64_Shdr *sechdrs,
> +				  u64 target)
> +{
> +	struct mod_plt_sec *pltsec = &mod->arch.bti;
> +	struct bti_veneer *btiv = (void *)sechdrs[pltsec->plt_shndx].sh_addr;
> +
> +	/* Look for an existing entry pointing to 'target' */
> +	for (int i = 0; i < pltsec->plt_num_entries; i++) {
> +		u64 dst = (u64)&btiv[i].b +
> +			  aarch64_get_branch_offset(btiv[i].b);
> +		if (dst == target)
> +			return (u64)&btiv[i];
> +	}
> +
> +	/* Allocate a new veneer */
> +	if (WARN_ON(pltsec->plt_num_entries >= pltsec->plt_max_entries))
> +		return 0;
> +
> +	btiv += pltsec->plt_num_entries++;
> +
> +	btiv->bti_c	= aarch64_insn_gen_hint(AARCH64_INSN_HINT_BTIC);
> +	btiv->b		= aarch64_insn_gen_branch_imm((u64)&btiv->b, target,
> +						      AARCH64_INSN_BRANCH_NOLINK);
> +
> +	return (u64)btiv;
> +}
> +
> +static bool target_needs_bti_veneer(struct module *mod, const Elf64_Sym *sym)
> +{
> +	if (sym->st_shndx == STN_UNDEF ||
> +	    ELF64_ST_BIND(sym->st_info) != STB_LOCAL)
> +		return false;
> +
> +	return !within_module_init((unsigned long)sym->st_value, mod);
> +}

Is this sufficient? At least a number of these cases tend to "work" 
because the local function naturally starts with an instruction that is 
a landing pad (ex: PACIA*).

So this check will create a veneer where one isn't needed in that case, 
right?



> +
>   u64 module_emit_plt_entry(struct module *mod, Elf64_Shdr *sechdrs,
>   			  void *loc, const Elf64_Rela *rela,
>   			  Elf64_Sym *sym)
>   {
> -	struct mod_plt_sec *pltsec = !within_module_init((unsigned long)loc, mod) ?
> -						&mod->arch.core : &mod->arch.init;
> +	bool is_init = within_module_init((unsigned long)loc, mod);
> +	struct mod_plt_sec *pltsec = !is_init ? &mod->arch.core : &mod->arch.init;
>   	struct plt_entry *plt = (struct plt_entry *)sechdrs[pltsec->plt_shndx].sh_addr;
>   	int i = pltsec->plt_num_entries;
>   	int j = i - 1;
> @@ -80,6 +116,16 @@ u64 module_emit_plt_entry(struct module *mod, Elf64_Shdr *sechdrs,
>   	if (is_forbidden_offset_for_adrp(&plt[i].adrp))
>   		i++;
>   
> +	if (system_supports_bti_kernel() && is_init) {
> +		/*
> +		 * Check if the target is a function with static linkage within
> +		 * the same module but in a non-init section: if so, point the
> +		 * PLT entry at a BTI veneer instead.
> +		 */
> +		if (target_needs_bti_veneer(mod, sym))
> +			val = module_emit_bti_veneer(mod, sechdrs, val);
> +	}
> +
>   	plt[i] = get_plt_entry(val, &plt[i]);
>   
>   	/*
> @@ -277,11 +323,66 @@ static int partition_branch_plt_relas(Elf64_Sym *syms, Elf64_Rela *rela,
>   	return i;
>   }
>   
> +static int count_bti_veneers(const Elf_Ehdr *ehdr, const Elf_Shdr *sechdrs,
> +			     const char *secstrings, const Elf64_Sym *syms,
> +			     Elf64_Word cur)
> +{
> +	int count = 0;
> +
> +	if (!system_supports_bti_kernel())
> +		return 0;
> +
> +	/*
> +	 * BTI veneers must be emitted within direct branching range of the
> +	 * target function, so that PLTs emitted to perform calls that exceed
> +	 * that range can use indirect calls as usual, even if the target
> +	 * function lacks a landing pad. This is needed between init code
> +	 * sections and normal code sections, which can be loaded far away from
> +	 * each other. It should never be needed the other way around, given
> +	 * that normal code cannot call init code.
> +	 *
> +	 * So go over init code sections, and find call/jump relocations
> +	 * referring to symbols in the current section. If the symbol has
> +	 * static linkage, allocate space for a BTI veneer.
> +	 */
> +
> +	for (int i = 0; i < ehdr->e_shnum; i++) {
> +		if (sechdrs[i].sh_type != SHT_RELA)
> +			continue;
> +
> +		const Elf64_Shdr *dstsec = sechdrs + sechdrs[i].sh_info;
> +
> +		/* Ignore relocations that operate on non-exec sections */
> +		if (!(dstsec->sh_flags & SHF_EXECINSTR))
> +			continue;
> +
> +		/* Only look at .init code sections */
> +		if (!module_init_layout_section(secstrings + dstsec->sh_name))
> +			continue;
> +
> +		Elf64_Rela *rela = (void *)ehdr + sechdrs[i].sh_offset;
> +		int num = sechdrs[i].sh_size / sizeof(Elf64_Rela);
> +		for (int j = 0; j < num; j++) {
> +			const Elf64_Sym *s = syms + ELF64_R_SYM(rela[j].r_info);
> +
> +			switch (ELF64_R_TYPE(rela[j].r_info)) {
> +			case R_AARCH64_JUMP26:
> +			case R_AARCH64_CALL26:
> +				if (s->st_shndx == cur &&
> +				    ELF64_ST_BIND(s->st_info) == STB_LOCAL)
> +					count++;
> +			}
> +		}
> +	}
> +	return count;
> +}
> +
>   int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
>   			      char *secstrings, struct module *mod)
>   {
>   	unsigned long core_plts = 0;
>   	unsigned long init_plts = 0;
> +	unsigned long bti_veneers = 0;
>   	Elf64_Sym *syms = NULL;
>   	Elf_Shdr *pltsec, *tramp = NULL, *init_tramp = NULL;
>   	int i;
> @@ -295,6 +396,8 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
>   			mod->arch.core.plt_shndx = i;
>   		else if (!strcmp(secstrings + sechdrs[i].sh_name, ".init.plt"))
>   			mod->arch.init.plt_shndx = i;
> +		else if (!strcmp(secstrings + sechdrs[i].sh_name, ".text.bti_veneer"))
> +			mod->arch.bti.plt_shndx = i;
>   		else if (!strcmp(secstrings + sechdrs[i].sh_name,
>   				 ".text.ftrace_trampoline"))
>   			tramp = sechdrs + i;
> @@ -305,7 +408,8 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
>   			syms = (Elf64_Sym *)sechdrs[i].sh_addr;
>   	}
>   
> -	if (!mod->arch.core.plt_shndx || !mod->arch.init.plt_shndx) {
> +	if (!mod->arch.core.plt_shndx || !mod->arch.init.plt_shndx ||
> +	    (IS_ENABLED(CONFIG_ARM64_BTI_KERNEL) && !mod->arch.bti.plt_shndx)) {
>   		pr_err("%s: module PLT section(s) missing\n", mod->name);
>   		return -ENOEXEC;
>   	}
> @@ -335,12 +439,16 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
>   		if (nents)
>   			sort(rels, nents, sizeof(Elf64_Rela), cmp_rela, NULL);
>   
> -		if (!module_init_layout_section(secstrings + dstsec->sh_name))
> +		if (!module_init_layout_section(secstrings + dstsec->sh_name)) {
>   			core_plts += count_plts(syms, rels, numrels,
>   						sechdrs[i].sh_info, dstsec);
> -		else
> +			bti_veneers += count_bti_veneers(ehdr, sechdrs,
> +							 secstrings, syms,
> +							 sechdrs[i].sh_info);
> +		} else {
>   			init_plts += count_plts(syms, rels, numrels,
>   						sechdrs[i].sh_info, dstsec);
> +		}
>   	}
>   
>   	pltsec = sechdrs + mod->arch.core.plt_shndx;
> @@ -359,6 +467,16 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
>   	mod->arch.init.plt_num_entries = 0;
>   	mod->arch.init.plt_max_entries = init_plts;
>   
> +	if (system_supports_bti_kernel()) {
> +		pltsec = sechdrs + mod->arch.bti.plt_shndx;
> +		pltsec->sh_type = SHT_NOBITS;
> +		pltsec->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
> +		pltsec->sh_addralign = L1_CACHE_BYTES;
> +		pltsec->sh_size = (bti_veneers + 1) * sizeof(struct bti_veneer);
> +		mod->arch.bti.plt_num_entries = 0;
> +		mod->arch.bti.plt_max_entries = bti_veneers;
> +	}
> +
>   	if (tramp) {
>   		tramp->sh_type = SHT_NOBITS;
>   		tramp->sh_flags = SHF_EXECINSTR | SHF_ALLOC;


