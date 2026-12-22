Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1F1606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHXyR918;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkXDkjaY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u2F3TE7BEbOc8itTlDcV4vrrxtZxKlrajSvSs3328ns=; b=bHXyR918pOuaGNfsuMYWyQs9QE
	hkmVybeTybM5ITSVFY1d+vHFmShDciyjSFFHiBxiPZkiKmTgo9J2rTAroRZuzz7HVBjJHqFPZlhQf
	5WJFRX4cOkU/yDyhGLXjcRvXnO5YUmYHfL08n8yNmTLsn2/BuvU6dTy8Ve8KX/DCHZwyKFmeGfJbK
	B4e2FdDSHsVjASjgQWzmxZXSm7il2xAuPF3OUWP8bZ0KiucEzxVj9s57TVVuMST9/Ox59gTPKXTQT
	soMJsrHADUswl7iiYkdN2McckwalT2hY6WFAxa4kG63tDWQszeuKfwCkD6m+y4qzkFYISAstXuyUY
	BMx0mGPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4da-0000000BIIU-0gI3;
	Tue, 22 Dec 2026 18:31:02 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4dX-0000000BII7-3iaN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 18:31:01 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso478832a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964259; x=1798569059; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2F3TE7BEbOc8itTlDcV4vrrxtZxKlrajSvSs3328ns=;
        b=SkXDkjaY3Tk85YzixFSqYcypqXrOr5TBOez13m8axgz/7hI/egFYQtfyLaNrw8LltM
         F7Sie++KJ2y1qv2oKV0hJgWnz63et4etoCDYLxRAuH8cYTNigIka6nUrum36cTgXl1mE
         gYPtzG0CsGmvK/CVB+jf458UsDb++IblbLdFpeY6RN5XGPxABcofDciR1LFTa/gR/hZn
         es1JXFyoR6tz2P+XP+SsEDkL3tmkHcQ3XLl9LF9KLmhw6pfuxVELt6XTMbhqYwQFcjqy
         p6T4zx2d+NE4ljw9ufuY3eIQI08Oc0BcSv+Ip7PGp3PyKS7PstFpP1hKxp3G6gnCMSxT
         wrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964259; x=1798569059;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2F3TE7BEbOc8itTlDcV4vrrxtZxKlrajSvSs3328ns=;
        b=XmOyWTWjy0oM5HPnbv2cnF7XhqXN2oRwZTsNLhPlSdH3E3Xj72S2+/pxi6qAJho2zT
         y82UpYg9hp0kJ3zVpCH5nLVzlU6TN8HagDasTuo5ys4UGJgDr7xgd3gJvSCp/t3sbUkE
         QK7ETDgfckHsVzYfO7Qlp3LpIjZ+O4DDN7WYeZBDGSA+epyAFgQ3zphfRPdxzzjXauXG
         jh4ctFAfU7p2DWr0xh+kI6nJmVJZ+QL8j1PkzuBP/PxprnuhzWPCuF4bLs0vi7fj+pGs
         mOMJmhgi/e3uRfxcXHgps8wtShn/I743944elU4ajX+zt20cTpQ6sZPxLVvtAWxvM6r1
         tZUg==
X-Forwarded-Encrypted: i=1; AL+hErHx8pVT6DOqkn2wU/ZM2QImL+GNDCm573AKUrT/yGMyWp684kiXMstK90IGH8f5qLZA4GiKNTGzsOOSli3vDijm@lists.infradead.org
X-Gm-Message-State: AB4q+uHXzW9yFh+DNq2C909oQGDjV97WlPYDGEghwzvjQAjoNe+r8RQS
	hU4gSb3PXI4+aFQCUodG4L+PfzEEMuILMhHJZSOEjTilp8+eqizj45Gk
X-Gm-Gg: AZFdTZfjVysOgnUNoT5CJV2d7jLQ4WubWvkRh7908DEl6mf4yRGq2qFH+E6qTkdmmMf
	FUgia9dGfztbcugtnGrzx9C2TWWQY63G4WUvpvRjzmQfWFhcPTAF8AD08pcOzhQAvyOi98RVrS4
	bIcHlYqPGs7bT9y1sPKceU87czkQhmk+WqlfF0KJCa3oywn92RVwA9ZgPygO+yxXyN6iXxwM36y
	VLdUmLddTzAVSdZpuH7bbgBaHTRbTcaEQY1pFiJHxjhEqipg5fmQXaVS2jSbBFi6CXs0EV6PsVr
	itH25hzSC2HAQXw+28hjKLdv3ZrR3uwNDwLs2YSG4MX3xo+th9qbwFJDLpoInmSFOan7CezAbxw
	uzpFCh6Nf11os4/o6BWHoDjVyM5t+s3idsW5gTRECdYFTnWIjctEfiUELzdnV6shkBbEoN7/19T
	zWOhpg6q6WkjOB6s3foeoKfD/L6HfyfJ3t9Bu9MOOpAOw4UyY54o9/IKUo7iZUQE2mpC3spHSvT
	AfCARJSrTaCWg66tgKgQ8UrXqvz2dah40JRNnCE3/VssBrLz5xb5rdUkNAAcXYL6jIITGJvHKf8
	G5N3QuvZe0t5ClYPMdPkVZ6KT3/AQZn6vAmF3+7m7/KtaUZp6WGAfZ2LsgHyJiA=
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id 98e67ed59e1d1-3bbbb7c6cfemr2732890a91.53.1797964258455;
        Tue, 22 Dec 2026 10:30:58 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm18213430a91.9.2026.12.22.10.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:30:57 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: Navid Ghahremani <ghahramani.navid@gmail.com>,
 linux-arm-kernel@lists.infradead.org
