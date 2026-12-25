Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6249E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oFEhUWWb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ou5lv1k2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=; b=oFEhUWWbmFN2WURlR5uPkIwclC
	EPxzT+jnq+dShHm2zXjDz9iNGBbTIpXro4y/A1mxTGZVSCvj4vr5gHiXSAtsRoYaN8790koEUX6sx
	cXFkjpNGB3rtbs+XzaR23K/Fnq7S4Vh+gNoa9hqUWIrI/EBfcmIfUNb3AWmJR6fDMAs6nrbar0Eqs
	uLcM0P3N6D4l29jinm/MCgkMpQ7m9DAy0Hbk+6ql4+KqSSeSRoT8er59A/nM+wYjxrPcOCnhNThJP
	H9IRevQFjju98HbUgktiqKLL5XIeueHJqPEUe2x7hTYhW9qQiJw3rEmdvztClqHS0nj9c9JnQK5E9
	qK1gMjmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3j3-0000000GJtX-0RLm;
	Fri, 25 Dec 2026 11:44:45 +0000
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3j0-0000000GJsf-1bri
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 11:44:43 +0000
Received: by mail-qk1-x736.google.com with SMTP id af79cd13be357-94c9172286cso48527885a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 03:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798199081; cv=none;
        d=google.com; s=arc-20260327;
        b=j5p7S5gYVbIUf4jlmPEV3TiGAzlfX+XW+v6cPHKOpbI9MdJWydKmP6Qq03unY+NdBo
         MLADXYmyAzNItXUpCx/65ZIVGeJFLW8FLeB4JiKy+j1yEKqMaQPNTZF2wKR0NpTOkelK
         4H9Ov/LsDHfNX5kvaonlVyLLzH6avBYPy211vfcLAkVuDjay/8u0R5zhhVDT2KLVZOAe
         1BVrScpt0FMaEJ7og4p3y0fuD/dslU0JF5IFP7nuO9bK6ASSNXlKa4MgBakZvb26rewu
         IsmIkCrjhILUJAkQMDG8ZOXdw+zHVHDGWhBBy3XSngL6NcksJpV7e4w19Q7YmuRd6mjV
         OULg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        fh=5hE7x6o9xQbEutnLxau071sfKphie6QAj5sBy0FLoL8=;
        b=QIoahpAaGEo+LFg7hsqbI3TWbZt9udhkONK2YyAs8o2vaUjY1X6s4jiYkGz1wr7jXt
         ye+GjUC7WDQsRvbUyjutjlhJaLO09grfAyR3qQGok0E/vZaJoR1eR+a56VSSeq4LZyFe
         8hB/Rwt6SIVFyCFp/Q+xPL/aEqa8T8YMiWMeoik2bfXlgoZ5qBStgwrGrPF6HRJQr9Yl
         wtOHuOZ0PeSGHWfqVXA9UNqYwL3DPzmOU3RDwJwa5nlw0SwGkuTC+T44CkF+szEOT1eJ
         ya8mGF5Dih57bSOPdYBN6wtTkgOAft9FJWNhlFRrXjdhuF+FtJlizQGe+RRks4dbXis8
         BRaA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798199080; x=1798803880; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=Ou5lv1k2UHpX7jZfnOkJFED2drU4f1UIifpST2pcUTvbawahDN/XVmqVVYs9B3TeJl
         1A/DcJYGQtakNJjhlZKivaZ5qnxb0kv8uUc9/Dj14LY+OM/UgqoW7RZqrUnEZOIc792c
         5BOKOWxuPLil1Fbn9U77OCEhLtc0t+/7MRyZHAVesDxeU9XUPv4iDZfi1Ds0SHxyDGPK
         /Wt7jfuKePv2zVOKXoZ8YfKTLBIxoxcyD0e4pQLkf/irOhsdkZGlsKOW8qLP+WICcRdq
         fcVa2GKTpLfI+ZWVeDSdG2q8xIhdN7Uv+xfB+rMOYE41x+tHx55wEavw3qMEAXV5gw6e
         pOBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798199080; x=1798803880;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236pgPFYkTpabrl6U8VoKPf9vXGuhqHX2OCe25z4S2Q=;
        b=k+7szFlWjy2MLklSkmLal8Km/QnREiFHco+J5+4xpfqqGxtwE70+KcdHznyKTqp0v2
         fmqw9Ezr2Z1ua37yEPaVen+3UR+97wg9pjPyiYpmYTOWfeNL8EaWPRbWmvs3u4VLjOj2
         iblcLap9C4mTJWcN8YZNU3Sg4Nh5rQzstorzsIIPZDUr87ic/Kth6Hu61frkDGhsGIQs
         Qr2agVAmGWQ17wV2IcDIKEbG7Vtn+eZeyLmbDpOqxL7cjll2KVlf+/JiM87SfAaK7qvQ
         nKDyCuNDVdpLdTXVn6wNgvWkR6pCeyWQXPneBGDIU5oi2W6DKHJWZRSvsUoKYEiUVejW
         LadA==
