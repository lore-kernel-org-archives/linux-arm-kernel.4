Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2939606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zl4g1FAW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdksgD2o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=; b=Zl4g1FAW0X9r0PfxSdf4/97v7q
	JzVuN/5Q6AtlBWRLPELTDu6jT7hvjIC1ySFTi04rQrNOFza6MeDqDsIoMnNCG2Q22l5Z2pkPB1UNa
	Mfp0iyDDCFkRpm0m4AwvZv44B3KIiTdtN4L2f9gCcgIVEmoAWULit/ukn/VRjivGS4FakwUBDp9R2
	Uu6t5EWpA91GXpuPcvYuMTdYJ55rn5VhTYx2TPl+IV6Uh+veEefudVHvaHOo+MRlecazlc7b5yXP5
	zH8rmJd88d2M9G5CRjRkZXJ41ZrHre8sgbjfilGu9VcVIg2T4beD+xOSC1ssxaEWxjy8Ebip3fH0m
	LQ14O61g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1NJ-00000006ff1-1OW1;
	Mon, 14 Dec 2026 08:25:37 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1NG-00000006feT-1YGb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:25:35 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-3874cf7625cso3408675eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236733; x=1797841533; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=LdksgD2ovqcKikmiBT74C4zRoIL+uMB9jAg1i4dz61JBX0PDlDrZ5cadqACJ/gQ+zI
         uowpgadle8um8j6CyFJncP+cq/Wy8EXTDgg6ebQSiDMTGQqMr+2jl7Gc2W8Ubw6zhlpm
         u2M+sU9NF20IBNAnf+aZEFgGzDzg9jy48E5SjoN0ZcogwGF9ZUM90wMMfXS6j4S7IczN
         5hILA8A17goR9nsYXHjZtsctI74wept+a2UB+zZzmOMKy8hYFJPm++ZJm5D9TFcW3i/j
         OFXAXa/H2a4qknu2wMZjTRr/Ioi6PvEeXMi2Dvg07qMQ+pSZ4UdEha5UZTEaRnBdH2V0
         4c8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236733; x=1797841533;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AZYQHm+yXWDfdxqdaVmWczncm5bYtlOl4+11C90md3g=;
        b=QKNq8DVStQO2JPQvXXthsF7nvNOkTPKxzeDuyURs1T+UvCtttPgrSdyAqoCd9tVBpm
         t5jAENljgZRa0Y7vtR3BFatPQvp+0PifEB9+GgU38XtEQh6+fk5FzA5gu+yyyZdf2ozW
         qxYlEzHUkrhlPJF2vd61glDhzlcQBTY0tLN0+T0QX00XXNLZsThJFrioHbLdnUad0HTP
         Hj6kxVBlUN9mVVamw/lzG9/aMI5iG+7DVRrBLeTbFRgseG82Tj3M99ruT9wT9ednk2ER
         oIzHJMnQo+C9Vl9ietlTAt+XDFhZmoqlhLJS8cudA7w2TH1rm/6GYOD0GhpOSOQzZ84E
         evDA==
X-Gm-Message-State: AB4q+uF9dRE3S8FFDkqgJiWrVA5OLKdsylU5Wry2Iq07u9MVYFd5FQ75
	Y3wSZEev1De+OPDz0XSEO4FLObBVQ08wWG2YAxw8Sd4Z3hAc8xxVVd55
X-Gm-Gg: AZFdTZdZDwCq9jx9oNnHWgC3QiwErcAFPpnlj1A4gjetzcvMlsgKV/+8qGck5pJvpqF
	IvzFDAryVja+P4SMF/T8KivIY3TIhaxP9oqphrc3b0klcXcGxARd3JDSBR3r3cp5KqJLLllaRl6
	fOMl4ADnFb13nj3Y2ucY9j8w8OxmplgLFQ0Wac/YS7yFAzxYDtUXdSeekqIzruH4lPFSj2CRevw
	QFQWfnjCYWX46DqccgpegANWZ6jPEblSZDqpDUGwSwW78JMwARwC9JHshimvP+I4cCBLxGbPzfy
	SO6wFa1Uz7B7GjF56mlCNo76bsBLObcTNGZ1fUYxtfKeDAQGNu+Lj8CJYy6xK1QfCZcKDdCdC2X
	TaWrVUbuwCnsNg0Tz6zDB0VemLlkxYcQhLL6p4ELjrAcUCTQw+tAmZg7+MEYZjRF+5zCm91lru7
	6d0IKoTb+6Vw5XiQR+H0FSB0RtsNsyucCEzdMYk4lgA/uwYxk0iNDFVKCTulu0Zwz+igUAMe4zf
	v7XHTLUkTRScEJSZ3S1UgAeauFFoLASkSFBdKiDHujlnQ0UVKs9ctgmY86HeT9zJXlJ55d0lMDa
	hnRDbbEemXzrM85p3YMw1tRPpaaxjeV96+Lo0IL7
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr7336090eec.10.1797236732794;
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
Received: from strix.localnet ([197.250.59.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm30014999eec.19.2026.12.14.00.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:25:32 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
 <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart5BOR2kdqRNSGWFtnIS0dJQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002534_419276_A6690525 
X-CRM114-Status: GOOD (  20.54  )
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

--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Mon, 14 Dec 2026 11:24:38 +0300
Message-ID: <nSura5MsSLGCgD7f9h5mUA@gmail.com>
In-Reply-To: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi Navid,

Thanks for looking into this. The SoC support will be better in the end :-)

Am Montag, 14. Dezember 2026, 10:46:54 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
> went back to 0 and load to 0xffffffff.

For clarity: What happens when you set bit 3 again? Does it stay at 
0/0xffffffff, or does it show the 0x22 and 0x12345678 values again?

If it stays at the cleared values, you are dealing with a reset. If your 
loaded values show up again after setting the bit, you have a register access 
clock (called pclk in my bindings).

> Then I started the timer and
> cleared bit 4. Control, load and enable kept their values, but the
> counter went to 0xffffffff and stayed there until bit 4 was set again.

I guess you mean when you set bit 4 it started counting down from 0xffffffff? 
Rather than revert to the pre-reset value?

> For comparison, clearing the timer work-clock gate, bit 1, froze the
> current count and resumed from that count when re-enabled. It did not
> reset it to 0xffffffff.

What does bit 0 do?

> So bits 3 and 4 look like two resets, one for
> the registers and one for the counter, and not like two more clock
> gates. All changed words were restored after the experiment.

That matches the zx297520v3 hardware. It differs between peripherals, but as a 
rule of thumb there is one reset for each clock line. So one reset equivalent 
to wclk, which resets the working state - current counter in a timer for 
example. And one reset equivalent to pclk, which resets registers that control 
how the peripheral talks to the reset of the system - e.g. IRQ and DMA enable. 

In my reset bindings and driver I expose only one reset. The driver then 
clears / sets both bits when that reset is asserted / deasserted. That has two 
practical reasons:

1) The exact split between the two resets is fuzzy. In e.g. timers the two 
resets have a somewhat clear separation of responsibilities, but in other 
devices they don't. In some devices the pclk-linked reset merely acts as a bus 
isolation bit and doesn't reset anything (so it is functionally 
indistinguishable from pclk). In other devices, asserting one reset will reset 
the entire device. In some devices, both resets need to be asserted to reset 
the device and asserting just one will do nothing.

2) Existing bindings for most peripherals expect one reset for the entire 
device, e.g. dwc2, dwmac, dw-mshc.

Cheers,
Stefan
--nextPart5BOR2kdqRNSGWFtnIS0dJQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsfp8YbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiASoQAKktPFfKlh+mwbzwbti+
rwzumYykwaXj2JH+dCNyBFjQH10yCOGroOrY9C7YmQ0unfHliLcYFt1xFAhAAHx5
YzOxHr5zAJ4dru8hpbRAcH0mzWRTaZIL5W2zSkI3dyyIeEfnxDJPatnmuuqJcNxm
Fr2zgw3A3SJ0xNpfYgTcA7g9rdWTrH2N0L14h3WHQ8QOAkErjUH7TYADRq8+so1a
O05AU+chHWVUvXREMTog98QKmk3aYEWaHpYjC91eWUSPNbd/log3wYONRavgH5hU
EMgPvN2e5MzGrCOZOjwWfyVUdibpWcCQZb9T9OS9AWKk66ceQAK0vmAbQGcG+kXc
tlzFtS8rcfmYBi+iCQy64WGm4TL/YghTCkbe8+PFAnUmVdQh7U/JTnk2Xhd/ipSG
2mv/9bDqLoqgQD0LDt5La/5Cm+E26n9QcGf2yJ/R+zcsnpFMsk+4Akfi4R+LlY8K
jIa2A64fBPniDj2RB8vpPcRtEFJqqoajly36VhLuThO5dNnYTRyhurkHTMl/6e/d
wKvnvMQTB2+rdICDuqmVBk4HowFqPrT7Wbf36ImYxcB5E40Lb71Ki+Jnwl1L7DXS
t8OZ5JQXIv2EnVVBmrVAsVAe+DBzc3F7p8hswlA0d+hfWcKxa5BrMkxUB+CYA8Pj
ohl+JmWkkBRtEOiYbpJIGYSB
=c0r5
-----END PGP SIGNATURE-----

--nextPart5BOR2kdqRNSGWFtnIS0dJQ--