Subject: Re: zx279128s pinmux questions
Date: Tue, 22 Dec 2026 21:30:47 +0300
Message-ID: <1788cYgeQXGFPznZDYNvNQ@gmail.com>
In-Reply-To: <20261222151252.981074-1-isasmendi.agus@gmail.com>
References: <fWpK6nqqTOKOq96a3X8SYQ@gmail.com> <t3-pikmoRouYvbxuO07nTw@gmail.com>
 <20261222151252.981074-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartZYKiFnTqT1mB4nxCT2oODw";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_103059_935882_02F43448 
X-CRM114-Status: GOOD (  24.61  )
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

--nextPartZYKiFnTqT1mB4nxCT2oODw
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Subject: Re: zx279128s pinmux questions
Date: Tue, 22 Dec 2026 21:30:47 +0300
Message-ID: <1788cYgeQXGFPznZDYNvNQ@gmail.com>
In-Reply-To: <20261222151252.981074-1-isasmendi.agus@gmail.com>
MIME-Version: 1.0

Hi,

Am Dienstag, 22. Dezember 2026, 18:12:52 Ostafrikanische Zeit schrieb Agustin 
Santiago Isasmendi:
> Yes, it fits.  zx_set_mux() works as it is with only
> ZTE_ZX_PINCTRL_HAS_TOP set and fields of 1 or 2 bits, using
> ZTE_ZX_PIN(pin, 0, func, 0).  The external PHY and both PCIe ports take
> their pins from it and work.

Thanks for confirming this!

> I gave our SoC file its own pinconf_ops and that was enough, so I don't
> think a bigger abstraction is needed.  Pull-up, pull-down, no pull and
> input enable work on GPIO6, a free pin on this board.  It needed struct
> zx_pinctrl moved to pinctrl-zx.h, and two more fields in struct
> zx_pin_data for the offset and the bit of the input enable.

I think in my submission I'll move the pinconf code (but not pinmux code) into 
the zx297520v3 specific file. I'm contemplating keeping some of the generic 
wrappers (like breaking down groups to individual pins for get/set) in the 
generic code, but that will need a board specific validation callback and 
that's probably not worth it.

> Three things in the shared code:
> 
> - PINCTRL_ZTE has to select GENERIC_PINCTRL.  Without it
>   pinctrl_generic_pinmux_dt_node_to_map() is a stub that returns
>   -ENOTSUPP, so the driver probes but no pin is ever set.  You may not
>   see it if another driver in your config selects it.  It should also
>   select REGMAP_MMIO.

Ack

> - The probe requires wclk, pclk and a reset.  I don't know of any clock
>   or reset for this block on the zx279128s, so I made them optional.

We can make those optional in the driver of course. In the zx297520v3-pinctrl 
binding I'll keep them required, but that doesn't affect you.

Though I recommend poking the CRM registers to see if you spot clocks or 
resets here. On zx297520v3, the pinctrl does not get reset on reboots. This 
can break booting to the stock kernel if I leave behind some configuration it 
doesn't expect. I plan to assert and deassert the rests in a shutdown handler 
as a quality of life improvement. This might affect your board too.

The boot chain and kernel will nevertheless have to handle leftover 
configuration because the .shutdown handler isn't invoked in case of e.g. a 
watchdog reset.

> - zx_pin_config_get() returns 0 for settings that are not active or not
>   supported.  The pinconf core expects -EINVAL and -ENOTSUPP there.

This one is already fixed in the code I have on my disk - I saw the spammy 
output in /sys/kernel/debug/pinctrl

--nextPartZYKiFnTqT1mB4nxCT2oODw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqwdcbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiuykP/2QWUf9Xx4a6LjsJ8cSZ
ewZy0sLMS9sIvGfWZFpRtjCasxHdHBXyW500I9tOD+wo1gjqZxyYLElBZz3okCu7
3/3zqL5E9JUBYqLm7xlZR9nAxWeaadCkroSagTlIKWwy0mZ4vDp2km6fHgLFt+Qo
AzJjOvLSKgqCW4fxs53QA+V7kvshtvdT/NCyYLALE/KY0oQYoPSMGw82I0LrMniP
X/dwsWh7QJT4uo7A34EeHjxMepvi2jTmlqkkzfOCcoBdsAS6c62UJVXtA33jwZiM
D0hlO2Vn4nnalX7gUYy936FsMJOlmmi1QWepIdwIlN6TISz2fI9S6H/0x1LQumCr
LHM4vV4RW6hvKeATRzII97ukZQhwv0Kp5BCOzRM/y3Uq/LDDYuzdBYTqH1UG6Lxm
681WWECR1y/VNs+hKhfbwcSmZmn8AJCrxIbT+QR1581FnVh0S97FWvi/Cf0zNRQX
YTtQRSVjC2MFC9qs0VSQiD7rka3P9u0Md6STeqU5KJ6Htki7DOypCA5BUkvxfgDg
r8f5t2bEeFth8rE1XwULGpgSpuo9czx2r1/wimFOhQu2BujbamwTDZfOE8rthVjX
QBS816tuozRSQT24D0deOu/C42EcfR3FtwlgRKYNlLGwyzg/O5O7JRHz3tu2hGU0
lOMNpfu1aA2ENeeoPASXSLuR
=2QA8
-----END PGP SIGNATURE-----

--nextPartZYKiFnTqT1mB4nxCT2oODw--




