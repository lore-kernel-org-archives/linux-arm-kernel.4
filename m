Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22481606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 04:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNseIhpk;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UFKiMSbh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=; b=NNseIhpktwglDI
	iHg0GE3X+cNjvkmNkOKVmq+qmnbdNueNL3fwbofVUq33XsiEzMFgRrP/SintxttRsI3XxIADr7Ith
	Pm6MfwDOOvNQdTk+Y7u23QkXhWsW4CqsKlYAaavu87iwb9fOeFnavSAD4pHRWdAwPmTPVC2oGh2No
	+EjUMB8a2HcuWKeuCqy4R4Wa1T13vyeWH5kktfVeXWDcbOiIwG05ggx5vg8D/OLWl0FkGoaLoXTbm
	aXU25j0BRM/xVFucbFGzyrDEyo4u+GLbKdGgqRO8MvuAyP6gtuTOOoRjkWO2rkyBlePVjH90yLUW0
	xq1ntYMryuEbpVsP4Udw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFIt-00000006VMA-2HQp;
	Tue, 01 Dec 2026 04:17:19 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFIq-00000006VLP-3j0a
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 04:17:18 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c5133831027so1569279066b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098634; cv=none;
        d=google.com; s=arc-20260327;
        b=f/UR/JIYjLfqdnlzFR1dPpyHbK/rfquIxlAAa28Cba7RXkVPYwfhzTP9dMONmIf7XS
         CEef4/Foy4iBp+AcLqvyt/I5F7uc9jY1buU4K0Gy9wL213GnsfaInjxs1CPpDJ/Gl1qy
         8+HBLjmeUlLBJsaiMOCW9+g+wtPQgszNu8npnld1nZ/D8d4iaY7IuW+0ydYYya8Yi47e
         9xgv19nM4ZrZTVyY8oP3w7n05HvbbQa8dO6PlE9+qpfRknSiQoF3BbjiDe91BhgydZj8
         3iY0VY0Fd7U/LWlWmf93OKhyj85XhKpzGtDwl/N+nxWaJ+CA/vhSAvFhu7E4yVHs5b1C
         NNMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        fh=hjBSzActKLGAFSEtVA0h+VCKMRbbbad+9TCPQlRNzQs=;
        b=eT05eZ3inUceGbZzLZWbmu7YxkxUuComZkC1vmQOqGhh6pXm4xFDMjg1ulmvv8CHw3
         pRvNrnpXozmAWZir6dq/Y24iO+GPxoz4+KT7bDnOIM0Uf1/pmo77MgeIns6Z7h6YPNcq
         D/CCJs2t7Ba9fNaiRotd1CZXbA1MdDaPlNglTG/dHPFftiBp6Fo/53u7RjktdMfb2JaM
         pL+/HurFCrHUlByJ3cTQPjAg+iQGwoirZsfpYc4cv9P7uMEn2pppOIkF+kyiV8QMHIya
         1G40rBWmwyiGoyWFqX8vIyT3CvGg164F7yHz93HFW7iDIzg8KhdN8M25br3+/TR7D5TP
         FpoA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796098634; x=1796703434; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=UFKiMSbhx2j/OgOiztpxcQZFz8yKO8P51JBEs8JWmjj9uMq8QR8/IuTeobz//AVcXI
         g+Gm0Lv2b6qSvByHjkmABHpyDyCfl7VnRBOPiseUEoQCc38SbHKihVXfcV0p8fx6uYke
         S/DSv6yZ61vHA4aRuJJCDMhUBq9wGDe+WkvrJWCe1DMdUXzGfDQM5cy4REihTIFsAbDQ
         ZCgNhcarVZNfSbg69R38fjZgRfI0IXVq5D/16dy49T0ia0YB1HqVeoMWTuDsF3jtXhz6
         qOTB5KqhY9Pby7dbAhZSq6X3BAdbbnDvad5PKQxsOQBlO5cKAIZOB6+SS+6QPFZIATu8
         K0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098634; x=1796703434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afBZhDOBLQkAc1EnkVprAjCoh6ie0ZLPu6BZ/Qx6duA=;
        b=cjPFYIziJOWRw6F2onKM39FbS40YT1Cc5Onq7mVa8hrw7xrQEhg8F9qmChDfypqlDq
         SEb7oiJk/vCy+7fdYdPcwwPOCFXycd2szetMdCqdBEkYN4T2Y4V5CoH+2Knic2f/RDEU
         OVHCuFIIbf5kwudRXxNLkb+FQ2xgJyJ/0q2iTfMYh0GL4qzlyBERzfK5prh0ORJVUaJe
         AYmMLkMg5mt0xA2KoXPBvmAAWs1UPkA3CkLLAnf1U013jI62Hq9++KPnh0ccoKL+DiFR
         /nkzcUEJaCC+BfTya6voK2TL2S2KCNEJtJVPOMBa/z7eQlVZHR3KWletzx9tZsA/4I1R
         af2Q==
