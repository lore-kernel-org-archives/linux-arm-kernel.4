Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3687D606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdAMJFWM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fWz+e9ev;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTV0evZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=; b=fdAMJFWMXH0uNC
	1Yu2JR0tVyTyunOQCV9lpy3+d7HSP7IHn1gZH8pmKJTsGHXyFS9pTHKgETAdAMZZ9XF75BzqGAlc/
	lKJUq/ng5Xj+tzMZUUp7ezQ4rJD/x4ssSGUbF43E/5xGGRUgAF3+v60ZUORtb5E5FJ/Lco/vIXQk2
	x4eS8Rz6Z1oOq8LI8cAPO8NlWXqIs+ZSc+/Sl/Z8l63MHMVOPAvcMmCqJl7dmtWAOxT1W/UHLhMWB
	WMOyxO6TXiOxrkNLlqx86gFVEzYdxdbtFpEuu8yaEiTEm1IN9f1/z8X0k71/iB4EhXCqFJ60/h0i2
	eV2w7cHTleDuenRd0ckw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23Z-00000006qJf-3wAO;
	Mon, 14 Dec 2026 09:09:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23O-00000006pr0-42KI
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 14 Dec 2026 09:09:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=; b=fWz+e9evssLqnkjfDv6RM+TuTO
	fdFGpbZL2D5v+MbRW7Gb+m0+aywNSgZu+7aBfO+k7t10rnYA4y/n+X9xcOPErScKFbgJBNCkv8Kpw
	7nJue/HCwXTpcImE6ZNI+YmGO1iIhqHAYrFqewRZPFJUPOmehZ2TeDLfvQ6aSFVwrwZUgr5tVxcxe
	jsIGxmvy+jSFXtU9sNiZvPr+p4eZv+GSnBXNd+/qYf2bQam4uCqg03tir4LBOo0sqqQE1lBsgrliI
	dLPac1oE5hkrDXH49FqACEX0aWxNlOyeFn0H851G/VkYozHA+HK6w+hLHi5i3E0W1480Z1uayGreJ
	GQew9yUg==;
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23L-00000004SLW-35e5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:09:05 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-5364042eecfso42338921cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239340; cv=none;
        d=google.com; s=arc-20260327;
        b=faJfUDT1nDSjJuduavSCOSQDwtwUxEClBJyHdMQPpihHlTjxafXJa7zAuL/2359KCV
         8JC8imATlCug6OtOkKkhLKvnnm3v+oHZ+LiDsuoDTpRkjQAQqsK64E5PRXj/hSglWQG5
         58zmKgzHRwHFsoc2i7L7ncmXs9MIblUTwjKP3kwtHZEHvbdRxHOf6ZAH5FIzZ5l7Zq3E
         9UoJypQZGiR84QDRvsVMu3aHpzxu1HZUKAbhKLb2A1+aLNuLGRwRPInNT65FohGf8OmU
         E44TolKzdqsCWIaxiJc8c69+IjpNmYaxqPLJNRGIK03K5SH1EoJej/u33Jux2o68l/C/
         Yiig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        fh=/YOg/KOiga8pxyiGPVLoSbmsptzxE5A9z+HmSPeQhwM=;
        b=VgLrG0WrArF8Te92wzDYmslvcqpJp3AlS7IH3tbFV41fLdOc7EgS99nXjhJaV2sRZj
         4lpQwYgVKoPlpzZKrF6YeGQGlJJV82VjbuGgReazunwNX9u5ZQ1oLbKY0GSgdTSTw+KE
         6Gdd5a1tZRFf6Q3OvdmxyY/l+wh9Z0rTZC0num/NXXHITFL6w609hPYezO62CkeuvjKk
         5nkVpAfBWrvL2hI7nEX7ldBD2ep93qWCD5Y131bRMgvinmOZ12wKQ4i/XBFqPMRMGKX4
         1K7SUmtJMp3x6LzwvyjzP9U2Oyk2Zvsc//7FBC8LwZYaJmar4BXf+qsmqCFrLjAfDWIq
         E6LA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797239340; x=1797844140; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=PTV0evZMUXojPuDiqmJYM+vjTG5grkW9ebmrTi/qO1Eo6uzIsk3l3UFkjekwXTTyTb
         DREDM46q3gGsnj7kFPFoT5AUlkHYp6WZ6si1KjFlOyPsdOIYXi+1iuh7qCrZG9U/WuHo
         14a9kwdTlDHwmokpu8BCwT0giUhsmpDcQRtzbIGlP2Uib+KaKw63kgo1p/9p6rYwmdUs
         6O1A1/U8OUZMH/WN7trGoYvSq2CT4XCGTIyiVxLI2syvFQ1cdc/DUxAtlSnpfF2bGVBu
         +fg7rZh19crtrVkjfn1iN+iaNswu7QQlt0HRF0KgTWa+aLPACuw16Pq2cd52Oyv44uKz
         DYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239340; x=1797844140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
        b=Kb8csp02Fa2LVgmdt3XAOlX7UxyQJgEq0wo/NoJWlRKW+KMStCNSMMJ7MBavNdOql/
         yVYpyUmqUKvmmSV0GENxt5lpsMu+CUDJeVFYcUqjR1RhyYXYg4eua/8+MuXjIsZbdklH
         NnTG/SEvx8/3B/qMmdCCFfXp5/SCW3NDnHmU3AGzKY78Bh15oRPRCRjhSmfAx0DaVAog
         +HByaAU0eja1eRfKMNovUgeoDvPQwauMTiZsM/AXn+hfrFK3qGr3rPWxL4sZFkcGe4W5
         hXwCQVi298hT1rxLM/auZ5c5bAFFuXJFsu6zA9jgW+q2VbQcru1nLJGqwwx67BXn0PRA
         3ZHA==
