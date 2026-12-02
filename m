Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CFF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qU7QHpbo;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LQ7H5DEE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=; b=qU7QHpboUAnwjzsY7fJAP9gvN9
	1LT9o4QJO7/ATSgfWT7uQbBAJIcadd4+3Zw5BDIRC0o3+T2ESC1v0/PbiXArHqQQAhHmrluDnkZ3M
	2p8QvlJCqGVRmJS4dpf4gMNfjDmX/lXQqhA/RBJMPi3D4HhlRUT6nkNqez3lI1zH2/N4y27mN4shb
	NJf2aMIeH4qs3ZKw5UgRPIPz3wYO+qse4h4m9wrAMQqth1x2SATYTsfWvRbqDkIzfk0dPAHdZ7f3b
	OCsNk0ZonCeJxzH9eyJlJGQJbjV2JsoL2W9W83ZlsQhZxjFJ0efPHD22JdpZQFp5lmCXtX0+dm959
	l0RUd65w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtjH-0000000Czcm-1QPP;
	Wed, 02 Dec 2026 23:27:15 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtjD-0000000CzcN-37jp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:27:13 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f04bea9a93so120117135ad.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254031; x=1796858831; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=LQ7H5DEE80EW/uFX/tHlsqqsIq5V5CE9KZBJSgQ4Z555MRwFHmUq2GtpAUm+CQGgYy
         X+Kn3feDL41liqYCo0rFswWauufdyJ6+eadX7xF2QufeZlbfpO9GJi3xR8/ToiaRPDQ+
         j/XAIt1DZOalT/o/qUmtqfxX1CzWpKvwtRNIaj941K4inR58Lz+vf52hyRF5SlfTnG1r
         TBRScbpFKAB37KYNjclR91H0ZyTEwJ++ONsJw6BJp+494d4VsLizOy5H5LzzNwwdVnGB
         4m4bKBp8lg+wBTDiKR1AiahiQmc6DIOGRKQRiyQm36EJQmZ/nGF1O0fWcfijf/y6tuh1
         bUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254031; x=1796858831;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=aLkpeyCtrFjedmvKnqsRHYFSyV+LABveaOfyJkRb2HnTFpxb5n7R5Sp7qzJ3hrJhI1
         lJGmMfl5j52gD16muroqbwfUDfRdbm98+rgu70tbMaxBwbo72OmRtV22DGBpXxmXfaWw
         6FdK2j5wrAUYf0yzTXjryDY/DYAqhKJI3Rl/dOh4KsFQ7Z2m+iRjIYZNkEDz1Vh+shli
         jKSvUOpnFXNDug4TqmkGMKnZhNTIsP4IYRuZwCq8P5hELDZ8BJOn9S/ZWUruM+2Z2hLp
         Vk4R4b3Y+3sPS8/y5FbJwyUnCsHghuQC2gwdycL2l4p4z4Kwm5Mt0Zgo+vi5fBG0gM6j
         7llA==
X-Forwarded-Encrypted: i=1; AL+hErH4Z7rhBYFAaBpRKm3uj7XnxBmL9w++Xwf0vWXrVMhL1XRNNLnvK96u4kRQwpKT2zGdvQFtdrKvBX3NDUQQb/z5@lists.infradead.org
X-Gm-Message-State: APuU4Z/eUY1B03BJy3zyqIqCjFBW4JutGC6aoHoNc5izvJUhSWvs6048
	euiOxyTWn5KvtYovWehmd6lp3wRbjOjMy4yvyWoNp8eMQlggqrr480t2CyGicNgp7BQ=
X-Gm-Gg: AZFdTZeVpJ75vBDOGXl0VrMyxCbGethSyl1WNkB/hKCVKS24k4xHoULHxfMELlTXJ1A
	viPeu9UCizarFnN5qYFTQfldyApU2+V4+UNd4ehZ4+zbf5hwYqJBD8IHaAtr13RuBpRjJ9zdZO9
	KHewtR+THBuzwwBD6mGhBS3xGk3ty5qrRldAct8nj1oqd2/y3dcrLxe4SnoAVKdUIlb20m1vh2D
	+5c4PvJoy2BKZ1+EbitcjhX1oa82am+m6T1ESGqWjdQlYsQWUPkZ6vvnTOu6bnVOJuDc1WhgYtA
	mgWJSputr78oMuNZAbWYODLo2R/WyxckWoTEnt+bNR++hdHWy3lsn5fdDr/asSEcPP77sAAHYkk
	/LZ3GnKDIk+mcgGi/4w4/1rETSoVJ1mODwxNFS07zd8uLABOc4XgsobHi1tsPUYgD+4CeeD9DLl
	CMzXSAB8hdwTD9brxngX+1LOimpfYULrW6sTZdrdy7w85io1D9+mSL1dMTC805AHQClNkgdRleJ
	gQUU5w8SaC8lp10+ntYcoo7NZ6qg3eO0vmBS71dBWj3a5XzgH4Q5hAODhuNkrSy4tQVjVQj/ygY
	cTnBOL34Dt48rspwcrAxBqb93Q==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr458686155ad.12.1796254030628;
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03f0dbe86sm209206835ad.32.2026.12.02.15.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:27:09 -0800
Message-ID: <7hecbznu0i.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_152712_013714_B2A9C94C 
X-CRM114-Status: GOOD (  17.26  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andreas Kemnade <andreas@kemnade.info> writes:

> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property. 
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
>
> Handling the commits:
> In the past (e.g. around commit
> 42a79edd4a3dc1bb8e89fd2849f9e8e1e1c13977 for converting musb to ti-sys)
> these changes were handled through a separate branch to keep them in
> order.
> Here is a hard requirement of the order. Patch 3 can most easily wait
> but having patch 2 after patch 1 is a hard requirement. As the
> affected devices get their devicetree updated with the kernel,
> that should not hurt too much.

I've queued patch 1 for v7.5, the other two I've queued for v7.6.

Kevin


