Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85426606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PdVmzRCK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yrq++RYl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=; b=PdVmzRCK4KymHRWU8/Eg82/6Sn
	SdvVVQPdFNTAFkvAi6JnZHYSMqwGbUhqUIVmalPRQTsRTo7tPKLNJMrQskOmgO6RZWdALpSe7/ULe
	6qmSK/0fCeK6dmgHSTRN4ovPhxmUxLSECeZRorc690w+MHeEl164xAfDKKB32J/44ANrKPcj6/8E/
	DgiCVIh5UXGmDfBmGYKZUmdaiM7qdOb1xv/eFGHfKjkyhbaOopB8HRMKlA3z6cydi9debMxNJXo9A
	W47YxxQNXLik+w787nnBRKScy5xR71XIwW+R8sxIKtP1m9MKSzQPB89GjBar3MvhRrRWmNuZAG7Pk
	+cZAnrGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6D9-00000005f1o-26Ek;
	Mon, 30 Nov 2026 18:34:47 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6D5-00000005f00-0v6x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:34:44 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5916547f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063681; x=1796668481; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=Yrq++RYl8rwceCqk5vS7XKPoxkKjYJi640NQ8FiVC5p1lg9m/uu/dXiEMJCzCMdfok
         DUYwOT2J+/+xgpEMZzVxOL3GmRPYCoAFFANYRnTVEPkJAbiqnj+LwjDvhyHZSI3CPqzu
         SPSyi0Ap3oxhUMZEdsP9IXMo34K8tX/Cien5V9a9VEFlAgiOd91ZSEnw6EvNAUGVamks
         xEkftJqDaHGAG9Y23si1o5AOldCLKGvoj6R9ysFnzyNAWEz6y9LAIkowq8t5wDsTotBA
         +4jrzeRsbkSgEX2Z7tCo6NF9rrbD8EcSQPjzOcHK8vmpvbM41cTIqXfO96ISSJot3IOA
         TCUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063681; x=1796668481;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=JAungI75C2WpbLk8kjt7xnjqmTsI/P5XsNLGkPe9uj13VVxJQ1AwBZbYAyBdevKxQZ
         wFqGaOHb4yzOIuhML/qSa9jK5VFZ7qc+Y/mz8fRgRl46tSlLd2YA7y7iiuN47o56RHmp
         e3KxdIWzMiDOiOEyBilSTZmP0kgZ6guAB3lbXQhlalnkBhJ5S8r/wa/CLFrNTj/WYBsE
         edcRuNsuZP2xB73+rZH6vi64ry9L3XrwgbldKSlWsaUxTbdzrNrm7i0II7cQ8eKdxBA3
         FdSF2rQt7QcsNeJ3EHh9inzY6AxndD1GVpH3XFu579ezqxLLw0zIcFIzdSw5U0c97JCX
         Q2Iw==
X-Forwarded-Encrypted: i=1; AL+hErF7FVjJ9GdpJAEewGQqWtM/MQyZeC6l8fXbuTxvU/9h71WYWZbsLVxVpsPbTlNN8IuLVDeEjQOWssq/dYlDCb6G@lists.infradead.org
X-Gm-Message-State: APuU4Z+B+hg3scPwMGEaNrnXCQJWkPT/tnbbYUTQHl/Ege88Y00YGlrj
	/PDAGDA77XukgaXmUJwzX1q6APGediTYwxqbE9s3ETaavHNTQsgVltWz
X-Gm-Gg: AZFdTZdgcEWrN13YglVljqjdeeop7pFRrNi57ZA7MPV5fXNwi/E7xfBPIwygoW7h4NH
	ucwx2+szTWFe4OoijiqODFVqpSoSe/6HKLx861GdOeEqPFX0Jq7EqRZwFZDOidQ3syeS/PRPCf6
	2vnBBaqhyWNEW98/NskA+aRuZUqUmC3RDD4m6+0SnXS+un7jREVyt2pMKdYf2INt1G3mxqqbYa3
	2DiAqJPeCZ6WlXNl5gu1PFul7bYGBC3HQ1CG8RTnZq4iZs4Gie5IupUt/fMPXIG1mEY62V1faF/
	npDpkEKNHUW8aZhppwzvgTKZZDBvNhOpEsAAL6Is+KL5Guv0MX7HjU6qbwLE384l7DoZcUTPtVq
	iKvVUDSguWJYoqIih168ihKzdSCvMICH8VuNT5eqcLsVXAlyXNZi14S5tEpm5R3zJQ3e4dJnIxw
	e6uGSssV6uoDjAJ6lY+z6BXjMhONEdZrk4ESJglgL3ZQ3NEDB60YD7sKqtQ/leKwSK/gZEMn70J
	qSauUHAVg4EhW8/npMKfvkSl+jKGOtevCCZY370PTo1I/LsJ/Owkqx7FNcXy3lB167Qe6Rs5oyI
	h/onfcK40cAuXGgsQpOFMQVmJ1RxJdJqFFbI4JTwXfo4Po/gq9dAelgQzZ0qGQE4BeTBo8jtQvC
	+/IOF1v3pKOvQiXQ8fL1tfrtClnjHWpaaC26b2hj/Led0DOmX8CWj53YicbZfE5M1qRCBXY3qmj
	92UuVzmTOHjCsrowZH0i+k1GRZ5HkKsGKH0Jtu4l6xe5UfiXjKr0it8F2UvrxgUb41g4bR4KdXb
	99eS861d6jbGn/MGZrSIhNJbKXHSabuE8oWqggTzq9xBcaFjniVYw9ZvXXEsnk=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr757140435e9.22.1796063681282;
        Mon, 30 Nov 2026 10:34:41 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55307773f8f.45.2026.11.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:34:40 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, wens@kernel.org,
 samuel@sholland.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 19:34:39 +0100
Message-ID: <E9sceydKQmmEBvRPbNattg@gmail.com>
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103443_307534_906ACC37 
X-CRM114-Status: GOOD (  15.82  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 30. november 2026 ob 14:26:38 Srednjeevropski standardni =
=C4=8Das je Pengpeng Hou napisal(a):
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.

This sentence is a bit convoluted, "Select REGMAP_MMIO instead of
relying on other drivers to enable it." would be enough. Not worth a
respin on its own though.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the G=
MAC register")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>=20
>  drivers/clk/sunxi-ng/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 6af2d02..82e7322 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -122,6 +122,7 @@ config SUN8I_R40_CCU
>  	tristate "Support for the Allwinner R40 CCU"
>  	default ARCH_SUNXI
>  	depends on MACH_SUN8I || COMPILE_TEST
> +	select REGMAP_MMIO
> =20
>  config SUN9I_A80_CCU
>  	tristate "Support for the Allwinner A80 CCU"
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20
>=20





