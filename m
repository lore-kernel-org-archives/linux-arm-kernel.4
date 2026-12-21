Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BB2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T45JFKfQ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQFjZ6Jb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=; b=T45JFKfQTJ8XJS
	7XFyGPvS5g1iEeknD8Jikpu0dGzIOCXBsNf8h6+QXBdUlZweh6V3OJpJGeONhxEV/2N+0h/Bg02/7
	g8UkVPqdhRm1EmhJGg58lxJasNoCHbjJ1TbP62pN0ylCBWzBbhA6Rn/i27Kasp6IzMt+v7j2fEow+
	OfHXBgqWaVJWmAcUuzx/pUtVkxR0HU2U1VqhcwojjqLUxMWy3gFPWLuoqOnbk6/AJc88mFt015YOu
	Cfi/Wrhi5raXOpS3oVplqgJU02thmNrdmXC7gOCpw4NJz88h1ZCu12lcxn9KZEknWO3pP44OMBWDc
	OeQEP0KQMORFTdxIrt+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflxS-00000009JJv-1ALj;
	Mon, 21 Dec 2026 22:34:18 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflxO-00000009JJQ-3VlV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:34:16 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1889225e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 14:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797892452; cv=none;
        d=google.com; s=arc-20260327;
        b=Uw4B/+NYWJGOZPg3nN7BPEZWFF7uPfoLWS03kZk5AG3FW7CLjq0T/pkFCsSYjCQShV
         7LuyEZA7YhkHZdaMJCfD1ELE7spXQkskWk86jh0U4xoTnTpsVkgawIU9Z3zgDZ4aSQjm
         V3rB+iPyqdJcY101lhmSX5QFTbWkwu5u9cEIi1RjZEZVvSco/b3gGlKOCQDWmnEeYCcK
         ZDDyaAtopulnBv9q2eRr+stD3z8oSnt5XVJhtLQhGgF9zGR/msbISejmP4pCZQ/z8quL
         aU2pzm2je6E1zWyA1P3cj+eQs5PjLdmmxllARyWVIKQ/nOAUZXvnPg8nyeD6K6lZ4Iz9
         v0GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        fh=/M3PkzzSLWnJOvVCe3ld6iICyrV2TJxYNiIGM+Dtq+I=;
        b=aSeVnfxni8dBBTvaPAenEkg0fjd7RUvzvW4BHXBboKBt5Ve4WMvnggLCmkX2S+2w6r
         Cl58Gt1PUgw9za4DKOt09iyBPA/weao+zB8qkWCWGoAuOrESVSsTdVlM+sUMSKyhYYrv
         ObeiRlQmXi/yQIhXOyg/Htnq7lHzaAYZ2oBn8dEQcnhR+guJuj+WzX1VT/uDE0JHsAP7
         38e9h1idhUPjpkh2oHhy0DpCbNF3jPg/0aqRbLJvqCDj4eD6/e+LmxhXJxUiCZBUospa
         I1MBDFK7elk3LqLkmyLcmbPM0Gzen2vbT7rb2NcPdsh1zryRc7WEThzTkkNwfn3nZ1EH
         1iqw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797892452; x=1798497252; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        b=WQFjZ6Jburx2CEs3ZYo3+eNaSSvs216l0k/nLHDWsVyVmO+9D3qGXGx7Imz8KkRie4
         F2hMVVGhOQnqD5x49AVDUPQoqtxKaRCbuQBISGrNA7goVbEmr42St0XtwoyqQauNjJ13
         OQsWmV8wIQSQ7QV8vBhfWKq6HJzgu1bLBJA67P00xCPMCkNIh+aOlAYwF8SQPh9CoDdJ
         1il/v3eNuyY76F+k5eL4DuCiiD+Kuz21ryieX+b0dzXIDBcKlqVPecFwIYZ0fi/diu7D
         PV52uVpZz429/unNTsKomi2L/PY3nnO+UYEh3N8lr5+gZqzle+yDop1Tcuf834J+oEvO
         3y8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892452; x=1798497252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3/eud6y/Vf8yN4AzT7eynHDZQA44xOb5ohpM4EKjHM=;
        b=pmCVuCJMkqHDTG7ed3zW3wwHmi4SAFSyjt7BnENz8Wejfz1IF/CfNWHP4CuW4+V42g
         VHtiS6wKsljPO694f41LL1xYaY38qH0ioMQJiiP7nICYDfVmQSo1wMGFsqHs4z9ZUPg8
         Rk37epbRbODQNrU1GA5eTHKq1sabbTx2z7jaY5iOhH0DeRaYKCln2FecZhGtqGWOLGLq
         n+kkw4nYnhfJ81cUgwslUACjyp1GKlqobIMHfTGWCa96lMJMzrqZmGf1n59WGzREJOtt
         Er5VyyGONqrsGZu+cyV4QSRvYpx/vQsye3ETDM4s2VA0i1s64Dnm5ks2g0qnUT0vrWwz
         J9zw==