X-Forwarded-Encrypted: i=1; AL+hErGkyVdMx5SADfDsmkWWgckVQMr4zvGyXkWmmJsd1dC8lSONaHo9LRMH2vLc7oGIprstvHTnIUeGJudXg5PMHnB7@lists.infradead.org
X-Gm-Message-State: AB4q+uFTKNjTfHzc3RhYsdk3ftCDhp+GUuOoQQJOwlkjWd/KmTpMUZoJ
	uy7Yrj3jyzMM/eHnbIlSrEwj15jkFkhOOCg9dfPeUkbcS6/3C0wWIoenBuDPclNaEaeMkuzxhDx
	Cw5Mbb7ICRo9kB6loo/VvNLGXdih8rq8=
X-Gm-Gg: AZFdTZdehpZ1Dckaqb4evSxhsp2T7+EnhAtNifqmYBpP9Z8FABoKecaBCGPYWSJzGM3
	fSfp0VozO4ntrrGMLAJxQ17ok66bIRJLWsmSkrZ/5FAyGZgiXh6egGRnrpn8WYLC3nbR2QbRqJc
	LuXbNdALxxI8opgTiYbhOD4Hepi2/h0s409sXuch6AgBorERSnvXjxZOXaFgKcT8q5rp1AWd3B4
	iX928kPwajRKx+HR1aIPi0ECbEe0MgJq81qpdjNLkTyOWDVAq2201+5j89B4ZWytFEzLOnec4ag
	UzonzOlAjO/4L0GLxI4UB5nGdSo/fRWKcQM+u8e2WPl/MdMb8BIJwp3pdsn4i2SknwC8iWeI/oV
	hlu8zJnrqjODSYDc1tDpK/2j7Ay0/IHqwT1qEID9FyoLxz+aH1rce2CRivg==
X-Received: by 2002:a05:6214:c89:b0:924:9436:54c2 with SMTP id
 6a1803df08f44-9249fcb1361mr284185596d6.4.1798199080612; Fri, 25 Dec 2026
 03:44:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com> <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
 <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com> <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
In-Reply-To: <30369e77-376a-4886-85b5-172b65022905@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Fri, 25 Dec 2026 17:14:30 +0530
X-Gm-Features: Aa3M54rL_fV2zXcvSHLxbevE2UxNM-GfBw6TYtcv5jbtWUtAXa4buq811ECYwds
Message-ID: <CAEsGsFkyTuq8BYta2UGiQ4wYDUE9YiMcbvAHp1xBsu3OyAaPew@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_034442_444592_86E3755D 
X-CRM114-Status: GOOD (  13.24  )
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

On Fri, Dec 25, 2026, Xianwei Zhao wrote:
> This brings us back to the inconsistency: GPIO_A14 would use an offset
> of 14 for pinconf, but an offset of 0 when used as a GPIO. That's quite
> confusing.
>
> Therefore, I would not recommend making this change. Keeping the offset
> starting from 0 would result in minimal code changes, and we could
> simply add a brief explanation in the DTS comments. What do you think?

Hi Xianwei,

Thanks for looking into it. I agree, offsets from 0 keep pinmux and GPIO
specifiers consistent, so I'll describe bank A as a 2-pin bank with the
datasheet names in a comment.

The registers still need a shift that the DTS cannot express: pins 0
and 1 of bank A are bits 14 and 15 of the bank A GPIO registers (bits
28-31 of the drive strength register) and bits 31:24 of PIN_MUX_E. So v3
would add SC2 match data with a multi_mux entry for the mux offset (24),
like S7, plus a per-bank GPIO bit offset (14 for bank A) applied in
init_bank_register_bit(). That is about 45 lines in
pinctrl-amlogic-a4.c, and nothing changes for the existing SoCs. I'll
test it on the board before sending v3.

Mayank

