Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103C0606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQ2LCu1o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6WqWKH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=; b=sQ2LCu1oyu1n+c3tIU0JpKGOiD
	nfzdaZOwTMnuGhWV7K6QiBe6mNHD6RbLliJzaS6TxwJK5nX5jKs8hBfBW+hISWuUkDghaVHcNpwx3
	/E09Lcmy7O3k3cbbtxvfT+6Bur547hRgglEMIZ2GQEdzfkCIIYT4HwOfPzTb8Y4/p+5Am0Ch/NuiU
	M25JU9JECByrqwWUx1onI9Q7Wi2fYc6W6UNv9fJW2Tl0b9pVOKRpptMlpqpci30j4mypktGmo6ZXE
	56w8VMKVIENTVBsGDD5QTVS9pxQqczCi6NofowFirzdmWMbIcT75LI254HfpLEVCygYyG57hZ1igC
	/+Wgptdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4BB-00000007LAk-47Eo;
	Mon, 14 Dec 2026 11:25:17 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4B9-00000007L9y-2JFC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:25:16 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f046b0adc0so18943435ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:25:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247514; cv=none;
        d=google.com; s=arc-20260327;
        b=VFWoTUVIMleIC4J+TGP5KxtQdQIShfLiIjIS+A97rhMCWox/PAONmuX+5njBFi4Y/+
         /l1VMhw4KXPk7tF0tl5lA8YSYc8m2npbu3jyQ26yWxh9H6hU+5drIAwSi8IHUp1CJMWV
         pvsX52Fp55V2aVrol99T1Xgkuay9T4ipAw/ZCRzFU3wuOnjMfy6kKOorqgJVGQZhgCiD
         maemeNKd6fqmtevAC1RaUnfCoq2YfaIeRw1MzUarpngGAHFuT2x+kq6I5Ouxhk/73iL7
         9omATAW2g8tw72etxjCe9i04BXd0n5A5udrGdKinokBf+nz2dt856j+QLN7xYcLkIynq
         39Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        fh=Dm86lxKSbAPpCHDf8I2KfATgMX2VUe8HgLWH/NDhoJk=;
        b=c14FV5T7gC6MHc74pm+s0+eLd7JYHSjY8Amfy17UyGTnTDw3EUtFZbgph64qX5TdlX
         6cBPnYZGPjPEfhuhcM6FZXZlrZ4SrLeYRYK+76lsnHsdPjtQDkulpmhFGsQMZHCwG2IP
         eKiyQ6II7mjRObwvA03g90PK9/MlX/LmoxM66EkTT5jb2IG/KwWQpH7+OEtUp/CkFqiR
         FDFZHzru4d9ONqkHVkh+2gPDc+bGT0I83uQVF7afBDKRc75EQBF2xhd6sDIfuoeUC29Z
         GsWx8sI5R41CDSMJ1yrW6f+4LMf6h3ysl5OBU9uS7l1RDrVLO8hNo+6wsx6SZAk6Vqlk
         1R5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247514; x=1797852314; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=ei6WqWKH5ym2ZfJX6NfmbyMD30+ELZ+f6wDcbKwXeO37RlQveazPrAqwwTIc7leYPM
         8nkMi1Ez5GWU1hjqsImTCm30PjFDEofjYGRlYjq3B/GfjMzwS9DR/jfVT1OHXmN1Di5k
         KxgPIaTfcanBRJW75C9zB24GPaEpwwqoCjDJC1eJPy+WSXTEgJDOaruEChwSlXXtPL3o
         8Y/mA/E2eV1pBFtsjQvKh+QsAm44BJIbU1wmZvfHk2EPBF3oVCkACy73slBAse1ru8Bs
         +IX67vHYvwNBOP5L40QmandQKeaBzCffqlB7qhf3wGE/ya+NxHz9NjHimYF4LsrD92u3
         7WbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247514; x=1797852314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=X7xYt9LaSlr6Ez9dVftbLzEeAuq3OgStnMxRNMEtetgwPN8LA+jXX/o52R/rT3M015
         U1ledWAVVA7lnPwkNxJ/t3zGO8z/BGBvy/t2+4Z7oL4L2EG5EFjezhNqwHAX6ZMiL3GV
         FATPjA97UD5pQx7GRN6Nvu1h7hU/oZpO+ISCwUOIMrDWNi3lJG/LsZH4QVA9PoEkwsKt
         rKj3kHocOzuHfwG0dmqpo0RcfZJOlRnBGLuxwR9+UX1It3XPIiHowNBBsE/eyna96Q7f
         P8gaxqY0235q5cg0p/iF5SPmJmd+UZC17m8gsYRqKDTAV7puhP6bCNi4C2N8Pjft4+KK
         OVOQ==