X-Forwarded-Encrypted: i=1; AL+hErECZEy6SQ/mRe76utv8nGjvAxyg2lMz3ss4ygMVPhx2jcRGz7ZqVM0kKSARXhnvwQE/QhexnGnTxE9oiQnhyCEV@lists.infradead.org
X-Gm-Message-State: APuU4Z8KEng26vkskEJ2Qyl/VRv6PPitq/OdUu8RJD/8nOK0jo+SyNIu
	v5Chfxtnj1YDERfunV6fAzKgg2ZnXwc0Gt+zJE6fKVbn9lNVQg5HzJr1KbKApdnKHpsgi21jBR3
	5fsB/+OsKpsxZCz4K55+MqZ5NwZ64RsY=
X-Gm-Gg: AZFdTZcbZUq5h11rRBHBwysN96ZYo0QOGS6vm1aBrpZndO2UDYGTlEXWPqE47WmLa7g
	08h5juljJYUtCznpTGjcT1xspE312M3NGvLcrXHhHUAbkX9YZIf4zr3Wvt4lTLNAPKxEmT4BZkN
	kvfZkuUpby3r3CXbAL+C8QZ2SBztwZN09AWcyQtUuXdZc+iK7j50UEKfWtVGrBSMAU3UOEcpM97
	mIN0MfLnEk+olDYle61G1YPPs4zNxbt7ZP2cD8g8/UnkJehrLIBSE1y3tep5JQaaw1OBOojBrJK
	V7niO0/HXLkMJ+67HRqDFSlPQwsNiBBPlUpQORoTVryNSMqLAUZv+YcF5eah28VjE3OjYKxL3G7
	YsTiY4n7PtniR79/df44i7spf/PLDiFMj9Ka/vlcbTQh+ExJLgE5Eygr98qKbkqwOq5crL1UPaN
	pxNByLMQHoKSYy8lY=
X-Received: by 2002:ac8:5d09:0:b0:536:252a:dbf8 with SMTP id
 d75a77b69052e-55ea9d7232amr119410121cf.14.1797239340468; Mon, 14 Dec 2026
 01:09:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
From: Alexey Charkov <alchark@gmail.com>
Date: Mon, 14 Dec 2026 13:08:51 +0400
X-Gm-Features: Aa3M54p3bqtkp2wOmTSJ8ktTcpjOg_l2VN-CLE-ilt3ryQRlEE1VckqOGH5UYsY
Message-ID: <CABjd4Ywq7D3vNeEw1P6x1hpff7KLNaUmzEfWtEn9z3o4FA3tTg@mail.gmail.com>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Helge Deller <deller@gmx.de>, linux-fbdev@vger.kernel.org, 
	Thomas Fourier <fourier.thomas@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090903_715916_6DDFB69D 
X-CRM114-Status: GOOD (  24.71  )
X-Spam-Score: 0.8 (/)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.=
cn> wrote:
>
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next =3D=3D NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
>
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
>
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8=
500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=3D1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
>
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt85=
00lcdfb.c
> index 85c7a99a7d64..d83f85504ef8 100644
> --- a/drivers/video/fbdev/vt8500lcdfb.c
> +++ b/drivers/video/fbdev/vt8500lcdfb.c
> @@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> +       init_waitqueue_head(&fbi->wait);
> +
>         ret =3D request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
>         if (ret) {
>                 dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
> @@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> -       init_waitqueue_head(&fbi->wait);
> -
>         if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
>                 dev_err(&pdev->dev, "Failed to allocate color map\n");
>                 ret =3D -ENOMEM;

The fix looks correct to me, but it can't be triggered as described in
the commit message. At power-on reset only the bus error interrupt is
unmasked (because it always is), and the vendor's bootloader (which is
the only one this SoC ever had) never unmasks anything. So I'd rather
drop the Fixes: and Cc: stable here to reduce churn, and adjust the
commit message accordingly.

With that,

Reviewed-by: Alexey Charkov <alchark@gmail.com>

Best regards,
Alexey

