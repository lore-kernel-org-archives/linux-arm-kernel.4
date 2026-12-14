Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAA0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vlergD2H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8/EUcZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=; b=vlergD2H8qRobS
	ZHnCWiFEyvdDyzLd0xAjA7wrsGiMogKIh7JhyP2peq0uFIX/dtODl8/NP2NGVGALa3spjsH6t6Eqm
	GpeGqheCEs8HFbXMcHwGLsNtLF7QUHkQu+qgPsduG3tnLwOnc0u5FcH7B2WsHv+Lqy7QGtJGEIJ7d
	xRTGWynU7A3UcxZsNoft8E8X5PMrGe2rEnfHrHa2lK6jwsHib/D1ZjoDPnIyKVa9Etzin+vWkjEFn
	QOqQwUJbrpqzFdUsI2+eumkDQOn6ExTHp3zrCooB+I7WF/3FvRJkvoxQUpYs3UrZaDiBpsBbQV4LR
	pwbtFPakUrv0/FDzluXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6UZ-00000007ken-3wha;
	Mon, 14 Dec 2026 13:53:27 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6UX-00000007kdm-3wFm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:53:27 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c00c727a26so194632e87.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:53:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256404; cv=none;
        d=google.com; s=arc-20260327;
        b=LGiOcK/Es0gqd+qKmNC6V4ASMMwZqJXLjwz99kbCCUGUVyNGyn85NLcPUzWnSM2Mco
         y/9Mxdi+DhIl8Eb+UR3efeH2oS3ofwMKXxu12cBLp8KPN1Zh6Rq+eQElvcSdb0JbYYEQ
         VxUQI2iR5dj82Tzvm/wl3uyyJ3BNt3yfp+gNTADka7lV1YCkg7Xfc6Mc4klxpEH7ttwL
         uLoJWgi6j4vfgbfaO1M+NbIsHbF0o4kqBIEqwfgAUyWslGRQ4fUH6X46YSAYlMuXcbPn
         Ath8Tcmj1S6N0+nkLksXRb9WHtHRGdmWmNX+IIBEZyswffGN8QP1STmOp9F5UNpJj3uH
         d5qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        fh=JpVuFf9tLjYe67kTzYVrh4j2hcKGx2an2djsUrYISeo=;
        b=TMI06T5JPJJ6nXrqriiMKtVF+hapFMYJQgyiVscXbuOqVFPSTPaOZJdIeB6I0qlUQz
         omvr58WGN/IhTXNrYCQAy9lj61TxHb8nH1LJEbG+uufduEdhgHYclcPWlU0H/Cor4cIP
         YYWqBWo/8KqeDK6gUuY4bp7bJ79gjBgfEj4W0a98oQQAkSLdqhTkKXzLNTZMMC1F//sP
         jf58tdagrivDuIjs1DVfOSqauDJ9Ksvz5C7Zm8cXreO4mDSuT8SeSQV4O99PKP0kaYtt
         mOLpSv0YaNuxy72ThIZZ2zsR6t77USclu7V6k8vY2fkfhFRpEYpwSZ6lCY7VQqCqoxlA
         zn0A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256404; x=1797861204; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=I8/EUcZgB2jMumc4GoSiMh9j+DCPM5hCuyzSocf8XoBVfjqiWoHtoileuQXgNjzAMs
         Cy5lohjB3a3d8RauK+aRbHvxT/pwBrBWL14lxmkSTI/1ECl/M6oB8bh9a9yXEjRYv8Nj
         JjJqEBQi1uHU39AJgbXYhIVh8v4/cnARjgjeoy9Ob0O38Er2LM3/CYExyDjPNkHY1Bk2
         nP1x6eGaW58/ZBvEIbHyMZ7Uao8l2BYWXgrhWtn8ohWSj0a7GFiCNbY8y78+u6bhzJKW
         qnldCPNO0aTl8CCe5xjNIrsnXCYugk1dzDqy6DJe5CpTLhuRU9iil+b1fmIH3s9QNShu
         OoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256404; x=1797861204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=T43JMuQn58huTvbXQaBIMlBw1wi2oT2yRVGYJra/J0M0/AkwY8X9z4dPw6swIwgZ5f
         tyyg6NGmWxbRSqvzt2wLnSKpnFmo8+9P1TPGq1qDRIFY9ecciltHDQUequIewVjLPzgX
         dPWr43OVFLqTtsH6NMNViTILugH/LLzYNb6Xf98i/N8FspjBtBNk5ocZoKCOrUrm24yO
         wfY1Q6FyO2Pol7DswWQ4N6JyNLr+bRZPlmXwEBwPfAzNM355vSpJvPz/chTfzMgGNtLm
         sa9Wte9ScwpZyGOEolNg+SWG8C3/uxGgu2Silroj/Dan7+DonHG/DJlfiARPG+/Kmli7
         4rLw==
X-Forwarded-Encrypted: i=1; AL+hErEIVkVcwu9jVhkKXke0ArCoHUSpMmIpWfKk/DCkHelEsejMvaPCbJ/O/VSQyUgqtBbIzqLfcyIY3AM4zCTu17Ue@lists.infradead.org
X-Gm-Message-State: AB4q+uFLpa/OqAWeg5hUBacWYiJrfb6B8vj2ZTQTs94q8NoZMU6iC34W
	q3XdAlZb3RyGbsAP+aiwqY4U5NbkVVOJZOr4XkTWbBAVbAER464sdLbBncJhMFl+UlFrcInS0YQ
	PUN0DO+3jvjgAFLhmub+gdrngqqCuDqI=
X-Gm-Gg: AZFdTZcvYwZ78j+eqOBA/fur9T0UgEgG6X9NF3F+Y0Nwq9oIfQ1LyLROZtnfX5CkuvQ
	gGedU7Njsmt7AJfykWGS1FWfpTwNH+vblCMkRfwxORfrN/OVwkQ2jiBrMj8pzYgbTZCgpLg6n2s
	rQHElXNdFUIYLBB5f1MqTcux3qJvstzI4w6ZeqFRKjkcDVe8pggvObToS5ORUjSAqTThg2l1fSZ
	6Z/CVbr5+sC3HzCNPyoQ7TE3VVQjUk1aokp7NOum7bB6hWdyAwybLnA1fqVd9LxCoh9BgxSXRiV
	3uD6Jbg7lfuKyrIqgUBCjh8N5krQzCKkHbHLlUlMDUhmgKag9G7dPcaWxHRj06Yx+gKpu0GMl7F
	FK7oaCbtP+h/LHGZs/i9zMYtWtib4ppYjERhdKfuUzujXQFfhQFIzR8SkLpHCJpa8WNqKuQ4vkq
	PrjPhzUOQVGLV4Jjf4ox2HTA3cl94+W92M8eItqSX4TFevqj3/N0XXVmNFQMypGzyl+eFm/nJi+
	sEOz8WujVk5rXz+qBUhlovgjYE+z9GhJoOmoDRjGoa+O16RNW7hxekETqy9An7wZ+BcXCxS
X-Received: by 2002:a05:6512:61d1:10b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c51bdcec2emr1106648e87.2.1797256403621; Mon, 14 Dec 2026
 05:53:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org> <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
 <20261214.224608.1872085532016545707.tomo@flapping.org>
In-Reply-To: <20261214.224608.1872085532016545707.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:53:12 +0100
X-Gm-Features: Aa3M54qZvNlKwbn0wGFVwtBqCx2g4QAe7MWHV5DBcaP9-2x1vhMLYmm_GWz87C8
Message-ID: <CANiq72n_na7naaKEzyfLc_+hxMebD+oDtLCYneZ2_kyY5nJv6Q@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: linux@armlinux.org.uk, ardb@kernel.org, chrisi.schrefl@gmail.com, 
	ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_055325_995746_1E27D4CB 
X-CRM114-Status: UNSURE (   8.50  )
X-CRM114-Notice: Please train this message.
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

On Mon, Dec 14, 2026 at 2:46=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> Right. With recent Rust versions, core does not call
> __aeabi_uldivmod() to print an integer with `{}`. If you want a test
> with `{:.3e}`, I can send a patch.

No rush, of course, i.e. we get it covered at the moment one way or
another. If it was the other way around (old versions instead of new
ones) we wouldn't care, I guess.

Thanks!

Cheers,
Miguel