X-Forwarded-Encrypted: i=1; AL+hErECwQFZOZM1yyJlJBpHJT6ST4A9Ej3DLXV3RTHCX3ce7hmhBIMC35icYtSe+lvohrIlWt2pi/DCliUmVF9kNUNb@lists.infradead.org
X-Gm-Message-State: AB4q+uG+RWdpT4XufUCODGwlenw2oe2RQWYe68w3MHBpP1js/dBDe8wW
	DrOz++OgXOJsAz9NWE59FG+13V17ijVRGS85gtHgvBNAdwzlBUYCjkehWEEXd7ACcn/8mfe/+ME
	8M33+XDI5OvyraMFvI85BRS9454SLBrM=
X-Gm-Gg: AZFdTZcZO2Zy6bZ+gZ8Kn8BrWhLx+KlCxQPY7b3oF0l+lRGAar7pP34o/xXDhULyTGN
	d7wjoGD30TFDwHjnY4duNk7Y4C5Q8i3NiMqa3bd1l11r6yaE7jj1NNrGrSBRhyjx5gDXylcEaRF
	gxIM0Sh7UBxp42nU2jp2GZFzD6nszHENTPm31gmk6H7lCoUASIBF4ZS5vJARAv7dMTktXkRx9vR
	Er20/GwMNWPaTsVejrB6no5eeojekhtf5/Ot43mps7nZfGyiuMw61GkWj0BvnHRWiEUrojotH7r
	0e36yQ2Bpg4n0/MwfsVHO8lmzv1GIc7tjbaoNy6g5Tnzp1dMtG/Dfoe9qqqQP7rvM6Q0L99Dk7W
	rQY7goE4bftnRCs0ILl77Z/vvbbDQfzID1dktHT+kcTtTGBJJA9QQjZ9wKXMamrKsNhwDzFQKER
	t8g8kuwy54/VCr
X-Received: by 2002:a17:902:ce8c:b0:2f1:950d:f7ef with SMTP id
 d9443c01a7336-2f49f53cb42mr49620815ad.34.1797247514395; Mon, 14 Dec 2026
 03:25:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <20261210182619.377618-3-pmazzini@gmail.com>
 <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
In-Reply-To: <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 14 Dec 2026 11:25:07 +0000
X-Gm-Features: Aa3M54rqMHittXI4yqsGSM592jWvU50Unfhd5UfQFjJz1HnJEj1R-UI9LkKsGII
Message-ID: <CAAxh=jtci-wmVAiQy7dLV_FHGYvwvOW2hfgQU4nxW0c5ngV9Fg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032515_590470_572DA38C 
X-CRM114-Status: UNSURE (   8.00  )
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

On 14/12/2026 09:41, Krzysztof Kozlowski wrote:
> And how does driver going to behave with older DTB?

DTBs from v6.16 to v7.1 have 10 interrupts (PB to PK) and work again.
DTBs from v7.2 and v7.3 have 11 (PA to PK) and break.
Their PA interrupt was added to work around the off-by-one numbering
this series fixes.

> I see no driver patch (#1) so impossible to say.

Sorry, you were not on Cc for it: "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs",
<20261210182619.377618-2-pmazzini@gmail.com>.

> Please start using b4 to send patches correctly

Will do.