X-Forwarded-Encrypted: i=1; AL+hErHh1vyyRejGoGyBHG/LUOS3O87oS4GGh0YM89xw6AmrX8xUKXaHDijEk7+8RgfLu4RROczYp2fmFI4HJS6zsNog@lists.infradead.org
X-Gm-Message-State: AB4q+uH2QxC8L0R2Px0j7YS+nfz2a+iG1rmvjJlqDPMguJbFYPrYrwU8
	q9NHWDEaqiyBquqoGYwB4KV1/OXJgisz7hEhmt3NTIgZx2ewtNk6UU64oGcdxkW33w/MfI4GUaN
	b+Y5T0TIHy3TKkOU74GiQXzfrgbLZsGXbr2TmI0QU
X-Gm-Gg: AZFdTZeKlGL8P++aJC8DyyoaHsy2Bp0/9pEAfwEuVF2CGWtlNxuoBJeLl1WPmIhaat2
	7HRAyvHuwVGDbH0qz9lHVQiK3GyQAMKUfGwPh7nYLLVMewyIXrZrcKpQ4qjZH/7Qtm71qX7eUw0
	+bAcj42KBJ2EREmomYi/43rU9xyosTDZSJUC30wReeU4akRoosTlUKSg1S7RRbgXE2reMMjin0e
	sgDcshKOamVKRa8CbCOqtESjLgVmiy8OluUjDcDWbghwHkRjkCbleFZHjZIAYHQL3061ByYkpK7
	ohI42kBJxFLpBxFZE80QknBFZzTDdXyPMWd/uvMaK4ehNY7xl+pRigOhISeoMU7SDoWyf29RPQP
	mscxqYejPZ9oxVvv0shgoapk/pPGIidGd53VJZ4ZzGKOWUsjeP3c3d4VbW65F6O+1aFhp0CXr57
	TQbrvkp/mLx1RPSHrUgmR9YLafkTvJNEsh/0+MjHIYDGm6o3lQ
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdcf8b1971mr3710455e9.22.1797892451533; Mon, 21 Dec 2026
 14:34:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209223459.3959288-1-weihsu@google.com> <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
 <1797546499.250ce2131ecbbea3@kernel.org>
In-Reply-To: <1797546499.250ce2131ecbbea3@kernel.org>
From: Wei-chung Hsu <weihsu@google.com>
Date: Mon, 21 Dec 2026 14:33:59 -0800
X-Gm-Features: Aa3M54ot49eKJYazMDnvF8pKuEtNFOpBySI5kUj5oWkHca-52woPyVpDvayRbeA
Message-ID: <CAAaw+0U6ZYn-nNKs7juOE71UMzq16rQ6BnUtzs1TN7BMUnj+tw@mail.gmail.com>
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
To: Kees Cook <kees@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	arnd@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_143414_891496_B5BFABA3 
X-CRM114-Status: GOOD (  19.92  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 9:37=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Thu, Dec 17, 2026 at 02:13:41PM -0800, Wei-chung Hsu wrote:
> > Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> > the original send):
>
> Thanks for the Cc! This looks right to me, it's what arm64 does in
> el0_svc_common(). And I think it was me who broke this:
>
> Fixes: ad75b51459ae ("ARM: 7579/1: arch/allow a scno of -1 to not cause a=
 SIGILL")
>
> I had an LLM try it on mainline, with an emulated i.MX6 board. Without th=
e
> patch, syscall(-1, 42) returns 42, both with a seccomp filter that allows
> it and under a tracer that only looks. With the patch, it's -ENOSYS.
> Filters that return an errno or kill, and tracers that skip an ordinary
> syscall, work as before.
>
> One more change that's maybe worth a line in the commit log: a tracer tha=
t
> turns a syscall(-1) into a real syscall now has to set r0 itself, since
> the first argument is gone. arm64 is like that too, so that's fine with m=
e.
>
> No need to resend for me. You can add the Fixes tag and a Cc: stable when
> you put it into the patch tracker.
>
> -Kees
>
> --
> Kees Cook

Hi Kees, Oleg,

Thanks for checking and testing this!

I've added the Fixes tag, Cc: stable@vger.kernel.org, and the note about
tracers turning syscall(-1) into a real syscall needing to set r0, and
submitted it to Russell's ARM patch tracker as patch 9537/1:
https://www.armlinux.org.uk/developer/patches/viewpatch.php?id=3D9537/1

Thanks,
Wei-chung

