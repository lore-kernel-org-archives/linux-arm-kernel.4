Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC3D606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=khK+G2Y1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DmgK2IGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=; b=khK+G2Y1cMbp+IdIlKVV8LnA2V
	sPAgTusjbgKroA3FOmx+pGu98twetSWTsHQdyzi9B+BbyA2IYjFRVP7Ik/tddqKyfhFf8ooM73jyO
	Ow1bUrZmlKJehXFFRwgiuV7Cb2XtYSIeGjXpx7ib0YluzjcsZPImu3LeKj5ojz0JCvNsHJyFaerju
	GChc6ktkVE+H59632w2M4TBkFlKTD6DqKnz3xMlqIC47RAPWEh30PA6sQKY1mTgrYLWrSQXBcvgLS
	txIq927LzH1N5GN3RkQ5Icj3UuT/ls6t526JpwpWDzLZntswuAJFvW5VvZySQvbPydl8tOQB+sFOz
	J7l3Ddmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeQb-000000074Vo-3nLy;
	Mon, 07 Dec 2026 19:31:13 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeQZ-000000074Uu-18Lo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:31:12 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55be673e029so42121cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=rhPBbYLjx7OH8wkII8xAloHMt8bHWAbuTWnrIrSEhz8eDg/8YUUOx2xbsiQBNCIZ80
         d8Emj0xPPTPZ/o8ECP02Zzyd9AzdpLXnmEN5raeMjMbYoS+fbt8RsqOJrMChImX5NR1g
         sABHJAP12D2lMfp45VJLA0NXZGP+kb7aBY4tmyTjyD7DGhiISponbhrsVnS+hEfeKQ6P
         5fCOX5VYR8JcoAWG/Asftc/GSmZ8Aowzqx/CYrZQNk1KFBJhl+0SCL32vIYQXp5PToVk
         ft2aaHfGGCNZ3437xgf6Vhq2fYxaUQTsDluy13wkNBwvxg3L9/iSngGeuOg2RuZRl4ZH
         uKyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=Pa9yfLcGWSYjhEhRvzL2yrWjsS5CC/g8DvL3hvxgL78=;
        b=F7AxmNFlECmJfOeAeM2NLlfHhI1cfUBOd4r3AxVCOW+jG6Kc7oysYSAZ7Jk2t46N+Q
         NUoy+TO6lCzhSKV+9XrJbf4C2cvk/7nHAFIqo5G+uGVtLI3mJg5rUsOa98rqbHntXygE
         lrjACBcAOKMXtPReZAwUHmTF5WJq3iBiWThTt3SEIoajWIOM6AdL7fcg++zB+5UE8KYT
         zI1hMdvBZVJ3OdEYJB5LWSlzkffBDQc08awrCsKFTIxNbxujPITuCrtMUI3xCYmY40ok
         1KWemR6sPpLaLZwKBOqfCfySM9g6yA8/mtC1w2aBh8q1JyirSxmRmYZEWKpQptcMDWVn
         KPAA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=DmgK2IGgXpBX6yOWXyG180xqGw0mSbscbk7+uOjYhGvdRozklHyI/z08tJynTjvo+s
         jCl/xXmTnzp9YLA7lIbou1NAM0kDUAYK6ubcmGDvv4sDbl25Kdsh9r+1mHv+PAkPGZZx
         DH6eqNV48nKTHdaRu+uvdpXJDSqOtcx0WTjnMNIYzPPI/CAk9FfSGIW53frx9Un0TfLJ
         xIldTK8oNSeq3AsYQ4Dr/65XRFU5gOcGKR44kDony8+e8emnXKtYxIlA8sIZ2LK43A8O
         95RZx10LjpNLOCvwpLk58V8Hw4MmlPU8PPApJOy+DYFvVXWw/YLyGC6gGEv8qyUu78Oj
         V7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=co76xbGRWX2DQlQAvRRaO471VgibXiemZML63m2Z1vLS4tbmX3C/6xy84peEl5zA+9
         Bfcfk16yuHVNSqyJJvvHRHQsaxwrMS2SuSmXx2zIWegxjo5M21CDAaSoDgDE+ZV9Orlm
         QTbo9QaAKS+AmRrb1TvxnPvIAKzmWFUdDpv1KHulCFRQ09mYN4mXO+Wh0mVw2UR9GsDD
         06dDk05xdPGsx3krszUJq7506hAiww5CxrpNWfWSHvvxSUZlRW7ToMHwa3p00jTDc0Ju
         Lzww8BnDnCFBEKK2zJKk+lWgOtcCw6dP7fs6jce+llcfOluArCjyiogeG9JtDhEFMS3y
         ewcw==
X-Forwarded-Encrypted: i=1; AL+hErH63uS8qh42ZF2D5gefQkRzacKWXkr0jFTFvr0o7+srRl8D4L3M1+oDDsg5R1K69+5kCNpLW6RU0Y6OeBc7bc+9@lists.infradead.org
X-Gm-Message-State: APuU4Z9f8BdASrb33ITAfM/IH1VjosN9F1PwhMBZGzVRFS6j+rnSeaYi
	oJUOrqHmrSfRpoqqqR0SEZ9n+PAGVBQB5TkltgnYANQ4J2UZIgnICrH2ztFXhghV8pN990kNdeL
	7hVqbQC62dmujpcEIdIy7aZ65bswccQ6eK5LIUxaN
X-Gm-Gg: AZFdTZc3e8qmxElDxbTV6xDh9qjL234z36embSaNDEsD1IU4i0zKmbHSolqK/uNZ0dQ
	3qPrUQ/OsNWxQER9LnNvQ78z/0NcR4xfzv6VCtX8iye+L32to9BxVl0KjUXi2SoiuLv4bzf054c
	nE+rUfzhIcPk8wXnAbBBDwxIKdjX1sRYERu3K8FkHuLqGnaDW2n/G1FL3SV6T6fvObjWpNg4Rar
	3daAfol367UWuELjzckpEqW11JNuuJPrzUQcwv4r0e5z8+oQnEu62VltWWQspzkbkCZ3X+kG26H
	8TdwhimWD2+VOF8mHtML+JFzL7fwBtQYGiYu4OTURqV58kbiXBTHSniIRXqqOA/Bp2MeuF0Acj4
	6571VtGk7WBespmYt6xSmQZ+hRtN4jCsKbk74ymjEpKs602zqu1PIYX6KI4qAJ2giAY0=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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
X-CRM114-CacheID: sfid-20261207_113111_314254_F6F01C9D 
X-CRM114-Status: GOOD (  13.78  )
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian

