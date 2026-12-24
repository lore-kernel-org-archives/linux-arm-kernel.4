Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F9F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 08:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f3/GJZ8u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9uF5ng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=; b=f3/GJZ8uigV2QiH+WzwDvYJBru
	TTmk6buAnK5FUEa6ZAPDxrOb3ebPQYdhlFKQnLIe817aXecnQv/kogIisWmZgcYsXEuqC0sb2ivPf
	LfZSUN4w+ONv0+wXiPZiOPwp1pURh4AgNo3H55g5yzPIzaazoGptOUeVkhIhF9muSNy6vzJb3v4iZ
	jcSrNvFd5zHbw6MbpcEg+pPNxzvqCWE0DUor4P4z7ciRyH/l38pUtK6L76tt+wLS1H31G3RnSllzL
	/77Lnr3WpsHQBFrV02kIbhCIFMMkmfb4tnl2JZfG8ngau0/q79hmAjJEmQUogxONXgEhbjacQ/7td
	mbyIGf7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdma-0000000EeQi-3JLZ;
	Thu, 24 Dec 2026 08:02:40 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdmX-0000000EePh-3XUP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 08:02:39 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso413778a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 00:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099356; cv=none;
        d=google.com; s=arc-20260327;
        b=m7TCBU7ncJOXUqHP13Ltrk2yza3Busldn0M2oaCrCsgGOQHG2s6QnePSfmBS2rfVOM
         KWHgHeSqQVyPuwBX3gRh/PfUCMjcQ8KNxBznbHyWF4DzmxrdnevpEIIw9BU1yvNk0VrW
         cP5I7al6pmk2CcHiw2e8WZi85JoxOZ46B81JmXm1Sp38pqKhIhIIoNVVCF+aGZchkWM0
         ZQ8luJ14jxV0DP0B3wTyibZtKqby+AKcEAHIUUGK08t8XXtCEYjjipxAbbigPsPcaRYg
         M4mIwVIlpKz/7K6ctTU3JEL12BGoiKS0z83SIM6SHKCjVdF820VIAm6orpHSs8ZRraOU
         96rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        fh=TooCs6OvEc10EP8xKYClO4I61JS3GJdl9gI/986gbL8=;
        b=UvvaQPrxjfb3tYvmrKs/W/3+3ikT5e5LK7Rntb1xYXoynGNalOZp+Bp6Aj6xvppeJA
         /fRD7zSv46bp2auoGhJXhfbesk0zQ3ZvRCDlpPkT74zuWRXoinXX7FKpfBaEdLeGdPtz
         iTmoyUC1IQWwOIKhiBThdxdNicK33tI++u1bAu1Hj1n4iVHnmT0AH3fdsX9eo5qLauo6
         TBr0jBM9agw6PCXMDV1ru4B/y8K8R/BUiuMaRYt8QFw7WZBOwRnfLEDB7kgxqPNoKEEI
         rMAkYHD3Y+J53O1Jk6pQTwtDsI/4+PgY8c+SSzn1s7Z+/IZ/M8mhhSvALBXDbVXQrATP
         yrYw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099356; x=1798704156; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=hI9uF5ng4MNLrUKIGZ1Vg+KzAokDwnP/sF20m+3BjA91yENx8MGFBnmtRrIAcycMDe
         glTVqeCQdrx+VkscjFaU3/txxvheFXPX94hBbWudF/9uKrDV0eNjr3V/a10HQdPKaxDS
         /sbVdtOS1rzfZabu+BTOWQM4lRHraIMIooQRM5RlF6gNUhahH6FuCL3WcV5EgfDlpPHj
         7Q4kktPzHx/JExouM2bpvzzHystL85VyLs8qsyscPdmYmIbMQefWJWefhqu+cv47awEK
         6ZCQp8QRCpfiy815ACM7VXpWpJhBj+cLXs3BWcEfPXc5rycLPC/l4nihv4BSX0lrQvcA
         XrmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099356; x=1798704156;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=oyXlhsFlMRr/X5dPBspOaG0bPzbY6SmGWc6ABh99mmmfpmvmb1wcoURYSEKhRv7Qed
         D84+/lo/kedCguD3MPVNjL/voEshRvnMWtY0MTWOh3D9uBX+wPk3BjBqv//OsXo646cX
         k13LY5Us5n8/Qr/duS1m7LYuAtNs1h/lP28etSh+5tDWCLzqvTCen1Xy93eipBBSKxsl
         DYYrWlqa9gOfV5RNQ3Bt8wuDYK7/v0GnEI8ZcE+i4qOSEmJmZSXOivvaHwQWP2iAsoke
         3hcsJ5G4cCAhxxTG3Dnk5+PPjA7bzd4BNB6sW48d4WRbaYdINaYFlkRNmHtJvf/X93+h
         z/kg==
X-Forwarded-Encrypted: i=1; AL+hErHKMza5lt1cuP5ObyMbcw1lQN4GcVjyYP0cb3OEpKIiIs2aY+no5kaiDrh201vqYbjOScfsvr/pldKIPi0zUpaU@lists.infradead.org
X-Gm-Message-State: AB4q+uEGdM5qePmD0qIeMutsEXINv8peJabx0AOxJipZKKqO85c6y/vr
	+Oc475+StJtGZqe0ccIUi3Ag3Ttry3ogP99WGUJhBskkrD5CRBSFt7d5cqQdJY+oxmxr9G82pwU
	z7Aml5SZcIZpuldNjP5zp6dyJFkgFij4=
X-Gm-Gg: AZFdTZfxsT7n5tH6HaSaZ4YiX+t6KdjOO/Nw0jWhKOspL3NY9si3vqDKJekgznCSKwX
	dgkvV0dZBkaqSyM+7d3Iqggqg2uaYr993NhilB8NKU4EAQEJlsMeORt8ajPxi5O01r0cBRnNrAa
	F2k0cayF/ANv8o36uhm/09sqwI92F4vx6A1kyrB8H/vnahEt0jX4+l00yFRlm8hk4NI3yH/nhhK
	YZKK3aOPoQrOnwFUb8zYzEahwfDg8RojwfwFvuBcsWb7vsn2fSPMAl/czEPznFtV428jE2NaKv+
	n72TgUDSced6tAs2I8x2rYHIVS/LBMFPLe3RbNUAjnnsDtds7dNybzH9X6f8qucBS0hmAXXF+0y
	nbl4FKrS/Z64CIzhS/2p8WDwLXv+6TvKTEMCRJ1I6wbpgCXQFB7CQ5wfiJPDPDYGvv/MzijqcsH
	7yc/1rx9PobfmAsrIF
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr5091221a12.1.1798099355142; Thu, 24 Dec 2026
 00:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com> <ayzJz1ROTuDeNhDG@debian>
In-Reply-To: <ayzJz1ROTuDeNhDG@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 16:02:23 +0800
X-Gm-Features: Aa3M54qf-7lb1QlVXuVi7hrnysQ4vXGM0NMh9vdmAvZ3plYk-4YBXp0x4ag33Do
Message-ID: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_000237_930363_6707EE4F 
X-CRM114-Status: UNSURE (   7.99  )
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

Hi Mani,

On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> maybe?

But the flag is only set when the legacy cell does not match phy-type.
The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
"mismatch" seems worth keeping?

Thanks,
Jason

