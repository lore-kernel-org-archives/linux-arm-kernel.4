Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6F4606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPLMA3M+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRIL2sjy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LVq8EvgjEWij6BTSxv6avrRePxIQ8GpzEBAp7R+ubgM=; b=MPLMA3M+VFXZOi
	ejffBXDfZd/muqnPCEmJkHeSe1M604I6+MgBf9HgYCBXj6+8aTSbPsymh2X0IIXhTpBkQod3k4WIb
	ZAOZPVaYlpmCmVbz6NfDYQjL6WoCLBamhxLCGrx+o1PiokIa+YpVKLv30ZTasTNz0x3XbINCgrCN8
	YInYwRcfQofBB4U76Sgh63SRnded1bT8YtX2m4c3tKLjp6broAs+jg1C0I6IydmtWRmWKgwqpSUcN
	XNYNCfMNm9HucAfJoBYE3z0e0pKzLu1D2tcbhaIB8rvDFdAtVsM5D3erqOVzfsxBhYHS12b1vwOhC
	jls4OpaPtFuDxSTmJZRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJzY-0000000D1Vp-0bL6;
	Wed, 23 Dec 2026 10:54:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJzW-0000000D1Vj-0gBl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:54:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A679F41FF4;
	Wed, 23 Dec 2026 10:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED8A1F000D9;
	Wed, 23 Dec 2026 10:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023281;
	bh=LVq8EvgjEWij6BTSxv6avrRePxIQ8GpzEBAp7R+ubgM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CRIL2sjy/+oKSbetUIvFDt7qUeH2RDVlJocHyTgtASaVIkq3fA9JyTfvKSspgGfs/
	 zy7DgkOKa41fg3zVUA+7//lBPmIjrAaL8OC0Mw/rJzGaTi2XhFwqsGM48tIJYATtZe
	 gOfs8zk1MZ4ZAZPPJuoIghZiFtbU8bUER3bj2cvK0xCVBf5IJhLM8uXTkKhErBUhvr
	 f1g6GW1WhZJtLTVD6nCpT4p4e/a3oYBskmuLBzTScblKfGZidtn/kq/jZu0cnVF4hf
	 M+6Im3jHQZKtkuhcHg4QyhTBA+aVdiTW6aQEUFHemdBRxgkPMWx3uXRHymGDqju9Rx
	 7G/jw+/LD3tLA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 14/22] objtool: Reuse string references
From: Miroslav Benes <mbenes@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
 Peter Zijlstra <peterz@infradead.org>, 
 Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Petr Mladek <pmladek@suse.com>, 
 Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <250e72a3868f6302566a9b41f8bcca6499a98e24.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <250e72a3868f6302566a9b41f8bcca6499a98e24.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:54:36 +0100
Message-Id: <179802327634.22970.16347335833279295523.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5043; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=7BzUbjtdxmwmNUG4vxLG1TRDebyqQOJjkNMx81P9wLo=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmztFXm7/jqW3ltUwHrO8pPGzJcnJKZ0aTyV7jcUepawM
 mDtlhNXOhn9WRgYORgsxRRZXu91ljOckmugWf3uLswgViaQKdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Zwhk6BgxcHEKwFTrmrL/L+05lh/g3vLu2P8jRrd2uvtrB6h+/8nAli7jEL5jy9bi5c/fG7Ve0Hq
 idbYk+EnX5uTLZkdZKpmuGgla/tlqfORC0YPKT0cFGB3Yq+Kf8G+yCuVP7LM4uq1PYfETTplNK9
 SPnJFxOWGocOtk8tei1HUzXXnfmt07vep9wNTO/43b0gp3hK5JD2Bp/5foos+hdMNc3i9bZCXrp
 ZXyXT0a7wPf/haIVP8ll3jppFjKXtEnr07LRN6+fFGS9ZFxTWN837MCkWOTgzRKAuTvXJK90ON9
 NDllkuTPV4lchp6fXSa+2n1gY9yHNpF7L4o/Za0PuOP3Vfhg9zctox2bdt7NjjgZ0l31Z425jhv
 rtsJzAA==
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> For duplicate strings, elf_add_string() just blindly adds duplicates.
> 
> That can be a problem for arm64 which often uses two consecutive
> instructions (and corresponding relocations) to put an address into a
> register, like:
> 
>   d8:   90000001        adrp    x1, 0 <meminfo_proc_show>       d8: R_AARCH64_ADR_PREL_PG_HI21  .rodata.meminfo_proc_show.str1.8
>   dc:   91000021        add     x1, x1, #0x0    dc: R_AARCH64_ADD_ABS_LO12_NC   .rodata.meminfo_proc_show.str1.8
> 
> Referencing two different addresses in the ADRP+ADD pair would corrupt
> the memory access.  Avoid that by detecting and reusing duplicates when
> cloning string relocs.
> 
> Acked-by: Song Liu <song@kernel.org>
> Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> ---
>  tools/objtool/elf.c                 | 34 ++++++++++++++++++++++++-----
>  tools/objtool/include/objtool/elf.h |  3 ++-
>  tools/objtool/klp-diff.c            |  4 +++-
>  3 files changed, 33 insertions(+), 8 deletions(-)
>
> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index 8bf225d70d91..f7dda8ce95d2 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -1379,9 +1379,32 @@ struct elf *elf_create_file(GElf_Ehdr *ehdr, const char *name)
>  	return elf;
>  }
>  
> -unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char *str)
> +int elf_find_string(struct elf *elf, struct section *strtab, const char *str)
>  {
> -	unsigned int offset;
> +	char *d_buf;
> +	int i;
> +
> +	if (!strtab->data)
> +		return -1;
> +
> +	d_buf = strtab->data->d_buf;
> +
> +	for (i = 0; i < strtab->data->d_size; i += strlen(d_buf + i) + 1) {
> +		if (!strcmp(d_buf + i, str))
> +			return i;
> +	}
> +
> +	return -1;
> +}
> +
> +/*
> + * Add a static string to the strtab section.
> + *
> + * Returns string offset on success, -1 on error.
> + */
> +int elf_add_string(struct elf *elf, struct section *strtab, const char *str)
> +{
> +	void *data;
>  
>  	if (!strtab)
>  		strtab = find_section_by_name(elf, ".strtab");
> @@ -1395,12 +1418,11 @@ unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char
>  		return -1;
>  	}
>  
> -	offset = ALIGN(sec_size(strtab), strtab->sh.sh_addralign);
> -
> -	if (!elf_add_data(elf, strtab, str, strlen(str) + 1))
> +	data = elf_add_data(elf, strtab, str, strlen(str) + 1);
> +	if (!data)
>  		return -1;
>  
> -	return offset;
> +	return data - strtab->data->d_buf;
>  }
>  
>  void *elf_add_data(struct elf *elf, struct section *sec, const void *data, size_t size)
> diff --git a/tools/objtool/include/objtool/elf.h b/tools/objtool/include/objtool/elf.h
> index 092c7c8baaa0..34572d8fccc6 100644
> --- a/tools/objtool/include/objtool/elf.h
> +++ b/tools/objtool/include/objtool/elf.h
> @@ -189,7 +189,8 @@ struct symbol *elf_create_section_symbol(struct elf *elf, struct section *sec);
>  void *elf_add_data(struct elf *elf, struct section *sec, const void *data,
>  		   size_t size);
>  
> -unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char *str);
> +int elf_find_string(struct elf *elf, struct section *strtab, const char *str);
> +int elf_add_string(struct elf *elf, struct section *strtab, const char *str);
>  
>  struct reloc *elf_create_reloc(struct elf *elf, struct section *sec,
>  			       unsigned long offset, struct symbol *sym,
> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index e7ebbc153add..b5010ac738dd 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1593,7 +1593,9 @@ static int clone_reloc(struct elfs *e, struct reloc *patched_reloc,
>  
>  		__dbg_clone("\"%s\"", escape_str(str));
>  
> -		addend = elf_add_string(e->out, out_sym->sec, str);
> +		addend = elf_find_string(e->out, out_sym->sec, str);
> +		if (addend == -1)
> +			addend = elf_add_string(e->out, out_sym->sec, str);
>  		if (addend == -1)
>  			return -1;

I did not check but I guess the compiler will optimize this nicely :)

>  	}

> sashiko-bot@kernel.org <sashiko-bot@kernel.org>:
>
> [Severity: Low]
> Does calling elf_find_string() on every cloned string relocation make string
> cloning quadratic in klp-diff?
>
> Previously elf_add_string() appended via elf_add_data() with power-of-two
> overallocation for amortized linear scaling.  Now clone_sym_relocs() ->
> clone_reloc() linearly scans the entire section from offset 0 on each string
> relocation, calling both strcmp() and strlen() on every prior string.
>
> When many functions share a string section like .rodata.str1.1, this makes
> large livepatch builds quadratic, and the second half of each arm64 adrp+add
> pair for a new string always rescans to the tail.  Indexing section strings
> in a hash table would keep lookup and insertion amortized linear.
>
> via: https://patch.msgid.link/sashiko-outbox-268032@kernel.org

I think that the optimization could be done later in a separate patch.

-- 
Miroslav