X-Forwarded-Encrypted: i=1; AL+hErGgE6dLIog2jmMn21JHFizjZMJLcusKOveuCoP0waw9ao6nSO/h1ZeuTyPb2y3l902recbxg9lbgDxor5Wms97B@lists.infradead.org
X-Gm-Message-State: APuU4Z+nP8TNfw/Iu8z36McuZ3H4UxlQZZ9jvYHLzAF6mNOr2ruHMdC/
	YDIt7qau1Pg0oBqGN91ajwRvjL8I31PMDhK4dtA/BkMDEeL78qLYCt96poflW2RwnU5gGhLAxoO
	K5uLGwRD1JHxUC3BiEiGIJFSpWxEQmWyWk5l+n2IX0g==
X-Gm-Gg: AZFdTZcoSjdKJWeYfgGSPHvZx8m/jlILcMiNw5LIkvIoC5xnDfpRm0HYxwn01Fjm2lO
	0gqtf7EE67k1YmEfkkGe5Ltc2iW2PYWKhfjSavu6m6R4SkWqT8PGzI9QEAzi36UtHLBUil/F12G
	OxoUnQTCYQrzhyj3FsL8SsWj/Sc1dHi7vUOi+j2W6DI1g13k9LtV7xpZ5qtqdTQ3I1q2QSSbMB9
	tW+dmVWBSRwu/n0UM0cPti9MYzn6YeVzSqO2ap1hJZR6sLfINjMg9TNhPpEhvGcxdWC81zv07sM
	KpIAG0FvKcxQZSL9T38Tyw1tohihnuMDN4YgS7gEKUxj0hKdjuzzjMESQQUsFj4WkCpGU8DlCTv
	buvDGfaH6YiR+daqJi0/O5yfVV9qcOoGFs6teUNDHzJ0akwFG+iLNYp+I7LSIelRw2eqUYA==
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr2755967366b.27.1796098634356; Mon, 30 Nov 2026
 20:17:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
In-Reply-To: <0a48577d-32e1-4f59-8b3d-4274174bfaf1@lunn.ch>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 08:17:03 +0400
X-Gm-Features: Aa3M54plSF1eA09Q0cL7WIfy0wAeuPuZ4CGP8AUtgQ--JfFStizyCdZty5LD-5E
Message-ID: <CAKTNdwFHOTjzBaFJkKpcwTsxVQUc=FG3u4o9urO6noWFCJzfcQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: Andrew Lunn <andrew@lunn.ch>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Ryan Leung <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_201716_947822_8A874975 
X-CRM114-Status: GOOD (  15.01  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 5:30=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 =
*addr)
> >       if (!ret)
> >               return 0;
> >
> > -     return of_get_mac_address_nvmem(np, addr);
> > +     ret =3D of_get_mac_address_nvmem(np, addr);
> > +     if (!ret || ret =3D=3D -EPROBE_DEFER)
> > +             return ret;
>
> You need to be careful here. There might be devices which currently
> work because they return EPROBE_DEFER here and try again later.

But that's exactly why I'm catching EPROBE_DEFER and returning it
immediately, so that the driver core can retry once the NVMEM cell
appears, instead of falling through to the next case. Am I missing
anything?

> Also, none of the other sources of the MAC address in this function
> special case it.

I don't think any of the others can defer, because they don't rely on
an external provider. While NVMEM relies on the nvmem driver, which
might be a module.

Best regards,
Alexey

