Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D806606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/j6xW0U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvx2FXl0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=; b=X/j6xW0U9nG4i96GQGirhwGbQt
	+ScMbRIE5G4g79aiAgEJ++QdG0Bdsl6+YHVmkobm4BlZemA6bGZU2cGrM3rBlCxn5ONDFI12srNqi
	KcXmqkPs4o6C1o40cq2fCFYTYDozsS+Yb8f7dGy+ysTXXOcMDJObQbrKWhyIOkO5lCDdOt6LNlrVV
	dR2jrUTHxhARPoW9KVXZOswyo6Ggt1MgH3gJQv7pn6gCaRCCMyE40F3FzPPR9HO/ozxqghSJUuiVr
	gWyS0w3T1U+RNcEkfvO3rTizfKrXojQipQ0vgFXCZULhUIYIu9XLlFaPAnE7pP7JsGcjD0jVcZChJ
	csp977Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSin-00000003cWU-2Suq;
	Tue, 29 Dec 2026 08:38:17 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSil-00000003cW6-2KhI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:38:16 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c59f8a10782so651127266b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 00:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798533493; cv=none;
        d=google.com; s=arc-20260327;
        b=ndS4x1NfWT74GH/aZ53p0LRlTMCIqdPBsHD6Kh6db/ig+eEepU3GdFxQCclEFN1JKI
         htCsyfsZao85lsZtpjp61dXDdGvHZMSzWjFKwW4OlfwEuV6sFLgQFDEWK98os1aAj/ya
         D362xR5QcD6GRIllwUbcDWRPmzOk8fuqJOgxnvv0VWth01FQLVMQ/VZRKEU/QpB/ya23
         hXfYEJ3R2hf9T3dBkydW0F0rmvmxxTSCfuF4O57QWWBqsRw3ukPHPuG2v41aKH8p7eBM
         wTbJht5Xq4HLd5ybo2rOCAxpma/I3/C26QguIVPk2LUp06KR/YzkY4XnE6Qfxi6c+7T2
         JV6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        fh=jE9FNRNmFJQlR6hf4bNTvz9zRSVO7D7pCBP9EPEH0C8=;
        b=jO5SN4doCMLf42RgEDe99AI2rj0cSP+leysiVKADt0sxSq4+Vnaox4cXCZZ8lbJdVd
         O1NbHebPU5MSmnfQnF8wLQ4m/BAzpGaDaF8IrFfr6gHk5/XkbdPbeJti2108b1jPd0nA
         +2u/zojbLgdF9ZYpGKCNlBBu32f7QQJfb2olUoNwOkHy5IsEeLLMvrWILNDU7k6S/huh
         Uv6i5458z42wy4TJlYKtNhBHOYu6TLiZtzXn9qlbhyMfBdAMFLxCnx4EzjbOw+AYNabO
         NNvHUbmpaz8VPJ+NHgTYpTxMOO0KCJoysE/zsQ4f6ehIDckpCQlD+wuz7Hgn6gMly4/p
         Sr8w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533493; x=1799138293; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=yvx2FXl0rQ2YdBbc/Z2Vz6hTA/xRlmnXRQmvs2z015uHuJjeloKwcbX78gLpviobzP
         LMnSrL7cDp59lFfMtsiZFYo1FdPW5ShBekLS6o4Tu7iuq1BCCuubEUKxewsHT9mtcenV
         SS1UfQVBezUjHNZFvCxTt5EpdDbXb6OtKy2N+Hqckx/oo0qLsNWY/gELfd1NBFjZSLVw
         gOuGrsfgHLTbNNS9By3r1WwiaZ+jCCVgdP8bf5yCz/+JIKLisfhvIzvCq4drttv4UCk4
         QSpqgp4fQbwF0hiuBVwQDoXQofRVofCPlKrqD+9LzDqcCJ6sNFSweIfwFYOcg20QgAXT
         Ej9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533493; x=1799138293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=jOdK4WLkOTPbTQsho8bShw/NmSa/THcgf76Ypj5LbPExUvOOwlCPE4XDQE6ZImt/YG
         QQGxP6AkqTLO/QP0p7ZGBk+N89rae3ex/Z+DSx2hgiQ0RG6ba1OQVntiWJXXmtnL2WxN
         LaffVQZrfX+rXYT8IiRIhsQ/9GZzRAOKuWdrA7nfnx6tAfrYoczA2ZzP2CjeJhxAE1Lt
         Te5PedNquK44Tmoe4cn+eUnXuloc8JpPfl5kP2Ra7ug9XmQcXKrb4by0O9daKnSBx6w2
         lXcyqGjDQ8si/IypOqmxSFL+ky5am75UKo6CJt6+inCOsgsGeVTRRNRnXlxJokT+ja/O
         ObsQ==
X-Forwarded-Encrypted: i=1; AL+hErHqOU+d/TU1w/NPIACM0dZWYayw+SDPBLlKM/JHk/EQTbMkGL1/E7/B1ivQfiMym/s6sYxvfUk1LE5wi43JrFJ9@lists.infradead.org
X-Gm-Message-State: AB4q+uEr3DU8AZI3iplkXo4p6733HLJFgJ49TODHBTrbuBSnlTobP6mF
	YwL+ad/CRu6QfQGA8PtEoBy7Akk1tGn2JpL6s8EyxhFKIkOI6bmiNgtSlO5psI6SwZqLaUUAFVq
	diwwM0xTpQm6Y/CBBsAiA9d187c143mk=
X-Gm-Gg: AZFdTZeAnoEOzP6zChwTbH1BNILKCsU4qtmQx7NTiqo7PSXkSdQKV7ZVltkRgTgt4X3
	iLdokD0bqnO4vbvyJMbTqsYtkhfs3gpWbox4KH8i2YZZH8OO3BIz+GF59bA4yxWlh9joCdoEWJG
	o2AKRkiU7maJvPV3vWTYLoAMEm7KDEhjzAhiCgnP4ah6OO1G3MPuqFC4UiP2SwTlZkx3aW2u+ot
	kFukOOEutbS+K/rPPdwIne6onIOTcITMI2Nr9mif7RmU0NGSs3IPiVXT0HUEEECB2bIQrqw86kv
	NVnSBeB7LhqI/sTcu8hZnNzr3pYk/8uAADSvTSWpM9J4ElNs2XquOr7QG9ycBRbwY99RjAjtVr5
	oDkgZzJtMUM4zWbfXcnseGEByWVTZV0tRgvdonRstsVyv+oDtV5NfQg+3Fvo=
X-Received: by 2002:a17:907:d27:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c59ea82955bmr1336592466b.46.1798533492907; Tue, 29 Dec 2026
 00:38:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com>
 <20261113090229.32838-1-fyhsueh4linux@gmail.com> <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
In-Reply-To: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Feng Yi Hsueh <fyhsueh4linux@gmail.com>
Date: Tue, 29 Dec 2026 16:38:00 +0800
X-Gm-Features: Aa3M54r3ZUJXjId74PiqMcj93MuGlUjEInU7mBngS0ZDRGYxDy3oDs5GcE32ggQ
Message-ID: <CA++nQiJ4rbA=-rrVk1iXFsqb8zKWHE3rGdCN_Pf2QfjPF=V-5A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, ychuang3@nuvoton.com, 
	schung@nuvoton.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_003815_677166_32B84F10 
X-CRM114-Status: GOOD (  24.03  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmitry,

Thank you for the review, and sorry for the late reply.

On Tue, Dec 1, 2026 at 4:39 AM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> > +obj-$(CONFIG_KEYBOARD_MA35D1)                += ma35d1_keypad.o
>
> Stray space before the tabs.

Will fix.

> > +     bool running;   /* protected by input->mutex */
>
> Why do we need "running"? Input core pairs open() and close() under
> input->mutex on input_device_enabled() transitions, and suspend() and
> resume() both check input_device_enabled() while userspace is frozen.
> The only case where it makes a difference is if clk_prepare_enable()
> fails on resume and a later close() or suspend() calls
> ma35d1_keypad_disable() again. If that is what you are guarding against,
> please add a brief comment; otherwise please drop it.

The running flag is needed only if clk_prepare_enable() fails
during resume, as you described. Without it, a subsequent close()
or suspend() would access registers with the clock disabled and
call disable_irq() and clk_disable_unprepare() a second time.
The extra disable_irq() would also leave the IRQ disabled after
the next open().

I will keep the flag and add a comment explaining this case.
I will also remove the unnecessary running check from
ma35d1_keypad_enable().

> > +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
>
> Input core already releases pressed keys on suspend, freeze, inhibit,
> and disconnect. Only plain close() does not, and scanning keycodes[]
> against input->key here will emit a bogus MSC_SCAN if two matrix
> positions map to the same keycode (it also checks input->key and
> keycodes[] outside input->event_lock). If you want to release keys on
> close, dropping the synthetic MSC_SCAN would be cleaner, or you can
> just drop this helper and let input core handle it.

I will drop the helper and rely on the input core to handle key
releases.

> > +             while (events) {
> > +                     bit = __ffs(events);
> > +                     events &= ~BIT(bit);
>
> Making "events" an unsigned long and using
> for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
> __ffs() manually.

Will do.

> > +     keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);
>
> Please use devm_kzalloc_obj(dev, *keypad).

Will do.

> Patch 1/2 adds an optional "resets" property to the binding, but the
> driver does not handle it at all. Should probe acquire and deassert it
> with devm_reset_control_get_optional_exclusive_deasserted(), or is there
> a reason to leave reset handling out?

There is no reason to leave it out. I overlooked it.
I will add optional reset handling using
devm_reset_control_get_optional_exclusive_deasserted() in v3.

Thanks,
Feng-Yi

