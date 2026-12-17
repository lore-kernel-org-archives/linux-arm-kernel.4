Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB86F606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KWExASzt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qqke8ch5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=; b=KWExASztosgl5y
	Uz3DCcj1GrpVX5pITMF7PBnk898OP6CRKNu7lOjlrcohh0bFj/ltaWka5Rsjmg4CS2rS2TyJf7ZXW
	Jymsb8zVJnH449eduOh/W8LqIwfU08MhmybEn6P0C6KgBHYuJPfHoNGmUfoHVXgkaywYlKIAV0GJ+
	uOcvg86m6YVkXsXU1WMpLZLUTOBS/wGBhWNzmQCoD7mGg0LRcvM4nFiTNIB+uzXpQ7NPPzP/hmoXm
	cShhjTM0Bu915o+eOmeSNR0uXdO23iYTEkz+Stvjud6fM3hRUE42zbNCY8dOq8HgavpD+yATHuW81
	UwnA3Pefk8UCaG786K7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJli-00000000aTb-0kaY;
	Thu, 17 Dec 2026 22:16:10 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJjZ-00000000Z74-1Ulc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:13:59 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso11097465e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545634; cv=none;
        d=google.com; s=arc-20260327;
        b=a6tLEsi1hE3UuuEbOFSuhmszswFywrWmMvxZwixUbmmW/y6moa3Yqu5oEaa077Wx20
         xAcQCyU6RDZK2H5V5KO0wV1UTkU8+uA5fTtnzR44oQg1DR7gsZg+YHIgmYdjq8AFYpxZ
         Syr61h8VKGguFbpb5zpZSwWSOTfuqgrxfJv43So6CDvbh115GhYoWGI+VZeEQvkHAN0/
         U972TPTkxqN5cLkfO5NHLCNas8ygOOH9C3zTTfKVFKnLJgiZl8ZzCNa7J+PHozGdYqbR
         12RtpskvzLDcUc4p4QLyVfxCrTzV1Wna4co6OnA/WwUSW34zOOBaelokUIDzOYwWI1Es
         V26g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        fh=03dlPCZj5ht5CPQ36R73i/qxj8b2rlD4vj36LN1yRCg=;
        b=siuIf8KCt64uhx965nN+W1B1yntNgTqZdNlsuyEjUHWbuDLvDU5nnOjBu2v0kqumV/
         5gYJe3jPw2F4sBvTcKM1ikdhGkd9A9zaAVngqdvGylRjABFWWS8TGdRtHy8v4xOz8MOB
         yImQWnsAAbVXIsYf8Ek4SJiwsyfxrumK/2JiiWnOGrUDC0CLVl4/aylUMggESwh3CYLD
         fS64t1ESbEn/7IqHADtUW3t2dRVR+Bz/akWwBFrnUY3n0VwHLsb2uvkI806jYcFNLfYW
         KWXT40jyjPvAyigpg8mjeDKnAjRbcXG4LT8c1hpu2UUsNeMWO+TgYYex1r6n9B96zjBZ
         lvIg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545634; x=1798150434; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        b=Qqke8ch5cf2i/4ilTYTpD2BhyFNP2X+M4FpQGSeYmAREKl7aJ0/zvgfrgvNmCHIhXH
         T+PwFmzBXXJYod+cHVMM5AFb6gGFmDeW8P47R6Nuxea/6Erd4xbtX9NC7uUocKyi3geQ
         BC+TzS8XK8rIU0vvqm0DwRaMe5VNb8YzzpyDfRS6frqzliEbh50R4SfQpjwuQ5RL7LYK
         F2STw3AYTOneEoQcmNzziZ6e227ewe831tHwL1T6XWcEYsrNmaEhYn8yKJPxe7lvEfOp
         ll1eo2JkW7SJWRJLPfwlWeNlhB9sw6ssr0PNfsdqCCQSoNR0812Emsy9eSraGuh4R1VZ
         Sraw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545634; x=1798150434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgR+3vJohnzrG0Ndc8v0h3Wku8AwG4iZQvveHvHLLUk=;
        b=hRhzOyijj7Ddt1VQCopH6Gu6dGjgefWjF40saqufFNAmB12povdm6RfrmBhgsOna5C
         SGGD/ne0GMAO30TAZDsOf4XUGYxKFcDOUfvmsyp/zbOYDFAC1QeRnJU3B7Ns/To7+F6W
         8lyviBgxkXlL3JjuiIJuM7byB2SmeEvNYKEhIv2rIKF//9fuREQICoZhYW4ZsmEHxTsF
         aB0btipzlNsmgMN9yE4C69eJektANlmaog+QJW6PTuMpWcf31rMOv4QHcwERBkollGxp
         QGTwz6waBNgrFuK/Eds2W7f3nTsw34p9KyLvJXJJ/B29RAOlNgJe6QMQBT0CMkjAq5Mj
         o/fA==
X-Gm-Message-State: AB4q+uEkpBYpkmcXZNLbieuSXzz4MfuF9h656ouVNu4HjoV1wuswqhVz
	H+b8mjlQPIF8i1Ngm9tDCLMQj72ZuEZZ3aSFIvkGOhWKNR6skqxVu8sfmkcFr1ISujaRdxEZNsd
	PefCahNXNTpsnZOQA+Wd9e75Nhr/3Ioum3pgoc5Am
