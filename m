Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D69606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 02:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jXUHkj1V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVRRjLBn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=; b=jXUHkj1Vkp5qeW04ZiH/iFcgWQ
	2QqlJMic4meaS39E5w6qVaWdurRW2TkbDSRgWTV6AJY0fuY7wEYJ3YBPZiFPFNr1k+C0/5UYwqcYs
	NY3cYIIpdBCN3y/boV6v/6phbmvB8q5G+Dgk8ajZ5o+5lZ4E9+sm89C08UP/z8shTPxkj87yNhMIs
	bo1CLqOt5DBxkwf6bX6i4dks1FARnl5S4Q7DZPHWhcIFceq8HddajFNd/G7Z/p8Cww6HNJqaINqii
	mLlRqxIiuoKDjYGAIwV5rAMZIp/oIRTufmhFuYKaqTuyoJvhIkIAw79Qy/S2GSjNuGeBjoKgRtkCv
	QMTgIUUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1UM-0000000FacV-0z25;
	Thu, 17 Dec 2026 02:45:02 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1UJ-0000000Faas-3tm5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 02:45:01 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso1853625e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 18:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475498; x=1798080298; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=SVRRjLBnXIGjLxARoZl3GBuG/dSpuq9OWLSJAxpY7gdaTMpqHZUb3KGySRjcUW7o3Z
         bOF4P4W1aioRxxHJ9Aq/XIhgPOQZXpfxo128JeokjOO58Il5FB4Ygu4v/Sn22ssjb+07
         P3eBUWvMVs4ZrNj/yNm5Yv+5KWjT/lLLq2LF7agVNVh8DMUZx6Q1NRUov3tMzKjHJmf6
         mV9Iunp0QkK3HTGjU1lo6Vz98yKKcAcS7knK+OYvr0Qjj5HduVNf4mPyVJHJvGwzHdB1
         BzAVhd06bcwYbIs85t4kIWnOd/5tn15Zvo67bThwKDhgQBi4xvtlXQWL8IHCS28NWoXZ
         RM4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475498; x=1798080298;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=IQth0UJuTgOSOSjm6Cfwf9bG+1kLi3hrcFtSpuL8JYQuXufaNHGWHP1F84tvNh5zJb
         Ab6BC4KWF3yj6BTgdq3Qv0Ky50TjuQbF7YChdjz86CXq6TbE9EU+Z95C/1KVs41qYCtM
         BZcQxKigGMobwPNsaERZ0T1ex4t31aSE0hlh24dQv1PEKvHsx42isJYnewhbYr4FLa/2
         iUKzj4axFYBr2WUa1LQ2n8hm20wNPSg8ZfVqbbQGOvhKuj5U62hyUJGcddPOYV+TNAc0
         iXJo44Ek4JHFX7C853IyF/bROv2EtxKidiZwWRxsNoG+wdgVYsORnd+f8K+4mkTfVbww
         Dr3Q==
X-Forwarded-Encrypted: i=1; AL+hErH8UqoEN1GIIPpXTJ4d7bvvIiGYRFpIPOU4hJexGPm5R2OCXRUEsz0CBw59HUWEO0yPFWdm+J0/qeExyx4GpKwy@lists.infradead.org
X-Gm-Message-State: AB4q+uFT8CaOmqllPgcRkDirZuUWCe8HCtyUdtc4fE4z9R3AGnKh6YQZ
	WLJm+4I/yQptHpt5NJrgvWHfwTL9xq1Nc0AUdxgH287K0NQg83jEtMYI
X-Gm-Gg: AZFdTZdxAnTmaTf01wrO6fAGQLTKlL+3oXgPHbElfNCiF/sAgfP2HnT2TU9cFU1/d9B
	BUtdhXUrRVKEUJ1f6h+1BK/fiWfZU/dEh8MxNBvN+r5MXzMlCiwRgAbBVNiQfmhkE7SGid/JEnl
	drTUtjtQWtd7bTFVX37dEwyu1HOES77gGvCQP6qGOkx46crYs5KSbBAds5Sj1LlTJd1Vte7H0aj
	B4SQaQmlBa1/LqbOOurGDQRkPyBudDxBjOTBpoPm5EMdZ6qU30w6ESSt0GnJtRy2V5vcO8CZi9b
	YFk2FlIOPq42iHnTRkeaJHrQH04JTOb7pCNHD2TkDfnrnZ1MJPmYHVuTHlcYk7Zl2EjTPm0EOki
	u7SFCrXmyPefnDdW1YKFM+YUwqeo2SdvKyOVJmfy5b/DS7ebPftw4N3WHo3b95j/biv3XlrBfwZ
	UxE7O05YvuV8Z3rLiYut81tEeXkhvCKEo0txZg1E+R2B7mbmNynlsf9/re+qEBNXmvATP/9Gav8
	MDjbaIePiX7cbjd84mbqprKAc70NyZywbzZXpSrdDI0nxtGdR3z6T8bozmMSKV0atbGVzWYyVQJ
	X2isIs7NTiLzGFiRsm9boiysnN/uZM7jH5Hek562PEPpam8EzhiZy0vrGScftSxQttK7s66lxIP
	3rFGY8vrapDyfAx5gsYDTMF3ReDEI1Ggl9ZBCKHavCtSqzHKY5BgU76V8HOmBzoX/gaBhO7A=
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr6810865e9.33.1797475497836;
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm46556505e9.0.2026.12.16.18.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Message-ID: <3ba843337e865b11718f41720c48bf9010569c44.camel@gmail.com>
Subject: Re: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck	
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Krzysztof
 Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 03:44:56 +0100
In-Reply-To: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
	 <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_184500_022741_06B85D28 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 22:11 +0100, Paul Menzel wrote:
> The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
> WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
> registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
> RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
> Select the variant with samsung,cluster-index, as on Exynos850.
>=20
> Samsung=E2=80=99s vendor kernel for the Galaxy Tab A 10.1 (2019) uses onl=
y
> the
> cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask
> and
> reset status bit 24), and that kernel=E2=80=99s log on the SM-T510 shows =
it:
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 ffffffff,
> MASK_WDT_RESET reg val: ffffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 feffffff,
> MASK_WDT_RESET reg val: feffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set fals=
e done,
> mask =3D 0
>=20
> The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
> masked by bit 23; clearing that bit and letting it expire resets the
> SoC with RST_STAT 0x00800000.
>=20
> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> both watchdogs enabled and `s3c2410_wdt.tmr_atboot=3D1
> s3c2410_wdt.tmr_margin=3D60`: both probe,
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10050000.watchdog: watchdog active, reset =
enabled,
> irq disabled
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: watchdog active, reset =
enabled,
> irq disabled
>=20
> and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
> of them without the magic character, while the other is still petted,
> resets the SoC 60 s later; in the next boot, RST_STAT reads
> 0x00800000
> for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after
> a
> software reset.
>=20
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Tested-by: David Virag <virag.david003@gmail.com>

Tested on jackpotlte (Samsung Galaxy A8 (2018)/SM-A530F) with both
watchdogs enabled in DTS, both with soft_noboot=3D0 and soft_noboot=3D1.

Best regards,
David

