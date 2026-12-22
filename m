Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50466606E173
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bj7yAz8G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW3tfRpl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:References:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=; b=Bj7yAz8G4SlbeEy4LKgDes1oZJ
	+yudiRkc9EibiL3HcDful3tqHWhvddK0ByGTmK4WielLra/E6PPt4W8KMEYLwtNrli0Mr7TTfmw6F
	lpm3kAfe2Bs+1crO8miLi14wbNMfCTrDNu+H3K6NIFgiM8eu2iEtL3dnDvJxAc9y3onu9kaBOoFZr
	PgqNkXp2h4I+xzRh6Zhyq01pKUWjBDP7basyPam3CJBKVviZbs95Vwqyv1XtVxdSnNOuzKg7JFG48
	otArq38fuXNhpOoWT69yQgwSu8EoYJqWinlojF3xH9zgOABCRtPUcMlkufZRD/fvHyIMoK1osH6lt
	uNUqE8uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2R7-0000000B0LI-1TQy;
	Tue, 22 Dec 2026 16:10:02 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2R4-0000000B0KO-0TgK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:09:59 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so326504eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955797; cv=none;
        d=google.com; s=arc-20260327;
        b=il5Kf/hnnokjm+KJwqW6uLd8T1dVjPfQ+d7YGVfCm7zX0S7Py9vKpKLKpYbs3+cNti
         tQtC9hXi/aoMSxFPa3yhMqKHolGjUCckWZLP+2Hn74Qa2TLnU/w0JqONVJZo1dOOYyIy
         8amkWKoXdMjLhkis6xPGadb2ZeKvCz0M96TM3OBdn5/y0Nk+YV2R6eKUFJwa9+/7h/7S
         wqWKBGcMDju9Q1GWWsk2bx1NRFVaFtwA1xWQ6bOTfyPV9ZI8yo5c7op0l8OaMcI7nHC+
         ew/0+KSwYJM5SJcwA2bPXc0lCIhp7lWtrwLTsvhFsm/1DEnNXJ4Rnt9P2KLkBQ73TgBl
         oaHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        fh=AP1zNvhwu3haNsfp0NQmzCSgS4hAvG2i2VKwxTLhEE0=;
        b=abOXtDGASBrWmEtBkxNVg5TNKrvmXDkW0OU6q/bzJ8okJpw7B4YUJh5zTTl658z4n2
         P6XKB1smmoIEDzlk4YS7e6rD2Ep482FYu8OAoIhu2BTmUdl8xjt625+PFU2rzeHEhJ4j
         2oO3N7EY+1bEy4JKOMFKTj0pHWNP1hbTRAevibtMlgldSTDfNX9DJqJ9kJjJKRWyEmvI
         V7L0IFAdlVDPzbBiZ6KfpEK4N0whXW7CWL8jCTbhKlhtTwOP+Qgy1lRy861NZ5uVsg8o
         XmHFxqUHrSRgAwHBBshIgF8+SnuTQURM/giQYwTKt+rquNZkbt4SsOaihSplNUfKV0NT
         4POQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955797; x=1798560597; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=PW3tfRplCEwYFCQDHuNEtqKdaRZGXHjyabXH/kBdiKq2HJ3uWXSCnyqBhfqc92eiZB
         DOOt+vwJSf2lzL0DEgFXyMjdlqtV2yp63pt/G2CS3LovfqiXbq48tmAcDHKJmf8Tl0sl
         8nz1QuwRMudpjQQGrrOadH6wu6tRgTpMzN3LE1MPwR6OK55HPuZ2v+84s6E+2K+gwUiC
         wOp27SccWrDPB3Erl+Wk5XTkhmwkodh2faMa0P8RkUr092zfnTtQ1zCjKQoNto51GYkf
         vgTgWNtYvZ+eQ8CM3oX3RhCh044t8Vxed4lGqKh5Xvjm9E/SsrLjh/Dr8hgBLd2Ksmr7
         1Q5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955797; x=1798560597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkQIV8LsGy6K2hKsEo/Li2M51L9WomPm9fSrKZDuXFI=;
        b=ZUct7xCLT/oklzbM1i4mWU0o23S7jeVfhCiebVTXTqE/TcXWET2lyXINT6wF0H21Xh
         k+CdGao9TMLUHOnnaBVud8ZcrjhZIVDGh7fVl6Ko13BflSvcOaWzKB+B/801d7WzxNQj
         i5eFkeDZfM+LWvE+GCjNBT187YKJAWndtkwFEUDLRyu84E4mGssjFHyvNOvyJ9YjdK7E
         fMYbja28zjTN1CLMgY2y2XrIBsT+QhhwBp6J9YLrhnl9UjN40JI92GXjja3lKxPgb3LA
         9vCgZ2zpWqICtDDRj1ryyMQn85QZey+J7XUOgctksyXbt5SvzzETHYdwY1q6i8xDp0pt
         vSAw==
X-Forwarded-Encrypted: i=1; AL+hErEyUDzGPzX8rNiwccfliH9CMbzRdPWDspTimUokgyblTEbowbyi6q209SJB5EPsqlWo91L8MipD69cZJSJ+Nb8D@lists.infradead.org
X-Gm-Message-State: AB4q+uH3THWup1VYmfuT4cFPmC2INwmwWQTAyeXlwQms3tYFhr2zb4CX
	xDCnmc5n8FxLMNSKVZRy9IoU+iveN55YXfNl+TwCBwR+wC1ys5tKQ5ZhzMSl73uqjd8FAhkVSCL
	+ejUXYuNrHVvE1Bw6fdecbaI8J0HS+Xk=
X-Gm-Gg: AZFdTZezt/JWCsfYfV75hLBAZOHL7dR4dZ6cqs9PbJkO3iAVn/VJk4EGe+QBT6kuesQ
	ygvg1360g3FgKP3FQSO2RrB0xUFcIDj/U91/sU+S1SYC5wUmLGVh3l/nmAKZN9gM+yIGZy4BjaM
	iWVJ8bPaObmw65T0cTnKgB/pWnFOC+UuUo94Mvp6b5EvMRhMaV7HCaLXV6gLgaMxgK/AAzWHn6k
	2t5yuVLjlomSoXKZEKKrQeQkLmluP0rX6CGRnCg7GgsSsxXebTj13A4fIJ5hj5+JU7NtmnGpAU5
	Sz+1X2kLV7GyMtjz/p+8Dx+dUmpKbgRMsmiA1hVTFD4BG68HMoAjdu+Vrw2ZO3kOMB4pEsILNG5
	pOMqik0/GaYcjUiaNk702FI4NMGdjzlsIJmK4IUY+FYGGN8Sm5RAWl9mR
X-Received: by 2002:a05:6820:c746:b0:71e:17e:50cc with SMTP id
 006d021491bc7-73ac6d3581amr1677164eaf.67.1797955796674; Tue, 22 Dec 2026
 08:09:56 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:56 -0800
In-Reply-To: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com> <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:56 -0800
X-Gm-Features: Aa3M54rxedAhtwNLBty6ItTza955OMhH8VezGc03ft6r4GZ78sEsbbUOOVpENgU
Message-ID: <CANiBRxePiDPhM73EN3XRJhQcDhQO-gEe63y5mrcnWqSKTpZrNA@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
To: krzk@kernel.org
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
	cw00.choi@samsung.com, conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_080958_157644_F3D69944 
X-CRM114-Status: UNSURE (   8.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Hi Krzysztof,

> I do not understand last sentence. How could you even change any IDs?
> What is it about?

I was referring to appending IDs after the existing ones. That is
already required by the DT ABI. The sentence suggested a change to
existing IDs and I removed it. No existing ID is renumbered.

> Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I applied the four patches from that series, in order, on top of
v7.4-rc7 and based v4 on the result. The header only adds the new
IDs. The counts use CLKS_NR_PERIS and CLKS_NR_AUD in the driver.
I should have replied here before posting v4. Conor has since Acked
v4 3/4, and I'm holding a local v5 draft (which also completes the
CMU_TOPC suspend save list and fixes the CLK_OF_DECLARE comment)
until review settles.

Best regards,
Jiang Tianyou

