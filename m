Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A95606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOhv3VyR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENvjIhom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=; b=IOhv3VyRpkj5jl
	LuQUxd9FXfpWWr4goCz4arGw9dPNuopKj2qNjaDLwWTYk8QL2vfVX2lUuB9lsJpAqNKf2gmqRDhEr
	c4enFEyvhp7WrxGMLbChC34LFF6zAyZdCAdaeI+3EGX0wPeuhhzGuyh+2RIyhTuwGaO7w3zji33cJ
	8LzO2SpOYuNu5Tb/NP6UK7GZLeeBsHXa4t6C8J9HGr59QOM/QJxz8L9+uRUy+6xdMM0lrX+eDUv/N
	G19OsYZVLa3ggsEvbYxHze3m+zzJmKEPMu6Gna0zYD0qhvZ7LpTsSOAgWGkW4DNrLKSIL+1XtfJnM
	Flli7eFtY3DhTnicfOUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFjt-0000000011j-2f0i;
	Thu, 17 Dec 2026 17:58:01 +0000
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFjr-0000000010p-0gIf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:58:00 +0000
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so653845e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=IrWEyK6C/Fqumkpg5XEIfde2m73E9ktOK6XvZVb04lv5TBh+gqp7kD/+xzRQxBiMKi
         neubWcneH1AJVAJgIP2KyXxcvuYida8nDdSOI6+OEevIGvmibmyyZOI7BxjKn2BQCnLD
         SBPs+PM61hV4Oxop8mww1KlcHGp2GVkj0E/xMCcwzZnHBbMTJ6Ma+VRr+yOas51HDYuF
         iWDHnv12rVF+sozNGlcMmMGnZicm1wC8f1CkwakKSpLoIoY4dO4neo6xcc1Jsnlbx53T
         KwzYFYt+UEx//G9q3gCsbOTMkzZvb213SqfTxiXAeEdh8F++hJfP/BIUHUH0ZAcSH3r0
         FaYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=fyqLNDXaEY33+qd88IbtQDdMUZHegP2nxZtoqywvK4o=;
        b=ZniNk8APHxtZ0VXL/Edjuif90AIrmyy42Rzw/ANewmhluk1eLSi2ly18xpAgPRpbOU
         89Fcf+4P032Ibps/DE2y4hhwS9abWV83jkv3QEsakaVLUAxuPqiumpnIRwbKbRf7pFH+
         7Z20dQNJesl7LC4/fH03p5AshSRYzJmUbUsbD8k5AvKGpw9cMzEo3NLZCV6EyZSkIUZy
         Aya+42eGsLfCwJrR479zyi7/pI1DxRknzESvIdPjdwjDkxfvOgABCD3IifIyod2w8gh5
         8DyZQ7s03yuDEVr6UpCP6Cyx3+ds8VclKjEyXedlOslCCbrJFN3I+t9CXyMP5bHDBtYM
         ArIw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=ENvjIhomBDk+H74/KezaB0Qkvy2ZfC3R0PRFEJMXhenlkec3Sp4qT3hEFYClruDNtY
         MEA4PcEZAeOEJmj+HbmwzOCWyY+fFkMcbwajrnJa3kzfpm14Jo7SCWvwPr+N/eSttXKb
         IeaisijqdRcZ35AyF5C5oelpDM7L6gY913YSwQyVpTw2XhBgfIncvD0F7aGiEWeGz+PQ
         951Un84EvZVwWk0GEkmcgEVadG5D/XA80ZsCCjPmfrcEa1Cw/z8ZlVrVZXHiwMgUKoxv
         3YhKM7moCzJHLjRkFEOw7WdezP4Ee7hHGwp4cAP9dLFhD12sdHPFXKiEgMc6t7VrOtWK
         lJHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=H9xu2QHKinSgzTveOpjshgO7cfAlxZMMAWhnlg3jvx3gj1pJJCexenAbdOwHUIck5I
         DrgfMiJdZddIaOP7fUZS+LEpCmsl/wi787hvTrrgzm0R/eIuP1Yw7Eef/LbDPTX204a5
         EtnR9pgfQNyOp3H12AaVLXGOXbLc3dB3oBt1i4VYD0T1Csqw3i2r6kZ5D2pQINMUwwB+
         zQbuLs7I2ek+KLpvWtE7XffnuCHilDVjXGwupAFvd4J7M+vNEZoNfiedkhPm8aUJipOi
         iRFjTX/0/WiQZKYLid5CTARum2N99A76fCXcdUObuALh7C6gMCY0Mprb5vzla+159JaA
         oAAg==
X-Forwarded-Encrypted: i=1; AL+hErF7f1C/9KFj9RYej9pxz3KBFxIRNxfXN4RPiciGXDHz1LWSCXb0FIFWiqLgLfVNM+boYpgDjs46x8wXyRZ+3BSr@lists.infradead.org
X-Gm-Message-State: AB4q+uH6rdA4qa17iMday9DxNgks9JyM9lN5GBNFoWx+z3T0fHM93/u4
	sPhjA3dtkqwBLXPGoep8K4OnDfQtQ4TUeBnWDihjRu3N9TaIRSvbnnr8xhgezYaQbwDPLEFXk7U
	1MvBfNlLNOt5SZrEthJTAo3WWbkPykxo=
X-Gm-Gg: AZFdTZexkS0ikzCFaSYXbopqEiGnfnPj+o8zgdQIWeuFdAumgetKiMmgwHS8q236+dx
	25tI3MES5IVWdV2+5aklI4DkzvtoZwXbE3RwCAzi1XvNuAoQ0JiOxdHe7+LZSRgjANbIat86Ifq
	Tp3ek6Cj5ZdZoT5FkS9DlhcD+dbwoABpCvZHO7SVvMC0vy4fo0lbQ+U5zyyAZADg2Ww8WPrZCwE
	U3/BKT415XshHEmpWH1fiv6IAcv9AyX1S3sQFx00TbB99blzqMqz0kYmObzxV6UtJzCI4KoqkTK
	gXljJP699v1gr5Ld6aOkc3kdazDwATnbf+MKKGse+sOff3dhmVeTfHys/RGI8KAdz3RCo4//sUy
	aAXNf0h0sZImAN7+94K53JMjMANvhf218Flu+Mo12pnRbxz04aXsDMCwHBk7PtMu1Qm3kp+p2xP
	kGzS318+5oCpxQ0TAuI9EuQh3G4nC38yHUjmZ7U3CXzdKjRRR49UqbvW5szOYHcMxwoYbDqM5p+
	iHUKaY7IOqLHIZPINRXHukodmj+EHA4gL4cB25jSQAK6WoREzBk5TzJNYGnN6OsUTvV0I4tDQ==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_095759_208962_6F586656 
X-CRM114-Status: GOOD (  13.76  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

I can add it to my series.

