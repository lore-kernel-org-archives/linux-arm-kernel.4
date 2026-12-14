Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D934606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xu2RQplH;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=N2ifUovn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=; b=Xu2RQplH3BFqvu
	/lxmpiQcjOZ0PRi5upHeKNrF6VWqmEOYbLhzlMpak+v7O0/Z7DcOJpHsSY7Ow9KHw1JBrZwx2Pi/I
	imZmeGq0tqx/GxsSrZJStrSLlA/A4RJ94z5/LkPjvGEE4XKaRiv5h5QUziXKEmH/j6T9rX6UjwpCr
	XXVdSXXM2prdJFNqRHWO4F+UGSndH9/I0Nkd39VA/Feypg4LkD8DgbAqXTMxzYlT2ZG4F/zRwHTyh
	7Wst8PHfAmjhyuYhRQARMOyUnuqnvkbZTL1mKs/3oJ45dVto/YmGGWOcZfCm+LiXiYBNdiM96f5K5
	JlOX5S9F9Q03y/6BFr9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Ac-00000007gVP-45KI;
	Mon, 14 Dec 2026 13:32:50 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Aa-00000007gUd-1rPg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:32:50 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-862aca1ed4dso1242324a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255165; cv=none;
        d=google.com; s=arc-20260327;
        b=JGwbNDevMY0x/PP1hb+0d8vrOzmmcjjk1NtsdAe6Nhgs8c+xllyUFsGKpJ5Lc6FJ1E
         Oqvx/5OYTXP2xu8ng/sSE1HovPBbIGv0whCz8abSS4Rpv1rdLz+6IXpca+hHigOPEANv
         7iUIlw3Pc/wCPYsztWUUeLnuHj3ssyUzmSree1ZwseBrIA1fPNATaOu7icy4AYPgg8EA
         TjoUVWXIMDiTsqSkrE7L47NPZim7PIIQcUn25RPsBqYCBM7AcXE6FoDfwR91IRbqfz00
         4i8LffUcMSFTwhY/xej+FZKmo4PXsaDMwwQ+etBppIhsLSnrcmGBcty9E9IRa3IcUMJG
         uuGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        fh=MeekCKxUxyZ9ee7SsWA1ZqSBPcbQySYMtY+V+qMzRBI=;
        b=PHstefMGfBIzHKDixNIHhj8XlGgbFvyD+LZkyQklB5vU7pW4p8D8LxrH7cpqtwU/JR
         2+ZW8CCPelJ8SnFBB7DrWJx6eOeEDeEUe0uz/EE3r7Shu6M67a5mo3oh8I+e2usC7TBk
         E+8pBPWYhlojLxS6eGXOYfwftzG7fMRN2dCKirEBmQJHK2Bhifi34nQ0dW3N917UzPx3
         60zFjFzCOmfdxow6nl1MLCk1Gk+6dPOh3Y+8uhbba/Fe5qgryIJefNpO1x4XBKS2BAzJ
         WEPwhsot6cgHHDr1Zh1PmweZG+nzU9FxR73jH00bw4GpDytvRlFcUU3cdf9LY4+4+19T
         BUTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797255165; x=1797859965; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=N2ifUovn6+3N8e8Q48v/QZFAdXt0JjTmG7eweMod/Ip99aFgRDq+N+V/ZYUpskpBo/
         b/Shd42UQGS60bw56JKF+156sUrKe6RmEzyt6WcmQNfFGwzv1U5O47FFun7zqgGwG2Dz
         +sX1tKFqRP6o1hF89IUKE4g6hKWrGMTmAtvulQ7aCYFhNH72OrYGIOHShHDDaj0WBTEt
         mAQ43hYiJ8uhEM7G/o2O8oujo9CyUsvvtY4GzyMZFqCmkzB7I4lorJws6aRbXlUUQjaR
         of7M8cDxBV7f88Co7Y+EkCdDiixsVmgSz3WzM1NdVlk18t+kdHwVpZB62Qf6O9cU9CS3
         8Hag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255165; x=1797859965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=Sd9Edf3UDJN30RgAJtv6k66qgR/clkM3wjaqwr8u00iM0EPzYmt2XAQsjuInOUyB5Y
         8JL2hdzus9MAeDXk/p7j6/R/6yXde4u11jmnUmeQNh4PaBIarL4fZy7HQBja2QZ5q7kS
         dv75Yu3OYOsasGBVgkaXq+6FGDRL2uWlaX7ka+LZALMtyDxEIc6Va1z3RKwixO7b3k8w
         CyXvotgwvG2OJVtCwEZXqn+6vekOaWpzT6wwUGNcdJHR7y9zY8Ne+BJiJ+epRPy0MD3s
         eWenWjonsM9c9CvrT13Dd4m7z66SwjQufv+WQ4QXd1vPsE4DcSZBAs1WwqlMzq00/fQL
         SLgQ==
X-Forwarded-Encrypted: i=1; AL+hErE//LO5HoDsC6TwxrSWMbRIOCwRs3BMD5hus8mhtMldco2cz3W9py83u/Y27E25FsN+MEzCPotZsM8Lw6nsCweW@lists.infradead.org
X-Gm-Message-State: APuU4Z9NFL7fEQc+KI3a2V+uRtEnc0tCSI8wMHKwQYuETsolQeD+vm1M
	jamCmt0RUsHhIjU0ErmOrSTgZ0VCGTfig1zT2DSjn75kvYvobODE0DpL7I26dMKGwUirCiZBpCb
	8XHKsol+jtWKOfgLX7iYxfu3PHYe61FVEJKiJrDehBA==
X-Gm-Gg: AZFdTZfhAL2jaapZY+V0jRBbioXAaAhRer1//4U2l5m1ONXbTsuKVdXaFUz1KjqiDwy
	EqCrs0SDOOXLfDKJHMhzrxkReYehhY5bhlM79mEK2bR5QZSzXYroh2Svj6Je4GahbMteuQQqbXH
	A5gNn9pgkaVqPiT5cgM2Diye5SDMKp0QANaQheHh2S1fW3kqH905UEE/Qr+GRcsOHfqn8KdtR+D
	v7Y5MLncJxLp+nj7GmzxXBuNpQYYarR+5IDHlGSURzyLddl1WDBzuaOUDiTuiCocA3rI/Rf+7TK
	KBFBI6Yz5bvw231KL0S1FMKPLfoWps3iU0eXckShrVySHfBRKrKj6WfnFEDR/dSbIIaT/ecNdEf
	wQhyfwpGTVGbqqTyXUsrxLtoShAVl36rC+ELwEbZh1hg7d0xgZyhWfJN+3fzP
X-Received: by 2002:a05:6830:4120:b0:864:49c0:eaab with SMTP id
 46e09a7af769-8646f5983c0mr7759950a34.4.1797255164578; Mon, 14 Dec 2026
 05:32:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev> <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
In-Reply-To: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 21:32:33 +0800
X-Gm-Features: Aa3M54qRtLYA--2w0y-EBC9oXKoU8tEGHCXNGTWCLI8krHQRPmmu6B_ZPdPFoA0
Message-ID: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: Atish Patra <atish.patra@linux.dev>
Cc: Paul Walmsley <pjw@kernel.org>, patchwork-bot+linux-riscv@kernel.org, 
	linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
	anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053248_517597_DE87500B 
X-CRM114-Status: GOOD (  22.37  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atish,

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/11/26 7:40 PM, Paul Walmsley wrote:
> > Hi Atish,
> >
> > On Fri, 11 Dec 2026, Atish Patra wrote:
> >
> >> Hi Paul,
> >> I have sent a v10 based on riscv/for-next that you can apply directly =
after
> >> dropping the existing patches.
> >> If it is too much hassle, please let me know. I can send the fix commi=
ts for
> >> appropriate original commits that
> >> you can squash as well. Please let me know whatever you prefer.
> >>
> >> Thanks for rebase and queuing the patches!
> > Thank you for updating the series so quickly.  I went ahead and replace=
d
> > the rebased v9 with your v10 in riscv/for-next.
> >
> Thanks. Sashiko found couple of minor regression against mainline this ti=
me
> due to previous rebase errors. I will send a separate fix for that. If
> you can squash
> it, that would be great.
>
> The other sashiko review comment/proposed fixes are new corner case bugs
> that I will
> send a separate series that can be merged later.
>

Thanks for the update and for working on the fixes.

Sashiko review:
https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83=
ab%40meta.com

Some of these are real functional issues, including:

- Patches 6/10 and 8/10: with perf_user_access=3D2, a cycles event can be
assigned to hpmcounter3 and advertised as readable from userspace,
but reading it causes SIGILL.

...

Personally, I'd suggest sending a v11 incorporating the functional
fixes along with the rebase corrections, so the complete series can
be reviewed and tested together before it is sent upstream.

Thanks,
Yunhui


>
> > - Paul
>