X-Gm-Gg: AZFdTZdwTOO623kmCzD8IlIDEeLUTHpT7qJBIMW/WB801Sy4OAZ7x/8DQTEj2gRIQxX
	FlGb2vESADjsLo8YUMI/48cNBU+W0XWhOEx8Sw/Jp+rJP9Q58hd1fzJi3kzaGA9JD833b91hSgC
	sx1QFL+JY0dbNQLLFDeTHCAUqJcK1TNCBemSb0HMKhM2OsjRRV5nMNHFmODGnv4EhaVzgl5w+i+
	Lt23NDnzMlwiQHiB6Yq/Pz56WlllDIiW21uzyIdSaGnhg/ozqb0LJN5rXYEV08i4RpSzW9yzm1e
	uylK7kJeQDg3k7ZGMIBQa0meojzgIXr/NRsgjcisOUIKtUsD/D/jEWObMEtobl7nlN3OwkgGVM/
	X5hc16cEKy9IR3z1HeV7Pu1QWcWORcTYY+CD654WNKJF7C/In2noxi3wd67/DZR08ZsrJWqT6kq
	iwSZ2ubGi6SAYCnQjPgviIZaoW+U9p2L8/lmsc1dzy4/4rTpYU
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bda5f3fea7mr414405e9.9.1797545633591; Thu, 17 Dec 2026
 14:13:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209223459.3959288-1-weihsu@google.com>
In-Reply-To: <20261209223459.3959288-1-weihsu@google.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Thu, 17 Dec 2026 14:13:41 -0800
X-Gm-Features: Aa3M54rLQcV5jtj-s55sMsSKbfD3b9lbedqJPWfobQo42bbjAXiPyzXSx4JQRgs
Message-ID: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
To: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	kees@kernel.org, arnd@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_141357_538171_FAD5AF8C 
X-CRM114-Status: GOOD (  22.64  )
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Wei-chung Hsu <weihsu@google.com> wr=
ote:
>
> In arch/arm/kernel/entry-common.S, __sys_trace treats scno =3D=3D -1 as a
> sentinel indicating that ptrace or seccomp skipped the syscall and jumps
> directly to __sys_trace_return_nosave with regs->ARM_r0 preserved.
>
> When syscall tracing work is active (for example, CONFIG_AUDITSYSCALL=3Dy
> or seccomp) and userspace itself invokes syscall(-1), syscall_trace_enter=
()
> returns -1 without updating regs->ARM_r0. As a result, __sys_trace return=
s
> the untouched first argument register to userspace instead of -ENOSYS,
> causing LTP's syscall02 test to report that syscall(-1) succeeded.
>
> Pre-seed regs->ARM_r0 with -ENOSYS at entry to syscall_trace_enter() when
> syscall_get_nr(current, regs) =3D=3D -1, matching arm64's el0_svc_common(=
) and
> ARM's own syscall_set_nr() convention. Tracers and seccomp filters runnin=
g
> afterwards can still override ARM_r0 if they choose to skip or emulate th=
e
> syscall.
>
> Note: without _TIF_SYSCALL_WORK set, ARM's fast path routes 0xffffffff
> (>=3D __ARM_NR_BASE) to arm_syscall()/bad_syscall(), which raises SIGILL;
> this patch specifically fixes the traced path where syscall(-1) silently
> returned success.
>
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/kernel/ptrace.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/arch/arm/kernel/ptrace.c b/arch/arm/kernel/ptrace.c
> index ed7a2a87a..1164394c9 100644
> --- a/arch/arm/kernel/ptrace.c
> +++ b/arch/arm/kernel/ptrace.c
> @@ -850,6 +850,16 @@ asmlinkage int syscall_trace_enter(struct pt_regs *r=
egs)
>  {
>         int scno;
>
> +       /*
> +        * __sys_trace treats scno =3D=3D -1 as a request to skip the sys=
call
> +        * and return regs->ARM_r0 directly. If userspace itself issued
> +        * syscall(-1), pre-seed ARM_r0 with -ENOSYS (matching arm64 and
> +        * syscall_set_nr()) so we do not return an untouched argument
> +        * register as success when tracing does not override the return =
value.
> +        */
> +       if (syscall_get_nr(current, regs) =3D=3D -1)
> +               syscall_set_return_value(current, regs, -ENOSYS, 0);
> +
>         if (test_thread_flag(TIF_SYSCALL_TRACE))
>                 report_syscall(regs, PTRACE_SYSCALL_ENTER);
>
> --
> 2.47.0

Hi Russell, Oleg, Kees, Arnd,

Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
the original send):

https://lore.kernel.org/all/20261209223459.3959288-1-weihsu@google.com/

It has been a week with no objections on linux-arm-kernel. Please let
me know if there are any concerns (or if you'd prefer it resubmitted
with the full patch body/Cc: stable@); otherwise I will submit it to
the ARM patch tracker after the holidays.

Thanks,
Wei-chung

