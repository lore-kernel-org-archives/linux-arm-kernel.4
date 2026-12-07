Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=THo0ayY9;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GLiQRdDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=; b=THo0ayY9Ya5LNK/HgZ9YrPd2BG
	QUlWMEiIbmqeFW7i3t4z4e+f00NqjReq9xQ9NcU/Nwpr93xJxXPioijxvLmPdWlRxMXdwXH0yvGIG
	t8yq9o2zQKmZhAngqCd3Fdulwrr7dcdFFOhnA/+dV6qGGyHVAMvwZKd+JA7zg+Wsgf4reJyhyexWq
	DzxXg+b3LV0pyDcmkeQQ6rZKiebOIVBBL0gPmtE8iHVFppjXwpBzeoiElQ3ZrhJAF/C85oF/+yaEN
	TGV4nlrhNLmo/sEudgUagjwWEFfVF39bB25y7xuEzejxXQRHkYAD/AJJRhLTjnZojf9Yv/26Dy5zr
	K3X6pdNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeNz-0000000740N-1QBD;
	Mon, 07 Dec 2026 19:28:31 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeNv-000000073zj-2muy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:28:29 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55c7445cf85so40151cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671707; cv=none;
        d=google.com; s=arc-20260327;
        b=J0V4bUzH+BLetINGNlbMnMNVeKY2KDgu5LyyenxeSiwhoevChHi38hxprbDVPnjDlb
         5GqMot/TNNIf/AM48ziJStnQ3GM/khfrrT3KBAtbb84ckY0xTTJWLrMct9QQBXNDoyTR
         OKfkGjn4ee4mnByYRhtQKVvIIA8ZMQDen0DRyAd9cXocd8kjOlFHktJPDag7Hj1oMH5M
         zRNXVvLGt/t1SCoE4LUbwdY6SjYNyONoPx8uw1ENQ/d1N6aXHfYdfoXAgwb3uNzANxnc
         lpnhz1X1wkgY2oU5VgVi93WHkPwY9P2DatTnoxo1t7JCa9y1021CwlGwgKYK/Vs5Bai8
         YI2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=LDqYM3gegE/PDT3knVYVkPJ+dbMPxVtMkVwUM2irf0I=;
        b=N5KkKLK5NJK3UB2fA/as6ekFV/VsVl5RU3LEVWFrgCM/NqmHXNI0lU4sTe9bvBaVlu
         vy0d3kIn9YrvXUTuzrl2lyWxGk/3FOT+ieemgK4JQCDlmh36C28l43Zm/l7lbj29R8dS
         EMOd+8sRszMjvfnYfwZrmyLkpzz5pNjbVYACW+a9Acyfygpd/jUWzb0ASpk8NB2GPh2Q
         inEV114IkDTPPohBt59/96jZ9GzMsEs9fphapxRMBjZQLmUo45rZJpdolcoZ3RGnBfkW
         JQH/MxWcOcBPzUfWnZZs7AAatvYrmoftwmkFLh86wzLuO5x53X5fCksHd2H9vgUawsw3
         kFLA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671707; x=1797276507; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=GLiQRdDCb6S85fOHqnDvSgeoQNgoXoGsaUOJub5WA58lfAM6JYK6MiFHVPHJLcPZBe
         9rjWNA/QMm4mtygsGrnBDhkI+H6RRj36YVYeZ7Yxom4Ri9UEhRlj1R+Omfdt3vjwrAqP
         JdC6MRz6sQFCSX0yDo4w1HeSqEn5n/GEgudsOKE6S8xg9EGPdDZOou+v4ChAuA0F1cgZ
         ucpU3T/na/7iK6lWPqH1WNDpsgP2avmf8q3/04MvXYuhYKT7Hexmitku/r8ONcZbk//G
         n5cVI1iRf/bnbXmEgL1pJTosZDK5XCxvVYboPzyBU8IDz552N+nvQz3Epq5GwRQGR1U8
         dmFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671707; x=1797276507;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=TVAw/oHDC15bUx1qIcm0Ilknn6ANqNJElohyvxSLTFsdNqi+IEzMqAjnVhoFmmjr+q
         ziKdnM7vHIpdustjK4yKtKnOzJvnGBPMue1CHi9UiJQpESoqtbaL2jz7AUDs5852aIBY
         U2vquK2qtvBu3Y97PEUs7Jwtr277q8DzshAcY9qOhnPxMUy9X5Ey6QFvieaB3So59LhH
         4wFGN/K+NSxlNICPNWHa5g3RERQOTEz4PFrnLqxRvbTkCbo0vbr4z4qojgaQeyZD4lWp
         NX/L7s5kWv8/w4WDpxiog0QxciY/IqWffo+g2F+ixaVCccN8uNhSKqUad30srqZL18A8
         MOlw==
X-Forwarded-Encrypted: i=1; AL+hErHTbMy8S9a9LyQh7eVz9kORtxNxIiSOUwUJU+7BFnXqnDYleIdI4Q27S4qcqDPo9s8qxHYSzYDtMZbkkSHabcLK@lists.infradead.org
X-Gm-Message-State: APuU4Z/xOWommWtNpGouE6mcfrTayZ95U5YZ/IBQGIo8gJsiPWmewVBU
	Njl8k1rJD7z+8UQIY6s2TwNs8I+Kkj9CsvYnE7Gw2XBPSVK3w5j6TRr1laF/6Qm0eoTW6TNVPXW
	0CmGyKHCbhBjuXoIL+q+LnkJ1pEaqxMIwI6fKLkuH
X-Gm-Gg: AZFdTZdeLPL+JdwvpL/aPyClqEzgi+u+SRMDyXFKYVm5f4lYlMt0iJQ+njwmfoxCLkI
	7u4w0cZEWJyd18HkSKZ/lQouVC4r/RaSF1LQKlxBAsGCwyhppfGR438ta9cCtWoXkJm8B4r04ty
	nFosJh+v2kXAfzKN97dCxlCiEVeCeDguUSua+Ny43dKU2KE1ECsCCqWhQ13QQqnQnznvcmoirXy
	MSRCjSnG/OEW3vsfBI8Y70Iu6qoBILMLoDdtRjIq9FEOxLWo1KzWsmX7y2pYUe8nIe5qIcEpo1y
	1xGUgHPEe1PoMpAey+IGnzlUUk6PN/WRA/2FEqpc61Gb9LOClgd3HIlu6A3B1E2QegYvBgTaXJ1
	NLWFY1GgFlrcC2Nwat6AsBtQuoXJuzL6845NKv0Eta3cAqcZJ1ieA7A77LgBTF301ChQ=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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
X-CRM114-CacheID: sfid-20261207_112828_428952_C1227AD4 
X-CRM114-Status: GOOD (  14.88  )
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian

