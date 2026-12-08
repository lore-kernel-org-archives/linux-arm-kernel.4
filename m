Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C85606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXwOuIQD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ziiv82GI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=; b=WXwOuIQDwjYlwJ
	dFU0c21Wq67pGycn/ZS8fZc8JSHfuGnIBw1g6ke1p5TQVLneHLM9AUYMKJF2K2ROmTl5zF8gBDTr6
	z9fzn+t84NHKteHJW6tUl8M5+MsUQDqKJ3zmGS/xNxl0m/3eMT3bV8TMmsUoKvkFVqkXBq5DjaXEg
	x/yh4BZRJ/sNwf++vOh66BxGLEB9PyfKfDA1/wH1QaioHKgGS7NLFVZiOikIkrPClK/kbGyTcWMPE
	d23Il3Fp/5DvlRY5ZZWObWdVZNiYEvUVLL/08EpEqCSPQqtCRGxzrGsvyZgLW0A4tWtFF5E9MY9eY
	6hVMnxHS/qqUoRPGIiVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1kj-0000000AFwc-3TFh;
	Tue, 08 Dec 2026 20:25:33 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1kf-0000000AFv6-2jvV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:25:32 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4d26094beso2716187b3.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 12:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761528; cv=none;
        d=google.com; s=arc-20260327;
        b=m58T8EZpv51m9WDdf9WU7F9Rzxkq/VJ20U28GLLp2Wxv6Nd/MlsctMHgcmhUhUrKGP
         lmnVQZKcjRujxCY0wHBa9oOfssp+2cGUxRihvEOBA6QUnMmwRdQrb0YKhAUl3LpXwsDR
         4XfePpC/Z29B+UZE9VAYFMdZGLN9VYCapAq53qMkN3EqK/ei08RO4NrPVzctf7X63GO2
         cai/qkU344YQsptxKi15wSUSmGDt48X2bEPl8KqNhCYH8mVZGz8RCaBRIolRe2XFEmHE
         YTBr8hlX6rnMDWrf/XH7QmI7y6b0ygjssOmo7tY9YmH6BGxiPoQQSro3wNYvsX/ouuN7
         PTdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        fh=GLOuGYxdvhRQwOEfhXMYL/ng0y5XYGEaMe9bpcETvy8=;
        b=k0b0zOjhBERh5HChbhph04EdjiT/DD9XHMBt3/tJPPuvqRnBY/2EBEolT4N8fXl4Tv
         L6XxnMAIEXLNZEywldwjRH4tjmRTn/HqxzNGsYWnzH7DDPtKBhrYa1XTDesaw/3dKdtA
         EPPmQMvAnFmjolN8OrJ83TkHUJP+gDwD/a+TI+L9zdoii5qCdDRl8ROGB7Ufq0dVsXqf
         2ljeHq3pzwHsoxIqMIbIuRMKu83nUIk+e0ZNM+JzhIO6hYzeIg9FoUHe6vxylT9fOqL/
         OEGmtp1PEW2XTGdOMzpCtxA7Y4nluzmU7Ub4pIIDyabn2MXLWpjPQPv0iyYFnmGBbSAJ
         yEqg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796761528; x=1797366328; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=Ziiv82GIdKRANOrLW/5ZNVj7csgxnoOMSJC2TJ8ng2q4ZpE7TkDE2i2gkLz/gHW9wa
         0XvgFBAq37caOvbw84mTkP4zqWrHd6aTw5Pf3ZQwVW1YZlSaDRk0c/lTQda5u2g1uoRy
         kkVw64JZPIrCZC+aLh+VUC19TJugGSPSpp4q6cypdqg8RsVjoLqlPunpVpucEvkFYRjg
         QSwQgHeNb/L72y991UAfB1ukQJOvArp24sl0ITS/j5lmWtaEG96oCWf2MN5fqzo7qshO
         C+NYo7i76rd2eGczQyJFlh7EcRZ4qaoitYBEyKlfoil69b9FNprxwYsj8jiwq0AMSDz7
         nUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761528; x=1797366328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58nNd21tudChxwn2VU1oVdMjKIwhNg+1rSk8d9w6QrE=;
        b=RQIT5gYhq59fU9N6YSic/rUmy9bFTigW6SEIew35MRQ2i6TNVDp+CBF9rDJdDlDy0r
         +tuTUzeTCuixXHjmC+DJp1hds2qRL6C+n7NB1dLJsaXfDysWEbjaMrqbLDNoG/wCVurr
         BFIxm3tOLHcYPZZ9Viobutm2441Kq4cpDCczg3LJGC70ABWygjx+Glt7e3xg3U/tZvx4
         3Z52zn9wYszm1FTSK6Wxhvu1yUCvZZKzWP9A9zzPsIkdSN9l5aBjBBafXH2zdHbd3Mt1
         AuWnaH8uVmq1/HtSF2jqzLAiQhIOatiM+pUO55YrHYWKEi/u/wB/gBNqh6+Qo/TjiwvC
         7Ang==
X-Forwarded-Encrypted: i=1; AL+hErGx0oxdCuv6dmtHQliwUUpGoqqK9y+vWkqKop62CbAecjTNYNkb8+YmuZH96ysexDQeTydTb7F8skDHT9nHS48F@lists.infradead.org
X-Gm-Message-State: AB4q+uHhfAnfcRmop3qfIhAltQ5PjES8mW/5FmiKTYodvsgUCFKppvQ8
	8+LybYTb7lOUWbX8Mda89ronwkHC3ayTnlC+KclLwN0tQxCMfVzFu9m8tJN9dpiwz4+965XsGue
	MpxcG9ISil8IXCx7ZKa/IRO+WHX41FB1xfrJ3uoI=
X-Gm-Gg: AZFdTZfI2DrnkoQXppMnEwHahI6d8tdRwepnn8JPJVCsBpfuc7FlYm1ese4NqxxA4Hs
	Mt2k2r5tsTM50g290YPgGEofpn2w0yq9pGGH5acMKpOVWN5PS0Ew19Wvm70Ar6GtuV1kz0QRc03
	tzk43ys+hitkB/nVwLmf8c/fg7nAncoAkSsS8SdXFbYjPm0KTyZCe/0C7tbHewT2PODZnS6M87Y
	vKov1HPsg7R0Zwox+WGjuY9e0ulDfucEO+sZ1cyZPbcbHk7M9MjXzMFkomlMBZGIlxOJu/83X2K
	E1oAWvBJWaV5af4Bnlut4Vx/KueCEy0BnNFo8bL1mBQW9v3vDnlz/nbiKqjB3eHzB5qKR7hAONo
	ADY2lIhAhPbNRcOwZ1tN/FDYws8EhBPvBloKIESTf3PXy5LsRgQiZ8TtwNJWt1MiIiHETcKGoMA
	LOtudn3p3TgWWttJdwzjhR2tvNy4cjgvnmPaqOf43Y3QTS49J/bYQHRYfm
X-Received: by 2002:a05:690c:6e87:b0:8b4:cba5:fd6d with SMTP id
 00721157ae682-8b735b9f8efmr1735337b3.66.1796761528100; Tue, 08 Dec 2026
 12:25:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks> <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
 <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <20261208210552.5c93cb2e@kait2en-mbp15-1>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 15:25:15 -0500
X-Gm-Features: Aa3M54oq3ttWCWqQtLvyXpY2YMY-Sgx4SagtO2_vhUkYZExtuxAioRUZeD3FZIA
Message-ID: <CABBYNZLg0WUGeZ_XRqq5pMWRZ-JRQ10wx9+NY8J+VrN6yan=JQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_122529_697122_8715FD91 
X-CRM114-Status: GOOD (  17.93  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andr=C3=A9,

On Tue, Dec 8, 2026 at 3:05=E2=80=AFPM Andr=C3=A9 Eikmeyer <dev@deq.rocks> =
wrote:
>
> On Tue, 8 Dec 2026 11:39:34 -0500
> Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:
>
> > Also, typically I only agree
> > to ignore low-severity issues; you must try to clear everything else
> > with Sashiko.
>
> I understand and respect your opinion on this. But at this point I am
> out, because that would add around 200-250 lines of code and comments
> for actually rather simple fixes. V4 only exists because Raymond's
> clanker found something that doesnt happen on my 9,1 but on his 9,1 for
> reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
> in this possibly unneccessary fix and we are already at v4. I feel a bit
> like a ping-pong ball between AIs. What they say may all be correct,
> but it isn't the fun it should be. I mean Linus could be my younger
> brother.
> Oh well...I will leave this to others and touch grass instead.

Well if those 200-250 lines would prevent another vulnerability report
I would take it. And yes, I totally agree it is no longer 'fun' to
submit contributions and deal with a ton of corner cases that only
occur on a full moon of a Friday the 13th, but that is the world we
live in. Don't get me started on having rounds over rounds of review
to get through even simple fixes and I have to read all of them, but
in my experience 90+% is accurate so I can't let it pass as if it
never happened.

--=20
Luiz Augusto von Dentz

